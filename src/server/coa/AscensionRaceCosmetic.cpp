/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */
#include "AscensionRaceCosmetic.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "PlayerScript.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "UnitScript.h"
#include "WorldPacket.h"
#include <array>
#include <mutex>
#include <optional>
#include <unordered_map>

namespace
{
struct RaceLook
{
    uint32 PresetEntry = 0;
    uint32 Display = 0;
    bool GearChanged = false;
};

std::mutex LooksMutex;
std::unordered_map<ObjectGuid, RaceLook> Looks;

constexpr std::array<EquipmentSlots, 11> LookSlots = {
    EQUIPMENT_SLOT_HEAD, EQUIPMENT_SLOT_SHOULDERS, EQUIPMENT_SLOT_BODY, EQUIPMENT_SLOT_CHEST, EQUIPMENT_SLOT_WAIST,
    EQUIPMENT_SLOT_LEGS, EQUIPMENT_SLOT_FEET, EQUIPMENT_SLOT_WRISTS, EQUIPMENT_SLOT_HANDS, EQUIPMENT_SLOT_BACK,
    EQUIPMENT_SLOT_TABARD };

std::optional<RaceLook> FindLook(Player const* player)
{
    std::lock_guard lock(LooksMutex);
    auto const itr = Looks.find(player->GetGUID());
    return itr == Looks.end() ? std::nullopt : std::optional<RaceLook>(itr->second);
}

uint32 VisibleDisplay(Player const* player, EquipmentSlots slot)
{
    if ((slot == EQUIPMENT_SLOT_HEAD && player->HasPlayerFlag(PLAYER_FLAGS_HIDE_HELM)) ||
        (slot == EQUIPMENT_SLOT_BACK && player->HasPlayerFlag(PLAYER_FLAGS_HIDE_CLOAK)))
        return 0;
    ItemTemplate const* item =
        sObjectMgr->GetItemTemplate(player->GetUInt32Value(PLAYER_VISIBLE_ITEM_1_ENTRYID + slot * 2));
    return item ? item->DisplayInfoID : 0;
}

void BroadcastLook(Player* player)
{
    WorldPacket look = AscensionRaceCosmetic::LookPacket(player);
    player->SendMessageToSet(&look, true);
}

void ForgetLook(Player* player)
{
    std::lock_guard lock(LooksMutex);
    Looks.erase(player->GetGUID());
}
}

namespace AscensionRaceCosmetic
{
void Apply(Player* player, uint32 presetEntry)
{
    CreatureDisplayPreset const* preset = sAscensionPresets->GetPreset(presetEntry);
    if (!preset)
        return;

    std::optional<RaceLook> const current = FindLook(player);
    bool const foreign = HasForeignModel(player);
    if (current && current->PresetEntry == presetEntry && player->GetNativeDisplayId() == preset->display_id &&
        (foreign || sAscensionPresets->GetActivePresetOverride(player->GetGUID()) == preset))
        return;

    {
        std::lock_guard lock(LooksMutex);
        Looks[player->GetGUID()] = RaceLook{presetEntry, preset->display_id, false};
    }
    player->SetNativeDisplayId(preset->display_id);
    if (foreign)
        return;
    sAscensionPresets->SetActivePresetOverride(player->GetGUID(), presetEntry, preset->display_id);
    player->RestoreDisplayId();
    if (player->GetDisplayId() != preset->display_id)
        return;
    player->SetUnitFlag2(UNIT_FLAG2_MIRROR_IMAGE);
    if (player->IsInWorld())
        BroadcastLook(player);
}

void Clear(Player* player)
{
    std::optional<RaceLook> const current = FindLook(player);
    if (!current)
        return;

    ForgetLook(player);
    if (CreatureDisplayPreset const* preset = sAscensionPresets->GetActivePresetOverride(player->GetGUID());
        preset && preset->entry == current->PresetEntry)
        sAscensionPresets->ClearActivePresetOverride(player->GetGUID());
    player->RemoveUnitFlag2(UNIT_FLAG2_MIRROR_IMAGE);
    player->SetByteValue(UNIT_FIELD_BYTES_0, 2, player->GetByteValue(PLAYER_BYTES_3, 0));
    player->InitDisplayIds();
    player->RestoreDisplayId();
}

bool HasForeignModel(Player const* player)
{
    if (player->GetVehicle())
        return true;
    for (AuraEffect const* effect : player->GetAuraEffectsByType(SPELL_AURA_TRANSFORM))
    {
        Aura const* aura = effect->GetBase();
        AuraApplication const* application = aura->GetApplicationOfTarget(player->GetGUID());
        uint32 const family = aura->GetSpellInfo()->SpellFamilyName;
        if (!application || !application->IsPositive() || family == SPELLFAMILY_GENERIC ||
            family == SPELLFAMILY_POTION || aura->GetSpellInfo()->HasAttribute(SPELL_ATTR0_NO_IMMUNITIES) ||
            aura->GetCasterGUID() != player->GetGUID() || aura->GetCastItemGUID())
            return true;
    }
    return false;
}

bool IsActive(Player const* player)
{
    return FindLook(player).has_value();
}

uint32 ActiveDisplay(Player const* player)
{
    std::optional<RaceLook> const current = FindLook(player);
    return current ? current->Display : 0;
}

CreatureDisplayPreset BuildLook(Player const* player)
{
    CreatureDisplayPreset look;
    if (std::optional<RaceLook> const current = FindLook(player))
        if (CreatureDisplayPreset const* preset = sAscensionPresets->GetPreset(current->PresetEntry))
            look = *preset;
    look.class_id = player->getClass();
    look.guild_id = player->GetGuildId();
    for (std::size_t index = 0; index < LookSlots.size(); ++index)
        look.items[index] = VisibleDisplay(player, LookSlots[index]);
    return look;
}

WorldPacket LookPacket(Player const* player)
{
    CreatureDisplayPreset const look = BuildLook(player);
    WorldPacket packet(SMSG_MIRRORIMAGE_DATA, 68);
    packet << player->GetGUID() << uint32(look.display_id) << uint8(look.race) << uint8(look.gender)
           << uint8(look.class_id) << uint8(look.skin) << uint8(look.face) << uint8(look.hair)
           << uint8(look.haircolor) << uint8(look.facialhair) << uint32(look.guild_id);
    for (uint32 item : look.items)
        packet << uint32(item);
    return packet;
}

void MarkGearChanged(Player const* player)
{
    std::lock_guard lock(LooksMutex);
    if (auto itr = Looks.find(player->GetGUID()); itr != Looks.end())
        itr->second.GearChanged = true;
}

void FlushGear(Player* player)
{
    {
        std::lock_guard lock(LooksMutex);
        auto itr = Looks.find(player->GetGUID());
        if (itr == Looks.end() || !itr->second.GearChanged)
            return;
        itr->second.GearChanged = false;
        if (player->GetDisplayId() != itr->second.Display)
            return;
    }
    if (player->IsInWorld())
        BroadcastLook(player);
}
}

class coa_race_cosmetic_display : public UnitScript
{
public:
    coa_race_cosmetic_display() : UnitScript("coa_race_cosmetic_display", true, { UNITHOOK_ON_DISPLAYID_CHANGE }) { }

    void OnDisplayIdChange(Unit* unit, uint32 displayId) override
    {
        Player* player = unit->ToPlayer();
        if (!player)
            return;
        uint32 const raceDisplay = AscensionRaceCosmetic::ActiveDisplay(player);
        if (!raceDisplay)
            return;
        if (displayId == raceDisplay)
        {
            if (!player->HasUnitFlag2(UNIT_FLAG2_MIRROR_IMAGE))
                player->SetUnitFlag2(UNIT_FLAG2_MIRROR_IMAGE);
            return;
        }
        if (AscensionRaceCosmetic::HasForeignModel(player))
        {
            player->RemoveUnitFlag2(UNIT_FLAG2_MIRROR_IMAGE);
            return;
        }
        player->SetDisplayId(raceDisplay);
        player->RecalculateObjectScale();
    }
};

class coa_race_cosmetic_player : public PlayerScript
{
public:
    coa_race_cosmetic_player() : PlayerScript("coa_race_cosmetic_player", { PLAYERHOOK_ON_LOGOUT }) { }

    void OnPlayerLogout(Player* player) override
    {
        if (!AscensionRaceCosmetic::IsActive(player))
            return;
        ForgetLook(player);
        sAscensionPresets->ClearActivePresetOverride(player->GetGUID());
    }
};

void AddSC_AscensionRaceCosmetic()
{
    new coa_race_cosmetic_display();
    new coa_race_cosmetic_player();
}
