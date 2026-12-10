-- =====================================================================
--  A-1H Skyraider mod - extra period stores not available as stock single stores
--  Shapes: F-100D tanks and the HVAR rocket are stock base-game shapes (referenced by name,
--  not copied). A1H_SUU11 and A1H_BLU27 are built for this mod (Source\v16_stores.py).
-- =====================================================================
local LB = 0.4536
local GAL = 6.0 * LB        -- NATOPS uses 6 lb per gallon of avgas

-- ---------- External tanks (Aero 1A/1B/1C 300 gal, ATP-01 400 gal) ----------
local function a1h_tank(clsid, name, gal, empty_lb, shape)
    for _i, empty in ipairs({ false, true }) do
        local c = empty and (clsid .. "_EMPTY") or clsid
        local fuel = empty and 0 or gal * GAL
        declare_loadout({
            category     = CAT_FUEL_TANKS,
            CLSID        = "{" .. c .. "}",
            attribute    = { wsType_Air, wsType_Free_Fall, wsType_FuelTank, WSTYPE_PLACEHOLDER },
            Picture      = "PTB.png",
            displayName  = _(name .. (empty and " (Empty)" or "")),
            Weight_Empty = empty_lb * LB,
            Weight       = empty_lb * LB + fuel,
            Capacity     = gal * GAL,
            Cx_pil       = 0.0013,
            shape_table_data = { { name = c, file = shape, life = 1, username = c, index = WSTYPE_PLACEHOLDER } },
            Elements     = { { ShapeName = shape } },
        })
    end
end
a1h_tank("A1H_300GAL_TANK_L", "Fuel Tank 300 gal (Aero 1A)", 300, 230, "GD_F100_TANK_275_L")
a1h_tank("A1H_300GAL_TANK_R", "Fuel Tank 300 gal (Aero 1A)", 300, 230, "GD_F100_TANK_275_R")
a1h_tank("A1H_300GAL_TANK_C", "Fuel Tank 300 gal (Aero 1A)", 300, 230, "GD_F100_TANK_200")
a1h_tank("A1H_400GAL_TANK",   "Fuel Tank 400 gal (ATP-01)",  400, 300, "GD_F100_TANK_450")

-- ---------- Single 5-in HVAR on a zero-length launcher ----------
declare_loadout({
    category        = CAT_ROCKETS,
    CLSID           = "{A1H_HVAR_x1}",
    displayName     = _("1 x HVAR, 5in UnGd Rkt"),
    wsTypeOfWeapon  = { 4, 7, 33, 159 },
    attribute       = { 4, 7, 33, 159 },
    Count           = 1,
    Picture         = "us_HVAR.png",
    PictureBlendColor = "0xffffffff",
    Weight_Empty    = 4,
    Weight          = 4 + 64,
    Cx_pil          = 0.0008,
    Elements        = { { ShapeName = "HVAR_rocket", Position = { 0, -0.12, 0 } } },
})

-- ---------- SUU-11/A 7.62 mm minigun pod (GE data: GAU-2B/A M134, 1,500 rds, 6,000 spm high rate,
--            325 lb loaded / 245 lb empty, 6.5 mil dispersion, gun on the pod centreline) ----------
declare_loadout({
    category        = CAT_PODS,
    CLSID           = "{A1H_SUU11A}",
    Picture         = "M134.png",
    PictureBlendColor = "0xffffffff",
    displayName     = _("SUU-11/A - 7.62mm Minigun Pod"),
    Weight          = 325 * LB,
    Weight_Empty    = 245 * LB,
    Cx_pil          = 0.0012,
    attribute       = { wsType_Weapon, wsType_GContainer, wsType_Cannon_Cont, WSTYPE_PLACEHOLDER },
    wsTypeOfWeapon  = { wsType_Weapon, wsType_Shell, wsType_Shell_A, WSTYPE_PLACEHOLDER },
    gun_mounts      = {
        gun_mount("M_134", { count = 1500 }, {
            muzzle_pos = { 1.34, -0.17, 0.0 },
            rates      = { 6000 },
            barrel_circular_error = 0.0033,   -- 6.5 mil 80% circle
            effects    = { { name = "SmokeEffect" } },
        }),
    },
    kind_of_shipping = 2,
    Elements        = { { Position = { 0, 0, 0 }, ShapeName = "A1H_SUU11" } },
    shape_table_data = { { file = "A1H_SUU11", username = "A1H_SUU11", index = WSTYPE_PLACEHOLDER } },
})

-- ---------- BLU-27/B fire bomb (napalm), ~870 lb, unfinned ----------
-- DCS has no burning-fuel effect; this uses a wide, shallow 1,000-lb-class blast as the stand-in.
A1H_BLU27 = {
    category        = CAT_BOMBS,
    name            = "A1H_BLU27",
    user_name       = "BLU-27/B",
    displayName     = _("BLU-27/B - Fire Bomb (Napalm)"),
    display_name_short = "BLU-27",
    wsTypeOfWeapon  = { wsType_Weapon, wsType_Bomb, wsType_Bomb_A, WSTYPE_PLACEHOLDER },
    scheme          = "bomb_common_v2",
    model           = "A1H_BLU27",
    type            = 1,
    mass            = 395,
    hMin            = 30,
    hMax            = 3000,
    VyHold          = -50,
    Ag              = -5,
    Reflection      = 0.04,
    fm = {
        mass        = 395,
        caliber     = 0.48,
        cx_coeff    = { 1, 0.45, 0.8, 0.25, 1.4 },
        L           = 3.33,
        I           = 1 / 12 * 395 * 3.33 ^ 2,
        Ma          = 0.06,
        Mw          = 1.2,
        wind_sigma  = 60,
        wind_time   = 1000,
    },
    SAD = { default_delays = { 0 }, is_vane_anim_required = false },
    warhead = predefined_warhead("Mk_83"),
    shape_table_data = { { file = "A1H_BLU27", username = "A1H_BLU27", index = WSTYPE_PLACEHOLDER } },
    targeting_data = { char_time = 20.9 },
}
declare_weapon(A1H_BLU27)

declare_loadout({
    category        = CAT_BOMBS,
    CLSID           = "{A1H_BLU27}",
    attribute       = A1H_BLU27.wsTypeOfWeapon,
    Count           = 1,
    Cx_pil          = 0.0011,
    Picture         = "mk83.png",
    displayName     = A1H_BLU27.displayName,
    Weight          = A1H_BLU27.mass,
    Elements        = { { ShapeName = A1H_BLU27.model } },
})
