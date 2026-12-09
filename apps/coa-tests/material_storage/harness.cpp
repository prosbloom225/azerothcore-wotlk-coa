#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <utility>
#include <vector>

using uint8 = std::uint8_t;
using uint32 = std::uint32_t;
using uint64 = std::uint64_t;

// ACTUAL_POLICY

using namespace CoAMaterialStoragePolicy;

namespace
{
int failures = 0;

void Check(bool condition, char const* label)
{
    if (!condition)
    {
        std::cerr << "FAIL: " << label << '\n';
        ++failures;
    }
}

bool Same(ReagentSplit const& split, uint32 bags, uint32 store, bool enough)
{
    return split.FromBags == bags && split.FromStore == store && split.Enough == enough;
}
}

int main()
{
    std::vector<uint32> const enchanting = ParseSubclasses("12");
    Check(IsStorable({7, 12, 20, 0, 0, 0}, enchanting), "Strange Dust is storable");
    Check(IsStorable({7, 12, 10, 0, 1024, 0}, enchanting), "Lesser Magic Essence is storable");
    Check(!IsStorable({7, 12, 1, 1, 0, 0}, enchanting), "Runed Copper Rod is a tool, not storable");
    Check(!IsStorable({7, 12, 1, 0, 0, 0}, enchanting), "Copper Rod does not stack");
    Check(!IsStorable({7, 12, 20, 1, 0, 0}, enchanting), "a binding material is not storable");
    Check(!IsStorable({7, 12, 20, 0, 0x4, 0}, enchanting), "an openable item is not storable");
    Check(!IsStorable({7, 12, 20, 0, 0x2, 0}, enchanting), "a conjured item is not storable");
    Check(!IsStorable({7, 12, 20, 0, 0, 3600}, enchanting), "an expiring item is not storable");
    Check(!IsStorable({7, 5, 20, 0, 0, 0}, enchanting), "cloth is outside the enchanting default");
    Check(!IsStorable({0, 12, 20, 0, 0, 0}, enchanting), "a consumable of subclass 12 is not a trade good");
    Check(IsStorable({7, 5, 20, 0, 0, 0}, ParseSubclasses("12, 5")), "configured cloth is storable");

    Check(ParseSubclasses("") == std::vector<uint32>{12}, "empty config falls back to enchanting");
    Check(ParseSubclasses("x y") == std::vector<uint32>{12}, "junk config falls back to enchanting");
    Check((ParseSubclasses("12,5;12 6") == std::vector<uint32>{12, 5, 6}), "separators and duplicates");
    Check(ParseSubclasses("99999999999") == std::vector<uint32>{12}, "overflowing value is ignored");

    Check(Same(SplitReagent(3, 10, 5), 3, 2, true), "bags first, store pays the rest");
    Check(Same(SplitReagent(5, 0, 5), 5, 0, true), "bags alone");
    Check(Same(SplitReagent(9, 4, 5), 5, 0, true), "bags hold more than needed");
    Check(Same(SplitReagent(0, 7, 5), 0, 5, true), "store alone");
    Check(Same(SplitReagent(0, 1, 2), 0, 1, false), "store short");
    Check(Same(SplitReagent(1, 0, 2), 1, 0, false), "bags short without store");

    Entries entries;
    for (uint32 i = 0; i < 60; ++i)
        entries.emplace_back(1203148 + i * 1000, 4294967295u - i);
    std::vector<std::string> const bodies = EncodeEntries(entries);
    Check(bodies.size() > 1, "many entries split into several bodies");
    for (std::string const& body : bodies)
        Check(body.size() <= MaxAddonBody && body.compare(0, 2, "I ") == 0, "body within the addon limit");
    Check(DecodeEntries(bodies) == entries, "bodies decode to the input");
    Check(EncodeEntries({}).empty(), "empty storage sends no bodies");
    Check((EncodeEntries({{10940, 3}}) == std::vector<std::string>{"I 10940:3"}), "single entry format");

    if (failures)
        return EXIT_FAILURE;
    std::cout << "material storage policy: ok\n";
    return EXIT_SUCCESS;
}
