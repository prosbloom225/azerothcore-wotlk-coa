#include "../../../src/server/coa/CoAZoneScalingPolicy.h"
#include <cassert>
#include <cmath>
#include <limits>

int main()
{
    using namespace ZoneScaling;
    static_assert(HasOutdoorLevelCap(530) && HasOutdoorLevelCap(571));
    static_assert(!HasOutdoorLevelCap(0) && !HasOutdoorLevelCap(615));
    static_assert(CapOutdoorLevel(75, false) == 60);
    static_assert(CapOutdoorLevel(75, true) == 63);
    static_assert(CapOutdoorLevel(58, false) == 58);
    static_assert(CapOutdoorLevel(61, true) == 61);
    static_assert(IsHighRank(EliteRank, false) && IsHighRank(RareRank, false));
    static_assert(!IsHighRank(0, false) && !IsHighRank(5, false) && !IsHighRank(EliteRank, true));
    static_assert(OutdoorLevel(80, true, false, std::nullopt) == 60);
    static_assert(OutdoorLevel(80, true, true, std::nullopt) == 63);
    static_assert(OutdoorLevel(64, true, false, std::optional<std::uint8_t>(63)) == 63);
    static_assert(OutdoorLevel(70, false, false, std::nullopt) == 70);
    static_assert(HasPlaceholderHealth(WrathExpansion, 1, 4979));
    static_assert(!HasPlaceholderHealth(WrathExpansion, 5742, 3989));
    static_assert(!HasPlaceholderHealth(1, 1, 4979));
    static_assert(!HasPlaceholderHealth(WrathExpansion, 1, 1));
    assert(RatedHealth(4979, 1.0f, 1.0f) == 4979);
    assert(RatedHealth(4979, 3.0f, 1.0f) == 14937);
    assert(RatedHealth(1, 0.1f, 2.0f) == 2);
    static_assert(HellfireHealth(0, 9709).health == 97090 && !HellfireHealth(0, 9709).final);
    static_assert(HellfireHealth(5, 4979).health == 49790 && !HellfireHealth(5, 4979).final);
    static_assert(HellfireHealth(EliteRank, 1).health == 1000000 && HellfireHealth(EliteRank, 1).final);
    static_assert(HellfireHealth(RareEliteRank, 1).health == 1000000 && HellfireHealth(RareEliteRank, 1).final);
    static_assert(HellfireHealth(WorldBossRank, 1).health == 3600000 && HellfireHealth(WorldBossRank, 1).final);
    static_assert(HellfireHealth(RareRank, 1).health == 300000 && HellfireHealth(RareRank, 1).final);
    static_assert(HellfireHealth(0, std::numeric_limits<std::uint32_t>::max()).health ==
        std::numeric_limits<std::uint32_t>::max());
    Definition hellfire{3483, 530, 0, 0.2f, 0.2f};
    Budget ordinary{60, 100000, 1.0f, 1.0f};
    assert(Valid(hellfire) && Valid(ordinary));
    assert(Health(hellfire, ordinary) == 100000);
    Definition zangarmarsh{3521, 530, 1, 0.2f, 0.2f};
    Definition terokkar{3519, 530, 2, 0.2f, 0.2f};
    assert(Health(zangarmarsh, ordinary) == 120000);
    assert(Health(terokkar, ordinary) == 140000);
    assert(std::abs(Melee(terokkar, ordinary) - 1.4f) < 0.00001f);
    assert(std::abs(Spell(terokkar, ordinary) - 1.4f) < 0.00001f);
    zangarmarsh.damageStep = 0.1f;
    assert(Health(zangarmarsh, ordinary) == 120000);
    assert(std::abs(Melee(zangarmarsh, ordinary) - 1.1f) < 0.00001f);
    assert(Health(hellfire, Budget{63, 3600000, 1, 1}) == 3600000);
    assert(!Valid(Budget{64, 1, 1, 1}));
    assert(!Valid(Budget{60, 0, 1, 1}));
    assert(!Valid(Budget{60, 1, -1, 1}));
    assert(!Valid(Definition{3483, 530, 0, -0.1f, 0.2f}));
    assert(!Valid(Definition{3483, 530, 0, std::numeric_limits<float>::quiet_NaN(), 0.2f}));
    assert(!Valid(Budget{60, 1, std::numeric_limits<float>::infinity(), 1}));
    assert(Health(terokkar, Budget{63, std::numeric_limits<unsigned>::max(), 1, 1}) ==
        std::numeric_limits<unsigned>::max());
}
