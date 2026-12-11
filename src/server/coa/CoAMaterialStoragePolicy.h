/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#ifndef COA_MATERIAL_STORAGE_POLICY_H
#define COA_MATERIAL_STORAGE_POLICY_H

#include "Define.h"
#include <algorithm>
#include <cctype>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

namespace CoAMaterialStoragePolicy
{
constexpr uint32 TradeGoodsClass = 7;
constexpr char DefaultSubclasses[] = "1,4,5,6,7,8,9,10,11,12,13";
constexpr uint32 ConjuredFlag = 0x2;
constexpr uint32 HasLootFlag = 0x4;
constexpr std::size_t MaxAddonBody = 240;

struct ItemFacts
{
    uint32 Class = 0;
    uint32 Subclass = 0;
    uint32 Stackable = 0;
    uint32 Bonding = 0;
    uint32 Flags = 0;
    uint32 Duration = 0;
};

struct ReagentSplit
{
    uint32 FromBags = 0;
    uint32 FromStore = 0;
    bool Enough = false;
};

struct Entry
{
    uint32 Item = 0;
    uint32 Count = 0;
    uint32 Professions = 0;

    bool operator==(Entry const& other) const
    {
        return Item == other.Item && Count == other.Count && Professions == other.Professions;
    }
};

struct ItemName
{
    uint32 Item = 0;
    uint32 Quality = 0;
    std::string Name;

    bool operator==(ItemName const& other) const
    {
        return Item == other.Item && Quality == other.Quality && Name == other.Name;
    }
};

struct Recipe
{
    uint32 Spell = 0;
    std::vector<std::pair<uint32, uint32>> Reagents;

    bool operator==(Recipe const& other) const
    {
        return Spell == other.Spell && Reagents == other.Reagents;
    }
};

using Entries = std::vector<Entry>;
using ItemNames = std::vector<ItemName>;
using Recipes = std::vector<Recipe>;
using Professions = std::vector<std::pair<uint32, std::string>>;

inline std::vector<uint32> ParseSubclasses(std::string_view text, bool fallback = true)
{
    std::vector<uint32> subclasses;
    uint64 value = 0;
    bool digits = false;
    auto flush = [&]()
    {
        if (digits && value <= 0xFFFFFFFFull &&
            std::find(subclasses.begin(), subclasses.end(), uint32(value)) == subclasses.end())
            subclasses.push_back(uint32(value));
        value = 0;
        digits = false;
    };
    for (char c : text)
    {
        if (std::isdigit(static_cast<unsigned char>(c)))
        {
            value = std::min<uint64>(value * 10 + uint64(c - '0'), 0x100000000ull);
            digits = true;
        }
        else
            flush();
    }
    flush();
    if (subclasses.empty() && fallback)
        return ParseSubclasses(DefaultSubclasses, false);
    return subclasses;
}

inline bool IsStorable(ItemFacts const& item, std::vector<uint32> const& subclasses)
{
    return item.Class == TradeGoodsClass &&
        std::find(subclasses.begin(), subclasses.end(), item.Subclass) != subclasses.end() &&
        item.Stackable > 1 && item.Bonding == 0 && item.Duration == 0 &&
        (item.Flags & (ConjuredFlag | HasLootFlag)) == 0;
}

inline ReagentSplit SplitReagent(uint32 inBags, uint32 stored, uint32 needed)
{
    ReagentSplit split;
    split.FromBags = std::min(inBags, needed);
    split.FromStore = std::min(stored, needed - split.FromBags);
    split.Enough = split.FromBags + split.FromStore == needed;
    return split;
}

inline std::vector<std::string> EncodeBodies(char tag, std::vector<std::string> const& fields,
    std::size_t maxBody = MaxAddonBody)
{
    std::vector<std::string> bodies;
    std::string body;
    for (std::string const& field : fields)
    {
        if (!body.empty() && body.size() + 1 + field.size() > maxBody)
        {
            bodies.push_back(std::move(body));
            body.clear();
        }
        body += body.empty() ? std::string(1, tag) + " " + field : "," + field;
    }
    if (!body.empty())
        bodies.push_back(std::move(body));
    return bodies;
}

inline std::vector<std::string> EncodeEntries(Entries const& entries, std::size_t maxBody = MaxAddonBody)
{
    std::vector<std::string> fields;
    for (Entry const& entry : entries)
        fields.push_back(std::to_string(entry.Item) + ":" + std::to_string(entry.Count) + ":" +
            std::to_string(entry.Professions));
    return EncodeBodies('I', fields, maxBody);
}

inline std::string CleanName(std::string name)
{
    for (char& c : name)
        if (c == ',' || c == ':' || c == '\t' || c == '|')
            c = ' ';
    return name;
}

inline std::vector<std::string> EncodeProfessions(Professions const& professions, std::size_t maxBody = MaxAddonBody)
{
    std::vector<std::string> fields;
    for (auto const& [skill, name] : professions)
        fields.push_back(std::to_string(skill) + ":" + CleanName(name));
    return EncodeBodies('P', fields, maxBody);
}

inline std::vector<std::string> EncodeNames(ItemNames const& names, std::size_t maxBody = MaxAddonBody)
{
    std::vector<std::string> fields;
    for (ItemName const& name : names)
        fields.push_back(std::to_string(name.Item) + ":" + std::to_string(name.Quality) + ":" + CleanName(name.Name));
    return EncodeBodies('N', fields, maxBody);
}

inline std::vector<std::string> EncodeRecipes(Recipes const& recipes, std::size_t maxBody = MaxAddonBody)
{
    std::vector<std::string> fields;
    for (Recipe const& recipe : recipes)
    {
        std::string field = std::to_string(recipe.Spell);
        for (auto const& [item, count] : recipe.Reagents)
            field += ":" + std::to_string(item) + ":" + std::to_string(count);
        fields.push_back(std::move(field));
    }
    return EncodeBodies('R', fields, maxBody);
}

inline std::vector<std::vector<std::string>> DecodeFields(std::vector<std::string> const& bodies, char tag)
{
    std::vector<std::vector<std::string>> rows;
    for (std::string const& body : bodies)
    {
        if (body.size() < 2 || body[0] != tag || body[1] != ' ')
            continue;
        std::string_view rest = std::string_view(body).substr(2);
        while (!rest.empty())
        {
            std::size_t const comma = rest.find(',');
            std::string_view field = rest.substr(0, comma);
            std::vector<std::string> parts;
            for (std::size_t colon = field.find(':'); colon != std::string_view::npos; colon = field.find(':'))
            {
                parts.emplace_back(field.substr(0, colon));
                field = field.substr(colon + 1);
            }
            parts.emplace_back(field);
            rows.push_back(std::move(parts));
            rest = comma == std::string_view::npos ? std::string_view() : rest.substr(comma + 1);
        }
    }
    return rows;
}

inline Entries DecodeEntries(std::vector<std::string> const& bodies)
{
    Entries entries;
    for (std::vector<std::string> const& parts : DecodeFields(bodies, 'I'))
        if (parts.size() == 3)
            entries.push_back({uint32(std::stoul(parts[0])), uint32(std::stoul(parts[1])),
                uint32(std::stoul(parts[2]))});
    return entries;
}

inline Professions DecodeProfessions(std::vector<std::string> const& bodies)
{
    Professions professions;
    for (std::vector<std::string> const& parts : DecodeFields(bodies, 'P'))
        if (parts.size() == 2)
            professions.emplace_back(uint32(std::stoul(parts[0])), parts[1]);
    return professions;
}

inline ItemNames DecodeNames(std::vector<std::string> const& bodies)
{
    ItemNames names;
    for (std::vector<std::string> const& parts : DecodeFields(bodies, 'N'))
        if (parts.size() == 3)
            names.push_back({uint32(std::stoul(parts[0])), uint32(std::stoul(parts[1])), parts[2]});
    return names;
}

inline Recipes DecodeRecipes(std::vector<std::string> const& bodies)
{
    Recipes recipes;
    for (std::vector<std::string> const& parts : DecodeFields(bodies, 'R'))
    {
        if (parts.size() % 2 == 0)
            continue;
        Recipe recipe{uint32(std::stoul(parts[0])), {}};
        for (std::size_t i = 1; i < parts.size(); i += 2)
            recipe.Reagents.emplace_back(uint32(std::stoul(parts[i])), uint32(std::stoul(parts[i + 1])));
        recipes.push_back(std::move(recipe));
    }
    return recipes;
}

inline uint32 ProfessionBit(Professions const& professions, uint32 skill)
{
    for (std::size_t i = 0; i < professions.size() && i < 32; ++i)
        if (professions[i].first == skill)
            return 1u << i;
    return 0;
}
}

#endif
