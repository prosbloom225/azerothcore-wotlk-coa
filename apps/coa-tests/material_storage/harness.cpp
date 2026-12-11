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
    std::vector<uint32> const defaults = ParseSubclasses(DefaultSubclasses);
    Check(IsStorable({7, 12, 20, 0, 0, 0}, enchanting), "Strange Dust is storable");
    Check(IsStorable({7, 12, 10, 0, 1024, 0}, enchanting), "Lesser Magic Essence is storable");
    Check(!IsStorable({7, 12, 1, 1, 0, 0}, enchanting), "Runed Copper Rod is a tool, not storable");
    Check(!IsStorable({7, 12, 1, 0, 0, 0}, enchanting), "Copper Rod does not stack");
    Check(!IsStorable({7, 12, 20, 1, 0, 0}, enchanting), "a binding material is not storable");
    Check(!IsStorable({7, 12, 20, 0, 0x4, 0}, enchanting), "an openable item is not storable");
    Check(!IsStorable({7, 12, 20, 0, 0x2, 0}, enchanting), "a conjured item is not storable");
    Check(!IsStorable({7, 12, 20, 0, 0, 3600}, enchanting), "an expiring item is not storable");
    Check(!IsStorable({7, 5, 20, 0, 0, 0}, enchanting), "cloth is outside an enchanting-only list");
    Check(!IsStorable({0, 12, 20, 0, 0, 0}, enchanting), "a consumable of subclass 12 is not a trade good");
    Check(IsStorable({7, 5, 20, 0, 0, 0}, ParseSubclasses("12, 5")), "configured cloth is storable");

    std::vector<uint32> const professions{1, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13};
    Check(defaults == professions, "default covers every profession material subclass");
    Check(IsStorable({7, 5, 20, 0, 0, 0}, defaults), "Linen Cloth is storable by default");
    Check(IsStorable({7, 9, 20, 0, 0, 0}, defaults), "Peacebloom is storable by default");
    Check(IsStorable({7, 7, 20, 0, 0, 0}, defaults), "Copper Ore is storable by default");
    Check(!IsStorable({7, 2, 100, 0, 0, 0}, defaults), "Rough Dynamite is used, not crafted with");
    Check(!IsStorable({7, 3, 20, 0, 0, 0}, defaults), "a scope is used, not crafted with");
    Check(!IsStorable({7, 14, 20, 0, 0, 0}, defaults), "Armor Vellum is not a recipe reagent");
    Check(!IsStorable({7, 15, 20, 0, 0, 0}, defaults), "Weapon Vellum is not a recipe reagent");
    Check(!IsStorable({7, 0, 20, 0, 0, 0}, defaults), "generic trade goods are left out");

    Check(ParseSubclasses("") == professions, "empty config falls back to the defaults");
    Check(ParseSubclasses("x y") == professions, "junk config falls back to the defaults");
    Check((ParseSubclasses("12,5;12 6") == std::vector<uint32>{12, 5, 6}), "separators and duplicates");
    Check(ParseSubclasses("99999999999") == professions, "overflowing value is ignored");

    Check(Same(SplitReagent(3, 10, 5), 3, 2, true), "bags first, store pays the rest");
    Check(Same(SplitReagent(5, 0, 5), 5, 0, true), "bags alone");
    Check(Same(SplitReagent(9, 4, 5), 5, 0, true), "bags hold more than needed");
    Check(Same(SplitReagent(0, 7, 5), 0, 5, true), "store alone");
    Check(Same(SplitReagent(0, 1, 2), 0, 1, false), "store short");
    Check(Same(SplitReagent(1, 0, 2), 1, 0, false), "bags short without store");

    Entries entries;
    for (uint32 i = 0; i < 60; ++i)
        entries.push_back({1203148 + i * 1000, 4294967295u - i, 0xFFFFFFFFu >> (i % 32)});
    std::vector<std::string> const bodies = EncodeEntries(entries);
    Check(bodies.size() > 1, "many entries split into several bodies");
    for (std::string const& body : bodies)
        Check(body.size() <= MaxAddonBody && body.compare(0, 2, "I ") == 0, "body within the addon limit");
    Check(DecodeEntries(bodies) == entries, "bodies decode to the input");
    Check(EncodeEntries({}).empty(), "empty storage sends no bodies");
    Check((EncodeEntries({{10940, 3, 8}}) == std::vector<std::string>{"I 10940:3:8"}), "single entry format");

    Professions const skills{{171, "Alchemy"}, {164, "Blacksmithing"}, {185, "Cooking"}, {333, "Enchanting"},
        {197, "Tailoring"}, {999, "Odd, name: with|separators"}};
    std::vector<std::string> const professionBodies = EncodeProfessions(skills, 40);
    Check(professionBodies.size() > 1, "a long profession list splits into several bodies");
    for (std::string const& body : professionBodies)
        Check(body.size() <= 40 && body.compare(0, 2, "P ") == 0, "profession body within its limit");
    Professions const decoded = DecodeProfessions(professionBodies);
    Check(decoded.size() == skills.size() && decoded[3] == skills[3], "professions decode in order");
    Check(decoded[5].second == "Odd  name  with separators", "separators in a name are blanked");
    Check(ProfessionBit(skills, 171) == 1 && ProfessionBit(skills, 333) == 8, "bits follow list order");
    Check(ProfessionBit(skills, 755) == 0, "an unlisted profession has no bit");
    Check(DecodeEntries(professionBodies).empty() && DecodeProfessions(bodies).empty(), "tags keep kinds apart");

    ItemNames names;
    for (uint32 i = 0; i < 40; ++i)
        names.push_back({10940 + i, i % 6, "Greater Eternal Essence " + std::to_string(i)});
    names.push_back({1303732, 3, "Ghostly, Garments: of|Doom"});
    std::vector<std::string> const nameBodies = EncodeNames(names);
    Check(nameBodies.size() > 1, "many names split into several bodies");
    for (std::string const& body : nameBodies)
        Check(body.size() <= MaxAddonBody && body.compare(0, 2, "N ") == 0, "name body within the addon limit");
    ItemNames const decodedNames = DecodeNames(nameBodies);
    Check(decodedNames.size() == names.size() && decodedNames[7] == names[7], "names decode in order");
    Check(decodedNames.back().Name == "Ghostly  Garments  of Doom", "separators in an item name are blanked");
    Check((EncodeNames({{10940, 1, "Strange Dust"}}) == std::vector<std::string>{"N 10940:1:Strange Dust"}),
        "single name format");

    Recipes recipes;
    for (uint32 i = 0; i < 50; ++i)
        recipes.push_back({7418 + i, {{10940, 1 + i}, {10938, 2}, {4470, 1}}});
    recipes.push_back({13628, {{11128, 1}}});
    std::vector<std::string> const recipeBodies = EncodeRecipes(recipes);
    Check(recipeBodies.size() > 1, "many recipes split into several bodies");
    for (std::string const& body : recipeBodies)
        Check(body.size() <= MaxAddonBody && body.compare(0, 2, "R ") == 0, "recipe body within the addon limit");
    Check(DecodeRecipes(recipeBodies) == recipes, "recipes decode with reagents in order");
    Check((EncodeRecipes({{7418, {{10940, 1}, {10938, 2}}}}) == std::vector<std::string>{"R 7418:10940:1:10938:2"}),
        "single recipe format");
    Check(DecodeRecipes(nameBodies).empty() && DecodeNames(recipeBodies).empty() && DecodeEntries(recipeBodies).empty(),
        "recipe and name tags stay apart");

    if (failures)
        return EXIT_FAILURE;
    std::cout << "material storage policy: ok\n";
    return EXIT_SUCCESS;
}
