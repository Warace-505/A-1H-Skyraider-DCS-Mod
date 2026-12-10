-- Douglas A-1H Skyraider - AI aircraft definition (add_aircraft).
-- DCS axes: x forward, y up, z right. Positions measured from the model.
-- Model animation args: 0 tail wheel, 3/5 main gear (show/hide in v0.1), 21 dive brakes, 9/10 flaps R/L, 11/12 ailerons R/L,
-- 15 elevator, 17 rudder, 25 hook, 38 canopy, 407 propeller (2-phase spin + blur disc)
-- Weapon lists per station type (stock ED CLSIDs only, free in the base game)
-- Checked against NATOPS NAVWEPS 01-40ALF-1 Table 11-1 and USN/USAF/VNAF use 1956-1975.
-- Outer racks: rockets and bombs up to 250 lb on all 6 per wing; 500-lb class on 4 per wing
-- (never on the 2nd-from-inboard rack = mod stations 5 and 11); max 2,500 lb per wing.
-- Inboard (Aero 14 / Mk 51): up to 3,000 lb.  Centerline (Aero 3A): up to 3,600 lb.
local MK81, MK82, MK82SE, MK83, MK84, M117 = "{90321C8E-7ED1-47D4-A160-E074D5ABD902}", "{BCE4E030-38E9-423E-98ED-24BE3DA87C32}", "{Mk82SNAKEYE}", "{7A44FF09-527C-4B7E-B42B-3F111CFE50FB}", "{AB8B8299-F1CC-4359-89B5-2172E0CF4A5A}", "{00F5DAC4-0466-4122-998F-B1A298E34113}"
local SUU25 = "{CAE48299-A294-4bad-8EE6-89EFC5DCDF00}"
local LIGHT_OUTER = {
    "{LAU3_FFAR_WP156}", "{LAU3_FFAR_MK1HE}", "{LAU3_FFAR_MK5HEAT}",      -- LAU-3, 19 x 2.75in FFAR
    "{LAU68_FFAR_WP156}", "{LAU68_FFAR_MK1HE}", "{LAU68_FFAR_MK5HEAT}",   -- LAU-68, 7 x 2.75in FFAR
    MK81, "{AN_M57}",                                                     -- 250-lb bombs
    "{A1H_HVAR_x1}",                                                      -- 5in HVAR
    SUU25,                                                                -- flare dispenser
}
local HEAVY_OUTER = { MK82, MK82SE, "{AN-M64}", "{A1H_SUU11A}" }                           -- 500-lb class
local function list(...)
    local t = {}
    for _i, src in ipairs({...}) do for _j, c in ipairs(src) do t[#t+1] = { CLSID = c } end end
    return t
end
function A1H_outer(heavy_ok)
    if heavy_ok == false then return list(LIGHT_OUTER) end
    return list(LIGHT_OUTER, HEAVY_OUTER)
end
function A1H_inner(tank300)
    return list({ tank300,
        MK82, MK82SE, MK83, M117, "{AN-M64}", "{AN_M65}",
        "{HB_F4E_CBU-1/A}", "{HB_F4E_CBU-2/A}", "{HB_F4E_CBU-2B/A}",         -- SUU-7 cluster dispensers
        "{GD_F100_CBU-7/A}", "{GD_F100_CBU-38/A}", "{CBU-52B}",
        "{F3EFE0AB-E91A-42D8-9CA2-B63C91ED570A}",                              -- LAU-10 Zuni
        "{LAU3_FFAR_MK1HE}", "{LAU3_FFAR_WP156}",
        SUU25,
        "{AGM_12B}",                                                           -- Bullpup (cleared, rarely used)
        "{A1H_SUU11A}", "{A1H_BLU27}",                                         -- minigun pod, napalm
        "{US_150GAL_FUEL_TANK}", "{A1H_400GAL_TANK}",
    })
end
function A1H_center()
    return list({
        MK82, MK83, MK84, M117, "{AN_M65}",
        "{HB_F4E_CBU-2/A}", "{GD_F100_CBU-7/A}", "{CBU-52B}",
        "{A1H_BLU27}",
        "{US_150GAL_FUEL_TANK}", "{A1H_300GAL_TANK_C}", "{A1H_400GAL_TANK}",
    })
end

A1H =
{
    Name         = "A-1H",
    DisplayName  = _("A-1H Skyraider"),
    Rate         = 30,
    Picture      = "A-1H.png",
    date_of_introduction = 1956.00,
    country_of_origin    = "USA",
    Shape        = "A-1H",
    WorldID      = WSTYPE_PLACEHOLDER,
    defFuelRatio = 0.8,

    shape_table_data =
    {
        {
            file        = "A-1H",
            life        = 18,
            vis         = 3,
            desrt       = "Fighter-2-crush",
            fire        = { 300, 2 },
            username    = "A-1H",
            index       = WSTYPE_PLACEHOLDER,
            classname   = "lLandPlane",
            positioning = "BYNORMAL",
        },
    },

    net_animation = { 0, 3, 5, 8, 9, 10, 11, 12, 15, 17, 25, 38, 407 },

    mapclasskey = "P0091000024",
    attribute   = { wsType_Air, wsType_Airplane, wsType_Fighter, WSTYPE_PLACEHOLDER, "Battleplanes" },

    -- masses (kg)
    M_empty    = 5430,
    M_nominal  = 8200,
    M_max      = 11340,
    M_fuel_max = 1035,

    -- size (m)
    length     = 11.84,
    height     = 4.78,
    wing_area  = 37.2,
    wing_span  = 15.25,
    wing_type  = 2,   -- FOLDED_WING (0 fixed, 1 variable geometry, 2 foldable): outer panels fold up on arg 8
    wing_tip_pos = { -0.5, -0.3, 7.6 },

    H_max = 8700,
    average_fuel_consumption = 0.12,
    has_afteburner = false,
    has_speedbrake = true,
    thrust_sum_max = 3200,
    thrust_sum_ab  = 3200,
    engines_count  = 1,
    propellorShapeType = "1ARG_2PHASE",

    RCS = 4,
    IR_emission_coeff    = 0.3,
    IR_emission_coeff_ab = 0,
    Ny_min   = -3.0,
    Ny_max   = 7.0,
    Ny_max_e = 4.0,    -- what the AI plans its pull-ups/turns with; 6 g was too optimistic when loaded

    -- AI flight parameters (m/s)
    CAS_min         = 40,
    V_opt           = 90,
    V_take_off      = 50,
    V_land          = 45,
    V_max_sea_level = 135,
    V_max_h         = 143,
    Vy_max          = 10,      -- ~2,000 fpm: AI plans terrain climbs with this; heavy loads can't do the clean 2,900 fpm (NATOPS fig 11-19)
    Mach_max        = 0.5,
    AOA_take_off    = 0.17,
    bank_angle_max  = 60,
    flaps_maneuver  = 0.5,
    range           = 2100,
    takeoff_and_landing_type = "CTOL",

    -- landing gear (tail-dragger: "nose" gear = tail wheel)
    undercarriage_transmission = "Hydraulic",
    undercarriage_movement     = 1,
    tand_gear_max = 0.577,
    nose_gear_pos = { -5.385, -1.55, 0.0 },
    nose_gear_amortizer_direct_stroke        = 0.0,
    nose_gear_amortizer_reversal_stroke      = -0.10,
    nose_gear_amortizer_normal_weight_stroke = 0.0,
    nose_gear_wheel_diameter                 = 0.35,
    main_gear_pos = { 0.66, -2.46, 2.105 },
    main_gear_amortizer_direct_stroke        = 0.0,
    main_gear_amortizer_reversal_stroke      = -0.15,
    main_gear_amortizer_normal_weight_stroke = 0.0,
    main_gear_wheel_diameter                 = 0.76,

    mechanimations =
    {
        FoldableWings =  -- arg 8: lock pins pull (0-0.1), then the outer panels fold up ~100 deg
        {
            { Transition = { "Retract", "Extend" }, Sequence = { { C = { { "Arg", 8, "to", 0.0, "in", 12.0 } } } }, Flags = { "Reversible" } },
            { Transition = { "Extend", "Retract" }, Sequence = { { C = { { "Arg", 8, "to", 1.0, "in", 12.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
        },
        Door0 =          -- sliding canopy (arg 38); opens before the pilot bails out
        {
            { Transition = { "Close", "Open" },  Sequence = { { C = { { "Arg", 38, "to", 0.9, "in", 3.0 } } } }, Flags = { "Reversible" } },
            { Transition = { "Open", "Close" },  Sequence = { { C = { { "Arg", 38, "to", 0.0, "in", 3.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
            { Transition = { "Any", "Bailout" }, Sequence = { { C = { { "Arg", 38, "to", 0.9, "in", 0.6 } } } } },
        },
        CentralStrut =   -- tail wheel (arg 0) retracts aft into the belly pocket
        {
            { Transition = { "Retract", "Extend" }, Sequence = { { C = { { "Arg", 0, "to", 1.0, "in", 5.0 } } } }, Flags = { "Reversible" } },
            { Transition = { "Extend", "Retract" }, Sequence = { { C = { { "Arg", 0, "to", 0.0, "in", 5.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
            { Transition = { "Any", "Collapse" },   Sequence = { { C = { { "Arg", 0, "to", 0.5, "in", 2.0 } } } } },
        },
        RightStrut =
        {
            { Transition = { "Retract", "Extend" }, Sequence = { { C = { { "Arg", 3, "to", 1.0, "in", 6.0 } } } }, Flags = { "Reversible" } },
            { Transition = { "Extend", "Retract" }, Sequence = { { C = { { "Arg", 3, "to", 0.0, "in", 6.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
            { Transition = { "Any", "Collapse" },   Sequence = { { C = { { "Arg", 3, "to", 0.5, "in", 2.0 } } } } },
        },
        LeftStrut =
        {
            { Transition = { "Retract", "Extend" }, Sequence = { { C = { { "Arg", 5, "to", 1.0, "in", 6.0 } } } }, Flags = { "Reversible" } },
            { Transition = { "Extend", "Retract" }, Sequence = { { C = { { "Arg", 5, "to", 0.0, "in", 6.0 } } } }, Flags = { "Reversible", "StepsBackwards" } },
            { Transition = { "Any", "Collapse" },   Sequence = { { C = { { "Arg", 5, "to", 0.5, "in", 2.0 } } } } },
        },
    },

    engines_nozzles =
    {
        [1] = { pos = { 2.30, 0.20, 0.0 }, elevation = 0, diameter = 0.3, exhaust_length_ab = 0, exhaust_length_ab_K = 0, smokiness_level = 0.1 },
    },

    crew_size = 1,
    crew_members =
    {
        -- no ejection seat: on bailout the canopy slides open (mechanimations Door0), then the pilot goes over the side.
        -- pilot_body_arg 50 hides the seated pilot in the model once he has left the aircraft.
        -- pos = top of the pilot's head in the seat (behind the windscreen frame), so he leaves upward and clear;
        -- added speed pushes him up, back and out to the left side so he doesn't hang on the windscreen.
        [1] = { ejection_seat_name = 0, drop_canopy_name = 0, pos = { -0.05, 1.30, 0.0 },
                canopy_arg = 38, pilot_body_arg = 50, ejection_added_speed = { -2.0, 4.0, -3.0 } },
    },

    fires_pos =
    {
        [1]  = { -0.80,  0.00,  0.00 },   -- fuselage main tank (behind/below the cockpit)
        [2]  = { -0.60, -0.55,  1.20 },   -- right wing root
        [3]  = { -0.60, -0.55, -1.20 },   -- left wing root
        [4]  = { -0.70, -0.50,  2.60 },   -- right wing, middle
        [5]  = { -0.70, -0.50, -2.60 },   -- left wing, middle
        [6]  = { -0.90, -0.45,  5.00 },   -- right wing, outer
        [7]  = { -0.90, -0.45, -5.00 },   -- left wing, outer
        [8]  = {  2.40,  0.00,  0.15 },   -- engine
        [9]  = {  2.40,  0.00, -0.15 },   -- engine
        [10] = {  0.30,  0.10,  0.10 },
        [11] = {  0.30,  0.10, -0.10 },
    },

    -- A-1H damage zones (written for this mod). Each zone has a matching invisible collision shell
    -- in A-1H.edm with the same name, and a damage argument that shows holes (>= 0.1 light, >= 0.5 heavy)
    -- and, for the breakable parts, hides the part at 1.0 (destroyed / torn off).
    -- The Skyraider was famously tough: armour plate around the cockpit, a big air-cooled radial,
    -- a self-sealing fuselage tank. Values are tuned higher than a typical WWII fighter.
    Damage = verbose_to_dmg_properties({
        -- engine and nose
        ["ENGINE_1"]           = { args = {146}, critical_damage = 16, construction = {durability = 7.0, skin = "Steel"} },   -- R-3350 air-cooled radial: no coolant to lose, runs with cylinders shot away
        -- cockpit, pilot, cabin
        ["COCKPIT"]            = { args = {65},  critical_damage = 5,  construction = {durability = 2.5, skin = "Glass"},   -- armoured windscreen
                                   innards = { {id = "XCrew0"}, {id = "XCrew0H"} } },
        ["CREW_1"]             = { args = {-1},  critical_damage = 5,  construction = {durability = 4.0, skin = "Steel"} },   -- armour seat back + headrest
        ["CABIN_LEFT_SIDE"]    = { args = {154}, critical_damage = 8,  construction = {durability = 5.0, skin = "Steel"} },   -- cockpit side armour
        ["CABIN_RIGHT_SIDE"]   = { args = {153}, critical_damage = 8,  construction = {durability = 5.0, skin = "Steel"} },
        ["CABIN_BOTTOM"]       = { args = {152}, critical_damage = 10, construction = {durability = 6.0, skin = "Steel"} },   -- floor armour
        -- fuselage
        ["FUSELAGE_LEFT_SIDE"] = { args = {164}, critical_damage = 8,  construction = {durability = 3.5, skin = "Aluminum"} },
        ["FUSELAGE_RIGHT_SIDE"]= { args = {163}, critical_damage = 8,  construction = {durability = 3.5, skin = "Aluminum"} },
        ["FUSELAGE_BOTTOM"]    = { args = {162}, critical_damage = 8,  construction = {durability = 3.5, skin = "Aluminum"} },
        ["FUSELAGE_TOP"]       = { args = {161}, critical_damage = 7,  construction = {durability = 3.0, skin = "Aluminum"} },
        ["TAIL"]               = { args = {155}, critical_damage = 7,  construction = {durability = 3.0, skin = "Aluminum"},
                                   children = {"FIN_L_BOTTOM", "STABILIZER_L_IN", "STABILIZER_R_IN"} },
        -- fin and rudder (the top of the fin breaks off with the rudder)
        ["FIN_L_BOTTOM"]       = { args = {243}, critical_damage = 5,  construction = {durability = 2.5, skin = "Aluminum"}, children = {"FIN_L_TOP"} },
        ["FIN_L_TOP"]          = { args = {241}, critical_damage = 3,  construction = {durability = 1.6, skin = "Aluminum"}, children = {"RUDDER"}, droppable = true },
        ["RUDDER"]             = { args = {247}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        -- horizontal tail (the whole stabiliser + elevator breaks off at the root)
        ["STABILIZER_L_IN"]    = { args = {236}, critical_damage = 4,  construction = {durability = 2.0, skin = "Aluminum"}, children = {"STABILIZER_L_OUT", "ELEVATOR_L_IN"}, droppable = true },
        ["STABILIZER_L_OUT"]   = { args = {235}, critical_damage = 3,  construction = {durability = 1.5, skin = "Aluminum"} },
        ["ELEVATOR_L_IN"]      = { args = {240}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        ["STABILIZER_R_IN"]    = { args = {234}, critical_damage = 4,  construction = {durability = 2.0, skin = "Aluminum"}, children = {"STABILIZER_R_OUT", "ELEVATOR_R_IN"}, droppable = true },
        ["STABILIZER_R_OUT"]   = { args = {233}, critical_damage = 3,  construction = {durability = 1.5, skin = "Aluminum"} },
        ["ELEVATOR_R_IN"]      = { args = {238}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        -- left wing (inner and centre stay on; outer panel beyond the fold breaks off)
        ["WING_L_IN"]          = { args = {225}, critical_damage = 12, construction = {durability = 5.0, skin = "Aluminum"}, children = {"WING_L_CENTER", "FLAP_L_IN"} },
        ["WING_L_CENTER"]      = { args = {224}, critical_damage = 9,  construction = {durability = 4.0, skin = "Aluminum"}, children = {"WING_L_OUT"} },
        ["WING_L_OUT"]         = { args = {223}, critical_damage = 5,  construction = {durability = 2.5, skin = "Aluminum"}, children = {"AILERON_L"}, droppable = true },
        ["AILERON_L"]          = { args = {226}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        ["FLAP_L_IN"]          = { args = {227}, critical_damage = 2,  construction = {durability = 1.2, skin = "Aluminum"}, droppable = true },
        -- right wing
        ["WING_R_IN"]          = { args = {215}, critical_damage = 12, construction = {durability = 5.0, skin = "Aluminum"}, children = {"WING_R_CENTER", "FLAP_R_IN"} },
        ["WING_R_CENTER"]      = { args = {214}, critical_damage = 9,  construction = {durability = 4.0, skin = "Aluminum"}, children = {"WING_R_OUT"} },
        ["WING_R_OUT"]         = { args = {213}, critical_damage = 5,  construction = {durability = 2.5, skin = "Aluminum"}, children = {"AILERON_R"}, droppable = true },
        ["AILERON_R"]          = { args = {216}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        ["FLAP_R_IN"]          = { args = {217}, critical_damage = 2,  construction = {durability = 1.2, skin = "Aluminum"}, droppable = true },
        -- landing gear (no shells: only hard landings damage these)
        ["AIR_BRAKE_L"]        = { args = {182}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        ["AIR_BRAKE_R"]        = { args = {183}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        ["AIR_BRAKE"]          = { args = {184}, critical_damage = 2,  construction = {durability = 1.0, skin = "Aluminum"}, droppable = true },
        ["GEAR_L"]             = { args = {185},  critical_damage = 3,  construction = {durability = 2.0, skin = "Steel"} },
        ["GEAR_R"]             = { args = {186},  critical_damage = 3,  construction = {durability = 2.0, skin = "Steel"} },
    }),

    -- falling pieces when a wing breaks off (DCS order: 1 = right wing, 2 = left wing)
    DamageParts =
    {
        [1] = "A1H-oblomok-wing-r",
        [2] = "A1H-oblomok-wing-l",
    },

    detection_range_max  = 0,
    radar_can_see_ground = false,
    CanopyGeometry = { azimuth = { -150.0, 150.0 }, elevation = { -50.0, 90.0 } },
    Sensors = {},
    HumanRadio = { frequency = 251.0, editable = true, minFrequency = 225.0, maxFrequency = 399.975, modulation = MODULATION_AM },

    -- Weapons: 7 stations (A-1H had 15; grouped for AI use). Stock ED weapons only, so the mod works for everyone.
    -- DCS axes: x forward, y up, z right. Left wing = negative z.
    Pylons =
    {
        pylon(1, 0, -0.215, -0.69, -5.800, { use_full_connector_position = true, connector = "Pylon1" }, A1H_outer()),
        pylon(2, 0, -0.185, -0.72, -5.390, { use_full_connector_position = true, connector = "Pylon2" }, A1H_outer()),
        pylon(3, 0, -0.160, -0.76, -4.985, { use_full_connector_position = true, connector = "Pylon3" }, A1H_outer()),
        pylon(4, 0, -0.135, -0.79, -4.575, { use_full_connector_position = true, connector = "Pylon4" }, A1H_outer()),
        pylon(5, 0, -0.110, -0.84, -4.170, { use_full_connector_position = true, connector = "Pylon5" }, A1H_outer(false)),
        pylon(6, 0, -0.085, -0.86, -3.765, { use_full_connector_position = true, connector = "Pylon6" }, A1H_outer()),
        pylon(7, 0, 0.015, -0.99, -2.830, { use_full_connector_position = false }, A1H_inner("{A1H_300GAL_TANK_L}")),
        pylon(8, 0, 0.585, -1.07, 0.000, { use_full_connector_position = false }, A1H_center()),
        pylon(9, 0, 0.015, -0.99, 2.830, { use_full_connector_position = false }, A1H_inner("{A1H_300GAL_TANK_R}")),
        pylon(10, 0, -0.085, -0.86, 3.765, { use_full_connector_position = true, connector = "Pylon10" }, A1H_outer()),
        pylon(11, 0, -0.110, -0.84, 4.170, { use_full_connector_position = true, connector = "Pylon11" }, A1H_outer(false)),
        pylon(12, 0, -0.135, -0.79, 4.575, { use_full_connector_position = true, connector = "Pylon12" }, A1H_outer()),
        pylon(13, 0, -0.160, -0.76, 4.985, { use_full_connector_position = true, connector = "Pylon13" }, A1H_outer()),
        pylon(14, 0, -0.185, -0.72, 5.390, { use_full_connector_position = true, connector = "Pylon14" }, A1H_outer()),
        pylon(15, 0, -0.215, -0.69, 5.800, { use_full_connector_position = true, connector = "Pylon15" }, A1H_outer()),
    },

    -- Late-war flare/chaff dispensers on the aft belly, ahead of the tail wheel (2 x 45 tubes)
    passivCounterm = {
        CMDS_Edit = true,
        SingleChargeTotal = 90,
        chaff = { default = 45, increment = 5, chargeSz = 1 },
        flare = { default = 45, increment = 5, chargeSz = 1 },
    },
    chaff_flare_dispenser = {
        { dir = { 0, -1, 0 }, pos = { -4.45, -0.92,  0.20 } },
        { dir = { 0, -1, 0 }, pos = { -4.45, -0.92, -0.20 } },
    },

    -- Four 20 mm cannons in the wings (M3 in real life; DCS M39 20 mm used as stand-in,
    -- slowed to the M3 rate of ~800 rounds/min each, slightly uneven like real guns)
    Guns =
    {
        gun_mount("M_39", { count = 200 }, { rates = {800 - 10}, muzzle_pos = { 0.95, -0.45, -3.20 }, supply_position = { 0.0, -0.3, -3.2 } }),
        gun_mount("M_39", { count = 200 }, { rates = {800 + 6}, muzzle_pos = { 0.95, -0.45, -3.55 }, supply_position = { 0.0, -0.3, -3.6 } }),
        gun_mount("M_39", { count = 200 }, { rates = {800 - 4}, muzzle_pos = { 0.95, -0.45,  3.20 }, supply_position = { 0.0, -0.3,  3.2 } }),
        gun_mount("M_39", { count = 200 }, { rates = {800 + 9}, muzzle_pos = { 0.95, -0.45,  3.55 }, supply_position = { 0.0, -0.3,  3.6 } }),
    },
    ammo_type_default = 1,

    Tasks =
    {
        aircraft_task(CAS),
        aircraft_task(GroundAttack),
        aircraft_task(AFAC),
        aircraft_task(RunwayAttack),
    },
    DefaultTask = aircraft_task(CAS),

    SFM_Data = A1H_SFM,
}

add_aircraft(A1H)
