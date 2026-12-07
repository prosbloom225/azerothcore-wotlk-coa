/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef COA_PTR_SCALED_ITEMS_H
#define COA_PTR_SCALED_ITEMS_H

#include <array>
#include <charconv>
#include <cstdint>
#include <optional>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

namespace PtrScaledItems
{
struct ScaledItem
{
    std::uint32_t entry;
    std::uint32_t baseEntry;
    std::uint32_t itemLevel;
    std::uint32_t quality;
};

inline std::string Encode(std::vector<ScaledItem> const& items)
{
    std::string text;
    for (ScaledItem const& item : items)
    {
        if (!text.empty())
            text += ';';
        text += std::to_string(item.entry) + ':' + std::to_string(item.baseEntry) + ':'
            + std::to_string(item.itemLevel) + ':' + std::to_string(item.quality);
    }
    return text;
}

inline std::optional<std::uint32_t> ParseNumber(std::string_view text)
{
    std::uint32_t value = 0;
    auto const [end, error] = std::from_chars(text.data(), text.data() + text.size(), value);
    if (text.empty() || error != std::errc() || end != text.data() + text.size())
        return std::nullopt;
    return value;
}

inline std::optional<ScaledItem> DecodeRecord(std::string_view record)
{
    std::array<std::uint32_t, 4> values{};
    for (std::size_t index = 0; index < values.size(); ++index)
    {
        std::size_t const separator = record.find(':');
        if ((separator == std::string_view::npos) != (index + 1 == values.size()))
            return std::nullopt;
        std::optional<std::uint32_t> const value = ParseNumber(record.substr(0, separator));
        if (!value)
            return std::nullopt;
        values[index] = *value;
        record = separator == std::string_view::npos ? std::string_view() : record.substr(separator + 1);
    }
    return ScaledItem{ values[0], values[1], values[2], values[3] };
}

inline std::vector<ScaledItem> Decode(std::string_view text)
{
    std::vector<ScaledItem> items;
    while (!text.empty())
    {
        std::size_t const separator = text.find(';');
        if (std::optional<ScaledItem> const item = DecodeRecord(text.substr(0, separator)))
            items.push_back(*item);
        text = separator == std::string_view::npos ? std::string_view() : text.substr(separator + 1);
    }
    return items;
}

inline std::optional<std::size_t> ColumnIndex(std::string_view line, std::string_view column)
{
    std::size_t const open = line.find('(');
    std::size_t const close = line.find(") VALUES (");
    if (open == std::string_view::npos || close == std::string_view::npos || close < open)
        return std::nullopt;

    std::string_view columns = line.substr(open + 1, close - open - 1);
    for (std::size_t index = 0; !columns.empty(); ++index)
    {
        std::size_t const separator = columns.find(", ");
        std::string_view const name = columns.substr(0, separator);
        if (name.size() == column.size() + 2 && name.substr(1, column.size()) == column)
            return index;
        columns = separator == std::string_view::npos ? std::string_view() : columns.substr(separator + 2);
    }
    return std::nullopt;
}

inline std::string RemapLine(std::string const& line,
    std::unordered_map<std::uint32_t, std::uint32_t> const& entries)
{
    static constexpr std::string_view Prefix = "INSERT INTO `item_instance` (";
    static constexpr std::string_view Values = ") VALUES (";
    if (line.compare(0, Prefix.size(), Prefix) != 0)
        return line;

    std::optional<std::size_t> const column = ColumnIndex(line, "itemEntry");
    if (!column)
        return line;

    std::size_t position = line.find(Values) + Values.size();
    for (std::size_t index = 0; position < line.size() && line[position] == '\''; ++index)
    {
        std::size_t const start = position + 1;
        std::size_t end = start;
        while (end < line.size() && line[end] != '\'')
            end += line[end] == '\\' ? 2 : 1;
        if (end >= line.size())
            return line;

        if (index == *column)
        {
            std::optional<std::uint32_t> const entry = ParseNumber(std::string_view(line).substr(start, end - start));
            auto const mapped = entry ? entries.find(*entry) : entries.end();
            if (mapped == entries.end())
                return line;
            std::string remapped = line;
            remapped.replace(start, end - start, std::to_string(mapped->second));
            return remapped;
        }
        position = end + 3;
    }
    return line;
}

inline std::string RemapItemEntries(std::string const& dump,
    std::unordered_map<std::uint32_t, std::uint32_t> const& entries)
{
    if (entries.empty())
        return dump;

    std::string remapped;
    remapped.reserve(dump.size());
    std::size_t start = 0;
    while (start < dump.size())
    {
        std::size_t const end = dump.find('\n', start);
        std::size_t const length = end == std::string::npos ? std::string::npos : end - start;
        remapped += RemapLine(dump.substr(start, length), entries);
        if (end == std::string::npos)
            break;
        remapped += '\n';
        start = end + 1;
    }
    return remapped;
}
}

#endif
