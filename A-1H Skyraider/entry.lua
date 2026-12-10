-- =====================================================================
--  Douglas A-1H Skyraider  -  AI aircraft mod for DCS World
--  3D model: "Douglas A-1 Skyraider" by Rhine_Lab_Muelsyse (Sketchfab), CC BY 4.0
--  https://sketchfab.com/3d-models/douglas-a-1-skyraider-226b22725393425c91508a1beebcb1dc
--  Conversion, textures and Lua: R (with Claude). Version 0.3 (AI only).
-- =====================================================================
local self_ID = "A-1H"

declare_plugin(self_ID,
{
    installed     = true,
    dirName       = current_mod_path,
    displayName   = _("A-1H Skyraider"),
    shortName     = "A-1H",
    fileMenuName  = _("A-1H Skyraider"),
    version       = "0.3",
    state         = "installed",
    developerName = "R",
    info          = _("Douglas A-1H Skyraider, AI only. 3D model by Rhine_Lab_Muelsyse (CC BY 4.0)."),
    Skins = { { name = _("A-1H Skyraider"), dir = "Theme" } },
})

mount_vfs_model_path    (current_mod_path .. "/Shapes")
mount_vfs_liveries_path (current_mod_path .. "/Liveries")
mount_vfs_texture_path  (current_mod_path .. "/Textures")

dofile(current_mod_path .. "/Entry/A-1H_Weapons.lua")
dofile(current_mod_path .. "/Entry/A-1H_SFM.lua")
dofile(current_mod_path .. "/Entry/A-1H.lua")

plugin_done()
