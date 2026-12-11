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
