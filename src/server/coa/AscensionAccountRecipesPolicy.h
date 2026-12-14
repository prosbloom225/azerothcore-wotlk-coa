#ifndef ASCENSION_ACCOUNT_RECIPES_POLICY_H
#define ASCENSION_ACCOUNT_RECIPES_POLICY_H

#include <algorithm>
#include <cstdint>
#include <unordered_map>
#include <vector>

namespace CoAAccountRecipes
{
    struct RecipeRequirement
    {
        uint32_t skill = 0;
        uint32_t rank = 0;
        std::vector<uint32_t> specializations;
    };

    class AccountRecipeRules
    {
    public:
        void AddSource(uint32_t spell, uint32_t skill, uint32_t rank)
        {
            auto [itr, inserted] = _recipes.try_emplace(spell);
            if (inserted)
            {
                itr->second.skill = skill;
                itr->second.rank = rank;
                _bySkill[skill].push_back(spell);
            }
            else if (itr->second.skill == skill)
                itr->second.rank = std::min(itr->second.rank, rank);
        }

        void AddSpecialization(uint32_t spell, uint32_t specialization)
        {
            auto itr = _recipes.find(spell);
            if (itr == _recipes.end() || specialization == 0)
                return;

            std::vector<uint32_t>& specializations = itr->second.specializations;
            if (std::find(specializations.begin(), specializations.end(), specialization) == specializations.end())
                specializations.push_back(specialization);
        }

        [[nodiscard]] RecipeRequirement const* Find(uint32_t spell) const
        {
            auto itr = _recipes.find(spell);
            return itr == _recipes.end() ? nullptr : &itr->second;
        }

        [[nodiscard]] std::vector<uint32_t> const* SpellsOfSkill(uint32_t skill) const
        {
            auto itr = _bySkill.find(skill);
            return itr == _bySkill.end() ? nullptr : &itr->second;
        }

        [[nodiscard]] std::size_t Size() const { return _recipes.size(); }

        void Clear()
        {
            _recipes.clear();
            _bySkill.clear();
        }

        template <typename SkillValue, typename Knows>
        [[nodiscard]] bool Qualifies(uint32_t spell, SkillValue&& skillValue, Knows&& knows) const
        {
            RecipeRequirement const* requirement = Find(spell);
            if (!requirement)
                return false;

            uint32_t const value = skillValue(requirement->skill);
            if (value == 0 || value < requirement->rank)
                return false;

            return std::all_of(requirement->specializations.begin(), requirement->specializations.end(),
                [&knows](uint32_t specialization) { return knows(specialization); });
        }

    private:
        std::unordered_map<uint32_t, RecipeRequirement> _recipes;
        std::unordered_map<uint32_t, std::vector<uint32_t>> _bySkill;
    };
}

#endif
