#include "AscensionAccountRecipesPolicy.h"
#include <gtest/gtest.h>
#include <map>
#include <set>

using namespace CoAAccountRecipes;

namespace
{
    constexpr uint32_t Tailoring = 197;
    constexpr uint32_t Engineering = 202;
    constexpr uint32_t IcyCloak = 3862;
    constexpr uint32_t GoblinJumperCablesXL = 23078;
    constexpr uint32_t GoblinEngineer = 20222;

    struct Character
    {
        std::map<uint32_t, uint32_t> skills;
        std::set<uint32_t> spells;

        bool Qualifies(AccountRecipeRules const& rules, uint32_t spell) const
        {
            return rules.Qualifies(spell,
                [this](uint32_t skill) { auto itr = skills.find(skill); return itr == skills.end() ? 0u : itr->second; },
                [this](uint32_t known) { return spells.count(known) > 0; });
        }
    };
}

TEST(CoAAccountRecipes, TheLowestRankOfAnySourceWins)
{
    AccountRecipeRules rules;
    rules.AddSource(IcyCloak, Tailoring, 225);
    rules.AddSource(IcyCloak, Tailoring, 200);
    rules.AddSource(IcyCloak, Tailoring, 250);
    ASSERT_NE(rules.Find(IcyCloak), nullptr);
    EXPECT_EQ(rules.Find(IcyCloak)->rank, 200u);
    EXPECT_EQ(rules.SpellsOfSkill(Tailoring)->size(), 1u);
}

TEST(CoAAccountRecipes, TheProfessionAndItsRankAreRequired)
{
    AccountRecipeRules rules;
    rules.AddSource(IcyCloak, Tailoring, 200);
    EXPECT_FALSE(Character{}.Qualifies(rules, IcyCloak));
    EXPECT_FALSE((Character{{{Tailoring, 199}}, {}}).Qualifies(rules, IcyCloak));
    EXPECT_TRUE((Character{{{Tailoring, 200}}, {}}).Qualifies(rules, IcyCloak));
    EXPECT_FALSE((Character{{{Engineering, 450}}, {}}).Qualifies(rules, IcyCloak));
}

TEST(CoAAccountRecipes, RecipesWithoutAnyRankStillNeedTheProfession)
{
    AccountRecipeRules rules;
    rules.AddSource(IcyCloak, Tailoring, 0);
    EXPECT_FALSE(Character{}.Qualifies(rules, IcyCloak));
    EXPECT_TRUE((Character{{{Tailoring, 1}}, {}}).Qualifies(rules, IcyCloak));
}

TEST(CoAAccountRecipes, SpecializationRecipesRequireTheSpecialization)
{
    AccountRecipeRules rules;
    rules.AddSource(GoblinJumperCablesXL, Engineering, 265);
    rules.AddSpecialization(GoblinJumperCablesXL, GoblinEngineer);
    rules.AddSpecialization(GoblinJumperCablesXL, GoblinEngineer);
    EXPECT_EQ(rules.Find(GoblinJumperCablesXL)->specializations.size(), 1u);
    EXPECT_FALSE((Character{{{Engineering, 300}}, {}}).Qualifies(rules, GoblinJumperCablesXL));
    EXPECT_TRUE((Character{{{Engineering, 300}}, {GoblinEngineer}}).Qualifies(rules, GoblinJumperCablesXL));
    EXPECT_FALSE((Character{{{Engineering, 264}}, {GoblinEngineer}}).Qualifies(rules, GoblinJumperCablesXL));
}

TEST(CoAAccountRecipes, UnknownSpellsAreNeverShared)
{
    AccountRecipeRules rules;
    rules.AddSpecialization(IcyCloak, GoblinEngineer);
    EXPECT_EQ(rules.Find(IcyCloak), nullptr);
    EXPECT_FALSE((Character{{{Tailoring, 450}}, {}}).Qualifies(rules, IcyCloak));
}
