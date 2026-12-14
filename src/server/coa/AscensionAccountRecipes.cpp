#include "AscensionAccountRecipesPolicy.h"
#include "Config.h"
#include "DBCStores.h"
#include "DatabaseEnv.h"
#include "DataMap.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "WorldSession.h"

#include <atomic>
#include <memory>
#include <mutex>
#include <string>
#include <unordered_map>
#include <unordered_set>

namespace CoAAccountRecipes
{
    constexpr uint32 SkillFirstAid = 129;
    constexpr uint32 SkillCooking = 185;
    constexpr uint32 LearnRecipeSpell = 483;
    constexpr uint32 LearnRecipeSpellAlternate = 55884;

    struct AccountState
    {
        bool loaded = false;
        std::atomic<uint64> revision{ 0 };
        std::unordered_set<uint32> spells;
    };

    struct SeenRevision : DataMap::Base
    {
        AccountState* account = nullptr;
        uint64 value = 0;
    };

    class AccountRecipeBook
    {
    public:
        static AccountRecipeBook& Instance()
        {
            static AccountRecipeBook instance;
            return instance;
        }

        bool Enabled() const { return _enabled.load(std::memory_order_relaxed); }

        void LoadConfig() { _enabled.store(sConfigMgr->GetOption<bool>("CoA.AccountRecipes.Enable", true)); }

        void LoadRules()
        {
            AccountRecipeRules rules;
            std::unordered_set<uint32> specializations;
            std::unordered_map<uint32, std::pair<uint32, uint32>> candidates;

            for (SkillLineAbilityEntry const* ability : sSkillLineAbilityStore)
            {
                if (!ability || !IsSharedSkill(ability->SkillLine))
                    continue;

                SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(ability->Spell);
                if (!spellInfo)
                    continue;

                if (spellInfo->HasEffect(SPELL_EFFECT_TRADE_SKILL))
                {
                    specializations.insert(ability->Spell);
                    continue;
                }

                if (spellInfo->HasEffect(SPELL_EFFECT_SKILL) || spellInfo->HasEffect(SPELL_EFFECT_SKILL_STEP))
                    continue;

                candidates[ability->Spell] = { ability->SkillLine, ability->MinSkillLineRank };
            }

            auto addSource = [&rules, &candidates](uint32 spell, uint32 skill, uint32 rank)
            {
                auto itr = candidates.find(spell);
                if (itr != candidates.end() && (skill == 0 || skill == itr->second.first))
                    rules.AddSource(spell, itr->second.first, rank);
            };
            auto addSpecialization = [&rules, &specializations](uint32 spell, uint32 specialization)
            {
                if (specializations.count(specialization))
                    rules.AddSpecialization(spell, specialization);
            };

            for (auto const& [entry, item] : *sObjectMgr->GetItemTemplateStore())
            {
                if (item.Class != ITEM_CLASS_RECIPE)
                    continue;

                int32 const learn = item.Spells[0].SpellId;
                if (learn != int32(LearnRecipeSpell) && learn != int32(LearnRecipeSpellAlternate))
                    continue;

                uint32 const spell = uint32(std::max(item.Spells[1].SpellId, 0));
                addSource(spell, item.RequiredSkill, item.RequiredSkillRank);
            }

            if (QueryResult result = WorldDatabase.Query(
                "SELECT SpellId, ReqSkillLine, ReqSkillRank FROM trainer_spell"))
            {
                do
                {
                    Field* fields = result->Fetch();
                    addSource(fields[0].Get<uint32>(), fields[1].Get<uint32>(), fields[2].Get<uint32>());
                } while (result->NextRow());
            }

            if (QueryResult result = WorldDatabase.Query("SELECT spellId, reqSkillValue FROM skill_discovery_template"))
            {
                do
                {
                    Field* fields = result->Fetch();
                    addSource(fields[0].Get<uint32>(), 0, fields[1].Get<uint32>());
                } while (result->NextRow());
            }

            for (auto const& [spell, source] : candidates)
                if (!rules.Find(spell))
                    rules.AddSource(spell, source.first, source.second);

            for (auto const& [entry, item] : *sObjectMgr->GetItemTemplateStore())
            {
                if (item.Class != ITEM_CLASS_RECIPE || item.RequiredSpell == 0)
                    continue;

                int32 const learn = item.Spells[0].SpellId;
                if (learn == int32(LearnRecipeSpell) || learn == int32(LearnRecipeSpellAlternate))
                    addSpecialization(uint32(std::max(item.Spells[1].SpellId, 0)), item.RequiredSpell);
            }

            if (QueryResult result = WorldDatabase.Query(
                "SELECT SpellId, ReqAbility1, ReqAbility2, ReqAbility3 FROM trainer_spell "
                "WHERE ReqAbility1 <> 0 OR ReqAbility2 <> 0 OR ReqAbility3 <> 0"))
            {
                do
                {
                    Field* fields = result->Fetch();
                    for (uint8 i = 1; i <= 3; ++i)
                        addSpecialization(fields[0].Get<uint32>(), fields[i].Get<uint32>());
                } while (result->NextRow());
            }

            std::lock_guard<std::mutex> guard(_lock);
            _rules = std::move(rules);
            _specializations = std::move(specializations);
            LOG_INFO("server.loading", ">> Loaded {} shareable profession recipes", _rules.Size());
        }

        void OnLogin(Player* player)
        {
            AccountState* account = EnsureLoaded(player->GetSession()->GetAccountId());
            SeenRevision* seen = player->CustomData.GetDefault<SeenRevision>(SeenRevisionKey());
            seen->account = account;
            seen->value = account->revision.load(std::memory_order_acquire);
            GrantQualifying(player, 0);
        }

        void OnLearn(Player* player, uint32 spell)
        {
            uint32 const accountId = player->GetSession()->GetAccountId();
            bool recipe = false;
            bool specialization = false;
            AccountState* added = nullptr;
            {
                std::lock_guard<std::mutex> guard(_lock);
                recipe = _rules.Find(spell) != nullptr;
                specialization = _specializations.count(spell) > 0;
                auto account = _accounts.find(accountId);
                if (recipe && account != _accounts.end() && account->second->loaded &&
                    account->second->spells.insert(spell).second)
                    added = account->second.get();
            }

            if (added)
            {
                CharacterDatabase.Execute(
                    "INSERT IGNORE INTO account_profession_recipe (account_id, spell_id) VALUES ({}, {})",
                    accountId, spell);
                added->revision.fetch_add(1, std::memory_order_release);
            }

            if (specialization)
                GrantQualifying(player, 0);
        }

        void OnSkillChanged(Player* player, uint32 skill, uint32 value)
        {
            if (value != 0 && IsSharedSkill(skill))
                GrantQualifying(player, skill);
        }

        void OnUpdate(Player* player)
        {
            SeenRevision* seen = player->CustomData.Get<SeenRevision>(SeenRevisionKey());
            if (!seen || !seen->account)
                return;

            uint64 const revision = seen->account->revision.load(std::memory_order_acquire);
            if (seen->value == revision)
                return;

            seen->value = revision;
            GrantQualifying(player, 0);
        }

    private:
        static std::string const& SeenRevisionKey()
        {
            static std::string const key = "coa_account_recipes_revision";
            return key;
        }

        static bool IsSharedSkill(uint32 skill)
        {
            if (skill == SkillCooking || skill == SkillFirstAid)
                return true;

            SkillLineEntry const* entry = sSkillLineStore.LookupEntry(skill);
            return entry && entry->categoryId == SKILL_CATEGORY_PROFESSION;
        }

        AccountState* EnsureLoaded(uint32 accountId)
        {
            {
                std::lock_guard<std::mutex> guard(_lock);
                std::unique_ptr<AccountState>& account = _accounts[accountId];
                if (!account)
                    account = std::make_unique<AccountState>();
                if (account->loaded)
                    return account.get();
            }

            std::unordered_set<uint32> stored;
            if (QueryResult result = CharacterDatabase.Query(
                "SELECT spell_id FROM account_profession_recipe WHERE account_id = {}", accountId))
            {
                do
                {
                    stored.insert(result->Fetch()[0].Get<uint32>());
                } while (result->NextRow());
            }

            std::vector<uint32> known;
            if (QueryResult result = CharacterDatabase.Query(
                "SELECT DISTINCT cs.spell FROM character_spell cs JOIN characters c ON c.guid = cs.guid "
                "WHERE c.account = {}", accountId))
            {
                do
                {
                    known.push_back(result->Fetch()[0].Get<uint32>());
                } while (result->NextRow());
            }

            std::vector<uint32> backfill;
            AccountState* account = nullptr;
            {
                std::lock_guard<std::mutex> guard(_lock);
                account = _accounts[accountId].get();
                if (account->loaded)
                    return account;

                for (uint32 spell : known)
                    if (_rules.Find(spell) && !stored.count(spell))
                        backfill.push_back(spell);

                account->spells.insert(stored.begin(), stored.end());
                account->spells.insert(backfill.begin(), backfill.end());
                account->loaded = true;
            }

            if (backfill.empty())
                return account;

            CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
            for (uint32 spell : backfill)
                trans->Append("INSERT IGNORE INTO account_profession_recipe (account_id, spell_id) VALUES ({}, {})",
                    accountId, spell);
            CharacterDatabase.CommitTransaction(trans);
            account->revision.fetch_add(1, std::memory_order_release);
            return account;
        }

        void GrantQualifying(Player* player, uint32 skill)
        {
            uint32 const accountId = player->GetSession()->GetAccountId();

            std::vector<uint32> grants;
            {
                std::lock_guard<std::mutex> guard(_lock);
                auto account = _accounts.find(accountId);
                if (account == _accounts.end() || !account->second->loaded)
                    return;

                auto skillValue = [player](uint32 requiredSkill) -> uint32
                {
                    return player->HasSkill(requiredSkill) ? player->GetBaseSkillValue(requiredSkill) : 0;
                };
                auto knows = [player](uint32 spell) { return player->HasSpell(spell); };

                for (uint32 spell : account->second->spells)
                {
                    if (skill != 0)
                    {
                        RecipeRequirement const* requirement = _rules.Find(spell);
                        if (!requirement || requirement->skill != skill)
                            continue;
                    }

                    if (!player->HasSpell(spell) && _rules.Qualifies(spell, skillValue, knows))
                        grants.push_back(spell);
                }
            }

            for (uint32 spell : grants)
                player->learnSpell(spell);
        }

        std::atomic<bool> _enabled{ true };
        std::mutex _lock;
        AccountRecipeRules _rules;
        std::unordered_set<uint32> _specializations;
        std::unordered_map<uint32, std::unique_ptr<AccountState>> _accounts;
    };

    class AccountRecipesWorldScript : public WorldScript
    {
    public:
        AccountRecipesWorldScript() : WorldScript("coa_account_recipes_world",
            { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP }) { }

        void OnAfterConfigLoad(bool /*reload*/) override { AccountRecipeBook::Instance().LoadConfig(); }

        void OnStartup() override { AccountRecipeBook::Instance().LoadRules(); }
    };

    class AccountRecipesPlayerScript : public PlayerScript
    {
    public:
        AccountRecipesPlayerScript() : PlayerScript("coa_account_recipes_player",
            { PLAYERHOOK_ON_LOGIN, PLAYERHOOK_ON_LEARN_SPELL, PLAYERHOOK_ON_UPDATE_SKILL, PLAYERHOOK_ON_SET_SKILL,
              PLAYERHOOK_ON_UPDATE }) { }

        void OnPlayerLogin(Player* player) override
        {
            if (Book().Enabled())
                Book().OnLogin(player);
        }

        void OnPlayerLearnSpell(Player* player, uint32 spellID) override
        {
            if (Book().Enabled())
                Book().OnLearn(player, spellID);
        }

        void OnPlayerUpdateSkill(Player* player, uint32 skillId, uint32 /*value*/, uint32 /*max*/, uint32 /*step*/,
            uint32 newValue) override
        {
            if (Book().Enabled())
                Book().OnSkillChanged(player, skillId, newValue);
        }

        void OnPlayerSetSkill(Player* player, uint32 skillId, uint32 /*value*/, uint32 /*max*/, uint32 /*step*/,
            uint32 newValue) override
        {
            if (Book().Enabled())
                Book().OnSkillChanged(player, skillId, newValue);
        }

        void OnPlayerUpdate(Player* player, uint32 /*diff*/) override
        {
            if (Book().Enabled() && player->IsInWorld())
                Book().OnUpdate(player);
        }

    private:
        static AccountRecipeBook& Book() { return AccountRecipeBook::Instance(); }
    };
}

void AddSC_AscensionAccountRecipes()
{
    new CoAAccountRecipes::AccountRecipesWorldScript();
    new CoAAccountRecipes::AccountRecipesPlayerScript();
}
