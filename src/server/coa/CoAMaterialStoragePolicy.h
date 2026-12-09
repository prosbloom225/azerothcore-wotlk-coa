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

using Entries = std::vector<std::pair<uint32, uint32>>;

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

inline std::vector<std::string> EncodeEntries(Entries const& entries, std::size_t maxBody = MaxAddonBody)
{
    std::vector<std::string> bodies;
    std::string body;
    for (auto const& [item, count] : entries)
    {
        std::string const entry = std::to_string(item) + ":" + std::to_string(count);
        if (!body.empty() && body.size() + 1 + entry.size() > maxBody)
        {
            bodies.push_back(std::move(body));
            body.clear();
        }
        body += body.empty() ? "I " + entry : "," + entry;
    }
    if (!body.empty())
        bodies.push_back(std::move(body));
    return bodies;
}

inline Entries DecodeEntries(std::vector<std::string> const& bodies)
{
    Entries entries;
    for (std::string const& body : bodies)
    {
        if (body.size() < 2 || body.compare(0, 2, "I ") != 0)
            continue;
        std::string_view rest = std::string_view(body).substr(2);
        while (!rest.empty())
        {
            std::size_t const comma = rest.find(',');
            std::string_view const entry = rest.substr(0, comma);
            std::size_t const colon = entry.find(':');
            if (colon != std::string_view::npos)
                entries.emplace_back(uint32(std::stoul(std::string(entry.substr(0, colon)))),
                    uint32(std::stoul(std::string(entry.substr(colon + 1)))));
            rest = comma == std::string_view::npos ? std::string_view() : rest.substr(comma + 1);
        }
    }
    return entries;
}
}

#endif
