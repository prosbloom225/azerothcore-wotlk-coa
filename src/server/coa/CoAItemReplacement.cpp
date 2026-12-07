/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#include "CoAItemReplacement.h"
#include "AscensionItemScaling.h"
#include "Item.h"
#include "Player.h"
#include <algorithm>

namespace
{
Item* CreateUpgradedCopy(Player* player, Item* item, uint32 entry)
{
    Item* upgraded = Item::CreateItem(entry, 1, player, true);
    if (!upgraded)
        return nullptr;

    upgraded->SetInt32Value(ITEM_FIELD_RANDOM_PROPERTIES_ID, item->GetItemRandomPropertyId());
    upgraded->SetUInt32Value(ITEM_FIELD_PROPERTY_SEED, item->GetItemSuffixFactor());

    player->UpdateEnchantmentDurations();
    for (uint8 slot = PERM_ENCHANTMENT_SLOT; slot < MAX_ENCHANTMENT_SLOT; ++slot)
    {
        EnchantmentSlot const enchantSlot = EnchantmentSlot(slot);
        if (uint32 enchant = item->GetEnchantmentId(enchantSlot))
            upgraded->SetEnchantment(enchantSlot, enchant, item->GetEnchantmentDuration(enchantSlot),
                item->GetEnchantmentCharges(enchantSlot));
    }

    upgraded->SetGuidValue(ITEM_FIELD_CREATOR, item->GetGuidValue(ITEM_FIELD_CREATOR));
    if (item->IsSoulBound())
        upgraded->SetBinding(true);

    uint32 const durability = std::min(item->GetUInt32Value(ITEM_FIELD_DURABILITY),
        upgraded->GetUInt32Value(ITEM_FIELD_MAXDURABILITY));
    if (item->GetUInt32Value(ITEM_FIELD_MAXDURABILITY))
        upgraded->SetUInt32Value(ITEM_FIELD_DURABILITY, durability);
    return upgraded;
}

void RescaleRandomStats(Item const& item, Item& upgraded)
{
    int32 const property = upgraded.GetItemRandomPropertyId();
    if (property < 0)
        upgraded.UpdateItemSuffixFactor();
    else if (property > 0)
        if (int32 const rescaled = ItemScaling::RescaledRandomProperty(property, *item.GetTemplate(),
            *upgraded.GetTemplate()); rescaled != property)
            upgraded.SetItemRandomProperties(rescaled);
}
}

bool ItemReplacement::Replace(Player* player, Item* item, uint32 entry, RandomStats stats)
{
    Item* upgraded = CreateUpgradedCopy(player, item, entry);
    if (!upgraded)
        return false;
    if (stats == RandomStats::Rescale)
        RescaleRandomStats(*item, *upgraded);

    uint8 const bag = item->GetBagSlot();
    uint8 const slot = item->GetSlot();
    uint16 const pos = item->GetPos();
    if (player->IsEquipmentPos(pos))
    {
        player->DestroyItem(bag, slot, true);
        player->EquipItem(pos, upgraded, true);
        player->AutoUnequipOffhandIfNeed();
        return true;
    }

    bool const banked = player->IsBankPos(pos);
    ItemPosCountVec dest;
    InventoryResult result = EQUIP_ERR_ITEM_NOT_FOUND;
    if (banked)
        result = player->CanBankItem(bag, slot, dest, upgraded, true);
    else if (player->IsInventoryPos(pos))
        result = player->CanStoreItem(bag, slot, dest, upgraded, true);

    if (result != EQUIP_ERR_OK)
    {
        player->SendEquipError(result, item, nullptr);
        delete upgraded;
        return false;
    }

    player->DestroyItem(bag, slot, true);
    if (banked)
        player->BankItem(dest, upgraded, true);
    else
    {
        player->StoreItem(dest, upgraded, true);
        player->ItemAddedQuestCheck(entry, 1);
    }
    return true;
}
