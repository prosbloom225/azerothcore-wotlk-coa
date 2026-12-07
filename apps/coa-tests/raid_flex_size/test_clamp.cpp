#include "FlexHealth.h"

#include <cstdio>
#include <cstdlib>

namespace
{
    int failures = 0;

    void Expect(uint32 players, uint32 expected)
    {
        uint32 const actual = coa_flex::ClampRaidSize(players);
        if (actual != expected)
        {
            std::printf("FAIL: %u players clamp to %u, expected %u\n", players, actual, expected);
            ++failures;
        }
    }
}

int main()
{
    static_assert(coa_flex::FLEX_MIN_PLAYERS == 5);
    static_assert(coa_flex::FLEX_MAX_PLAYERS == 25);
    Expect(0, 5);
    Expect(1, 5);
    Expect(4, 5);
    Expect(5, 5);
    Expect(7, 7);
    Expect(9, 9);
    Expect(10, 10);
    Expect(18, 18);
    Expect(25, 25);
    Expect(26, 25);
    Expect(40, 25);
    return failures ? EXIT_FAILURE : EXIT_SUCCESS;
}
