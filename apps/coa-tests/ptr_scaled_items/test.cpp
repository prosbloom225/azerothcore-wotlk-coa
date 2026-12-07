#include "../../../src/server/coa/CoAPtrScaledItems.h"
#include <cassert>
#include <string>
#include <vector>

int main()
{
    using namespace PtrScaledItems;

    std::vector<ScaledItem> const items{ { 4400001, 21849, 68, 4 }, { 4400002, 23758, 75, 4 } };
    std::string const text = Encode(items);
    assert(text == "4400001:21849:68:4;4400002:23758:75:4");
    std::vector<ScaledItem> const decoded = Decode(text);
    assert(decoded.size() == 2);
    assert(decoded[1].entry == 4400002 && decoded[1].baseEntry == 23758);
    assert(decoded[1].itemLevel == 75 && decoded[1].quality == 4);

    assert(Decode("4400001:21849:68:4;bad;4400002:23758:75:4").size() == 2);
    assert(Decode("1:2:3;4:5:6:x;7:8:9:10:11").empty());
    assert(Decode("").empty());

    std::string const dump =
        "INSERT INTO `character_inventory` (`guid`, `bag`, `slot`, `item`) VALUES ('7', '0', '1', '4400001');\n"
        "INSERT INTO `item_instance` (`guid`, `itemEntry`, `owner_guid`, `text`) "
        "VALUES ('4400001', '4400001', '7', 'it\\'s 4400001');\n"
        "INSERT INTO `item_instance` (`guid`, `itemEntry`, `owner_guid`, `text`) VALUES ('12', '21849', '7', '');\n"
        "INSERT INTO `item_instance` (`text`, `itemEntry`) VALUES ('a\\', b', '4400002');\n";
    std::string const expected =
        "INSERT INTO `character_inventory` (`guid`, `bag`, `slot`, `item`) VALUES ('7', '0', '1', '4400001');\n"
        "INSERT INTO `item_instance` (`guid`, `itemEntry`, `owner_guid`, `text`) "
        "VALUES ('4400001', '4400050', '7', 'it\\'s 4400001');\n"
        "INSERT INTO `item_instance` (`guid`, `itemEntry`, `owner_guid`, `text`) VALUES ('12', '21849', '7', '');\n"
        "INSERT INTO `item_instance` (`text`, `itemEntry`) VALUES ('a\\', b', '23758');\n";
    assert(RemapItemEntries(dump, { { 4400001, 4400050 }, { 4400002, 23758 } }) == expected);
    assert(RemapItemEntries(dump, {}) == dump);
    return 0;
}
