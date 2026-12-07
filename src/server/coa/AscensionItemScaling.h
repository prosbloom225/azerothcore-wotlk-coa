#ifndef COA_ASCENSION_ITEM_SCALING_H
#define COA_ASCENSION_ITEM_SCALING_H

#include <array>
#include <cstdint>
#include <memory>
#include <optional>
#include <unordered_set>

class WorldPacket;
class WorldSession;
struct ItemTemplate;

namespace ItemScaling
{
using ClientItemRow = std::array<std::uint32_t, 8>;

struct RuneRecord
{
    std::uint32_t baseEntry;
    std::uint32_t itemLevel;
    std::uint32_t quality;
};

std::uint32_t AcquireRuneEntry(std::uint32_t baseEntry, std::uint32_t itemLevel, std::uint32_t quality);
std::uint32_t BaseEntry(std::uint32_t entry);
std::optional<ClientItemRow> ClientRow(std::uint32_t entry);
std::unique_ptr<ItemTemplate> DeriveTemplate(std::uint32_t entry, ItemTemplate const& base,
    std::uint32_t itemLevel, std::uint32_t quality = 0);
void HandleStatQuery(WorldSession* session, WorldPacket const& packet);
bool LiftableEntry(std::uint32_t entry);
bool NativeScalableEntry(std::uint32_t entry);
std::optional<RuneRecord> RuneRecordOf(std::uint32_t entry);
void RebracketDisenchant(ItemTemplate& scaled, ItemTemplate const& base, std::uint32_t itemLevel);
std::int32_t RescaledRandomProperty(std::int32_t propertyId, ItemTemplate const& from, ItemTemplate const& to);
void SetUnliftableEntries(std::unordered_set<std::uint32_t> entries);
}

#endif
