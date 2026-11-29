local _, ns = ...

-- Engineering recipes that make gear, from Wowhead's WoW Forever
-- recipe database (29 November 2026). Used to suggest pieces to craft
-- and wear. Armor type, slot and, when missing here, the required level
-- come from the game client.
--   spell, item, skill to learn, skill where it turns green,
--   required character level (0 = read from the game), quality, where the recipe comes from
ns.GEAR = {
    { 3925, 4362, 50, 95, 5, 2, "trainer" }, -- Rough Boomstick
    { 7430, 6219, 50, 80, 0, 1, "trainer" }, -- Arclight Spanner
    { 3934, 4368, 100, 145, 0, 2, "trainer" }, -- Flying Tiger Goggles
    { 3936, 4369, 105, 142, 16, 2, "trainer" }, -- Deadly Blunderbuss
    { 3939, 4372, 120, 157, 19, 2, "vendor" }, -- Lovingly Crafted Boomstick
    { 3940, 4373, 120, 157, 0, 2, "drop" }, -- Shadow Goggles
    { 9269, 7506, 125, 162, 0, 2, "vendor" }, -- Gnomish Universal Remote
    { 3949, 4379, 130, 167, 21, 2, "trainer" }, -- Silver-plated Shotgun
    { 3952, 4381, 140, 177, 0, 2, "vendor" }, -- Minor Recombobulator
    { 3954, 4383, 145, 182, 24, 2, "drop" }, -- Moonsight Rifle
    { 3956, 4385, 150, 187, 0, 2, "trainer" }, -- Green Tinted Goggles
    { 9273, 7148, 165, 180, 0, 1, "vendor" }, -- Goblin Jumper Cables
    { 12587, 10499, 175, 205, 0, 2, "drop" }, -- Bright-Eye Goggles
    { 1308178, 280306, 175, 182, 30, 2, "vendor" }, -- Whimsical Waistwrap
    { 1308179, 280307, 175, 182, 30, 2, "vendor" }, -- Gizmo Girdle
    { 1308180, 280308, 175, 182, 30, 2, "vendor" }, -- Clanking Cord
    { 3966, 4393, 185, 215, 32, 2, "drop" }, -- Craftsman's Monocle
    { 1266915, 260802, 190, 220, 1, 1, "drop" }, -- EZ-Thro Bronze Mortar
    { 3969, 4396, 200, 230, 30, 1, "vendor" }, -- Mechanical Dragonling
    { 3971, 4397, 200, 230, 0, 1, "vendor" }, -- Gnomish Cloaking Device
    { 1308183, 280310, 200, 207, 40, 2, "vendor" }, -- Floppy Goggles
    { 1308184, 280311, 200, 207, 40, 2, "vendor" }, -- Bent Goggles
    { 1308185, 280312, 200, 207, 40, 2, "vendor" }, -- Stuckbutton Goggles
    { 1308186, 280313, 200, 207, 40, 2, "vendor" }, -- Dented Goggles
    { 12594, 10500, 205, 235, 0, 2, "trainer" }, -- Fire Goggles
    { 12595, 10508, 205, 235, 36, 2, "trainer" }, -- Mithril Blunderbuss
    { 12716, 10577, 205, 235, 0, 1, "trainer" }, -- Goblin Mortar
    { 12717, 10542, 205, 235, 0, 2, "trainer" }, -- Goblin Mining Helmet
    { 12718, 10543, 205, 235, 0, 2, "trainer" }, -- Goblin Construction Helmet
    { 12899, 10716, 205, 235, 0, 1, "trainer" }, -- Gnomish Shrink Ray
    { 13240, 10577, 205, 205, 0, 1, nil }, -- The Mortar: Reloaded
    { 12897, 10545, 210, 240, 0, 2, "trainer" }, -- Gnomish Goggles
    { 12902, 10720, 210, 240, 0, 1, "trainer" }, -- Gnomish Net-o-Matic Projector
    { 12903, 10721, 215, 245, 0, 2, "trainer" }, -- Gnomish Harm Prevention Belt
    { 12607, 10501, 220, 250, 0, 2, "drop" }, -- Catseye Ultra Goggles
    { 12614, 10510, 220, 250, 39, 2, "drop" }, -- Mithril Heavy-bore Rifle
    { 8895, 7189, 225, 255, 0, 2, "trainer" }, -- Goblin Rocket Boots
    { 12615, 10502, 225, 255, 0, 2, "drop" }, -- Spellpower Goggles Xtreme
    { 12616, 10518, 225, 255, 0, 2, "drop" }, -- Parachute Cloak
    { 12905, 10724, 225, 255, 0, 2, "trainer" }, -- Gnomish Rocket Boots
    { 1266919, 260806, 225, 255, 1, 1, "vendor" }, -- Emergency Field Cloak
    { 12617, 10506, 230, 260, 0, 2, "vendor" }, -- Deepdive Helmet
    { 12618, 10503, 230, 260, 0, 2, "trainer" }, -- Rose Colored Goggles
    { 12755, 10587, 230, 250, 0, 1, "trainer" }, -- Goblin Bomb Dispenser
    { 12906, 10725, 230, 260, 0, 1, "trainer" }, -- Gnomish Battle Chicken
    { 12907, 10726, 235, 265, 0, 2, "trainer" }, -- Gnomish Mind Control Cap
    { 12759, 10645, 240, 270, 0, 1, "trainer" }, -- Gnomish Death Ray
    { 12908, 10727, 240, 270, 0, 1, "trainer" }, -- Goblin Dragon Gun
    { 12622, 10504, 245, 275, 0, 3, "trainer" }, -- Green Lens
    { 12758, 10588, 245, 275, 0, 2, "trainer" }, -- Goblin Rocket Helmet
    { 12624, 10576, 250, 280, 40, 1, "vendor" }, -- Mithril Mechanical Dragonling
    { 1266923, 260810, 250, 280, 1, 1, "vendor" }, -- SAF-T Disposable Parachute
    { 19792, 15995, 260, 290, 47, 2, "drop" }, -- Thorium Rifle
    { 23077, 18634, 260, 290, 47, 3, "vendor" }, -- Gyrofreeze Ice Reflector
    { 23078, 18587, 265, 295, 0, 1, "drop" }, -- Goblin Jumper Cables XL
    { 19794, 15999, 270, 300, 0, 2, "drop" }, -- Spellpower Goggles Xtreme Plus
    { 19796, 16004, 275, 305, 50, 3, "drop" }, -- Dark Iron Rifle
    { 23079, 18637, 275, 290, 0, 2, "drop" }, -- Major Recombobulator
    { 19819, 16009, 290, 320, 0, 2, "drop" }, -- Voice Amplification Modulator
    { 19825, 16008, 290, 320, 0, 2, "drop" }, -- Master Engineer's Goggles
    { 23081, 18638, 290, 320, 53, 3, "drop" }, -- Hyper-Radiant Flame Reflector
    { 19830, 16022, 300, 330, 50, 3, "drop" }, -- Arcanite Dragonling
    { 19833, 16007, 300, 330, 56, 3, "drop" }, -- Flawless Arcanite Rifle
    { 22795, 18282, 300, 330, 60, 4, nil }, -- Core Marksman Rifle
    { 22797, 18168, 300, 330, 60, 4, nil }, -- Force Reactive Disk
    { 23082, 18639, 300, 330, 55, 3, "drop" }, -- Ultra-Flash Shadow Reflector
    { 24356, 19999, 300, 330, 60, 3, "vendor" }, -- Bloodvine Goggles
    { 24357, 19998, 300, 330, 60, 3, "vendor" }, -- Bloodvine Lens
    { 1266932, 260819, 300, 330, 55, 2, "drop" }, -- EZ-Thro Field Transporter: Gadgetzan
    { 1266933, 260820, 300, 330, 55, 2, "drop" }, -- SAF-T Emergency Ripper: Everlook
    { 1266934, 260821, 300, 330, 60, 2, "drop" }, -- EZ and SAF Field Transporter: Mt. Hyjal
    { 1266937, 260824, 300, 330, 60, 3, "vendor" }, -- Gnomish Poultryizer
    { 1266941, 260828, 300, 330, 55, 2, nil }, -- SAF-T Nitro Boosts
    { 1266942, 260829, 300, 330, 55, 2, nil }, -- EZ-Thro Magnetic Displacer
    { 1306547, 279273, 300, 317, 60, 4, nil }, -- Hyper Deluxe Sniper Rifle Mk XVII
}
