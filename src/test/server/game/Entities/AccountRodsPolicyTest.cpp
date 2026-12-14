#include "AscensionAccountRodsPolicy.h"
#include <gtest/gtest.h>
#include <map>

using namespace CoAAccountRecipes;

namespace
{
    constexpr uint32_t Enchanting = 333;

    constexpr uint32_t CopperRod = 6218;
    constexpr uint32_t ArcaniteRod = 16207;
    constexpr uint32_t FelIronRod = 22461;
    constexpr uint32_t AdamantiteRod = 22462;
    constexpr uint32_t EterniumRod = 22463;
    constexpr uint32_t TitaniumRod = 44452;
    constexpr uint32_t CobaltRod = 44451;
    constexpr uint32_t DispenserOne = 8263502;
    constexpr uint32_t DispenserThree = 8263504;
    constexpr uint32_t MiningPick = 2901;

    constexpr uint32_t CopperMask = 0x10;
    constexpr uint32_t ArcaniteMask = 0x1F0;
    constexpr uint32_t FelIronMask = 0x3F0;
    constexpr uint32_t AdamantiteMask = 0x7F0;
    constexpr uint32_t EterniumMask = 0xFF0;
    constexpr uint32_t TitaniumMask = 0x1FF0;

    RodLadder RealmLadder()
    {
        RodLadder ladder;
        ladder.AddItem(CopperRod, CopperMask, 0, 0);
        ladder.AddItem(ArcaniteRod, ArcaniteMask, 0, 0);
        ladder.AddItem(FelIronRod, FelIronMask, 0, 0);
        ladder.AddItem(AdamantiteRod, AdamantiteMask, Enchanting, 350);
        ladder.AddItem(EterniumRod, EterniumMask, Enchanting, 375);
        ladder.AddItem(TitaniumRod, TitaniumMask, Enchanting, 425);
        ladder.AddItem(CobaltRod, 0, Enchanting, 375);
        ladder.AddItem(DispenserOne, 0x1FE1F0, 0, 0);
        ladder.AddItem(DispenserThree, 0x1FFFF0, 0, 0);
        ladder.AddItem(MiningPick, 0x40000, 0, 0);
        return ladder;
    }

    uint32_t BestFor(RodLadder const& ladder, uint32_t unlocked, uint32_t enchanting)
    {
        std::map<uint32_t, uint32_t> skills = { { Enchanting, enchanting } };
        Rod const* rod = ladder.Best(unlocked, [&skills](uint32_t skill) { return skills[skill]; });
        return rod ? rod->item : 0;
    }
}

TEST(CoAAccountRods, OnlyPlainRodsAreGrantable)
{
    RodLadder const ladder = RealmLadder();
    EXPECT_EQ(ladder.Size(), 6u);
    EXPECT_EQ(ladder.RodOf(CobaltRod), 0u);
    EXPECT_EQ(ladder.RodOf(MiningPick), 0u);
}

TEST(CoAAccountRods, DispensersUnlockTheirRodTier)
{
    RodLadder const ladder = RealmLadder();
    EXPECT_EQ(ladder.RodOf(DispenserOne), ArcaniteMask);
    EXPECT_EQ(ladder.RodOf(DispenserThree), TitaniumMask);
    EXPECT_EQ(BestFor(ladder, ladder.RodOf(DispenserThree), 450), TitaniumRod);
}

TEST(CoAAccountRods, TheHighestUnlockedRodIsShared)
{
    RodLadder const ladder = RealmLadder();
    EXPECT_EQ(BestFor(ladder, TitaniumMask, 450), TitaniumRod);
    EXPECT_EQ(BestFor(ladder, EterniumMask, 450), EterniumRod);
    EXPECT_EQ(BestFor(ladder, CopperMask, 450), CopperRod);
    EXPECT_EQ(BestFor(ladder, 0, 450), 0u);
}

TEST(CoAAccountRods, EnchantingSkillCapsTheSharedRod)
{
    RodLadder const ladder = RealmLadder();
    EXPECT_EQ(BestFor(ladder, TitaniumMask, 1), FelIronRod);
    EXPECT_EQ(BestFor(ladder, TitaniumMask, 350), AdamantiteRod);
    EXPECT_EQ(BestFor(ladder, TitaniumMask, 424), EterniumRod);
    EXPECT_EQ(BestFor(ladder, TitaniumMask, 425), TitaniumRod);
}

TEST(CoAAccountRods, HigherRodsCoverLowerRequirements)
{
    EXPECT_TRUE(CoversRod(TitaniumMask, CopperMask));
    EXPECT_TRUE(CoversRod(TitaniumMask, EterniumMask));
    EXPECT_FALSE(CoversRod(EterniumMask, TitaniumMask));
    EXPECT_FALSE(CoversRod(TitaniumMask, 0));
}
