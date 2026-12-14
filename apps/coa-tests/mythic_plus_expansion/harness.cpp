#include "MythicPlusExpansion.h"
#include <cassert>

using namespace CoaMythicPlus::Expansion;

static_assert(AffixTier(0) == 0 && AffixTier(1) == 1 && AffixTier(2) == 1);
static_assert(InKeyPool(1, 5, 1, 2) && !InKeyPool(0, 5, 1, 2));
static_assert(!InKeyPool(2, 5, 2, 1) && !InKeyPool(1, 20, 1, 2));
static_assert(Parse("WotLK") == 2 && Parse("tbc") == 1 && Parse("classic") == 0 && !Parse("cata"));
constexpr CoinItems coins{ 1414500, 1414529, 1414530 };
static_assert(coins.For(0) == 1414500 && coins.For(1) == 1414529 && coins.For(2) == 1414530);

int main()
{
    for (unsigned level = 0; level <= 255; ++level)
    {
        float const original = 1.0f + level * 0.15f;
        assert(MagicMultiplier(0, level, original) == original);
        assert(MagicMultiplier(3, level, original) == original);
        for (unsigned expansion : {1u, 2u})
        {
            assert(MagicMultiplier(expansion, level, 1.0f) == 1.0f);
            if (level <= 4)
                assert(MagicMultiplier(expansion, level, original) == original);
            else
                assert(MagicMultiplier(expansion, level, 100.0f) >
                    MagicMultiplier(expansion, level - 1, level == 5 ? 1.28f : 100.0f));
        }
    }
    for (unsigned expansion : {1u, 2u})
    {
        assert(MagicMultiplier(expansion, 5, 1.35f) == 1.35f);
        assert(MagicMultiplier(expansion, 7, 1.57f) == 1.50f);
        assert(MagicMultiplier(expansion, 10, 2.07f) == 1.75f);
        assert(MagicMultiplier(expansion, 12, 2.40f) == 1.90f);
        assert(MagicMultiplier(expansion, 15, 2.97f) == 2.10f);
        assert(MagicMultiplier(expansion, 18, 3.64f) == 2.30f);
        assert(MagicMultiplier(expansion, 20, 4.14f) == 2.45f);
        assert(MagicMultiplier(expansion, 25, 5.63f) == 2.80f);
        assert(MagicMultiplier(expansion, 30, 7.41f) == 3.15f);
    }

    CacheLadders caches;
    caches.Set(1, 1, 10300001);
    caches.Set(2, 1, 10300101);
    caches.Set(2, 12, 10300112);
    assert(caches.Get(1, 1, 12) == 10300001);
    assert(caches.Get(2, 1, 12) == 10300101);
    assert(caches.Get(2, 15, 12) == 10300112);
    assert(caches.Get(2, 2, 12) == 0);
    assert(caches.ExpansionOf(10300101) == 2);

    PendingKeys pending;
    pending.Queue(0, 1);
    pending.Queue(1, 2);
    assert(pending.Take(1) == 2);
    assert(!pending.Take(1));
    assert(pending.Take(0) == 1);
    assert(pending.Empty());
}
