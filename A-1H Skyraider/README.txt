A-1H Skyraider - AI-only aircraft mod for DCS World (v0.3 test build)
==========================================================================

3D MODEL CREDIT: "Douglas A-1 Skyraider" by Rhine_Lab_Muelsyse (Sketchfab), CC BY 4.0.

Free mod. Not affiliated with, endorsed by or sponsored by Eagle Dynamics, Crosstail Studios,
the US Navy / USAF, or the original 3D model's author.

INSTALL
  Copy the "A-1H Skyraider" folder to:
    C:\Users\<you>\Saved Games\DCS\Mods\aircraft\
  Restart DCS. The aircraft appears in the Mission Editor as "A-1H Skyraider" (USA). AI only.

--------------------------------------------------------------------------
CREDITS AND LICENSES
--------------------------------------------------------------------------
3D model
  "Douglas A-1 Skyraider" by Rhine_Lab_Muelsyse
  https://sketchfab.com/3d-models/douglas-a-1-skyraider-226b22725393425c91508a1beebcb1dc
  Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0)
  https://creativecommons.org/licenses/by/4.0/

  This mod is an ADAPTATION of that model. Changes made:
  - Leveled, split into animated parts and converted to the DCS EDM format
  - Animated landing gear, gear doors and well covers, tail wheel retract and swivel,
    spinning wheels and propeller, flaps, ailerons, elevator, rudder, dive brakes,
    tail hook and canopy
  - Reworked wheels/axles, reshaped aft belly, propeller disc, clear canopy
  - New USAF Southeast Asia camouflage paint (TC 738) and textures
  - Added nose art panel ("American as Apple Pie")
  - Six more liveries (USAF, VNAF, US Navy) with weathering
  - Damage model geometry: outer wings, ailerons, flaps, stabilisers, elevators, fin top and
    rudder split out so they can break off; burned stubs; bullet/flak hole decals;
    collision shells; falling wing pieces (Shapes\A1H-oblomok-wing-l/r.edm)
  - Hole decals on the moving parts (flaps, ailerons, rudder, dive brakes, gear doors)
  - Cracked-glass damage on the canopy and windscreen
  - Bailout: canopy opens and the pilot leaves the aircraft
  - Dive brake hydraulic actuators (cylinders and rods)
  - Wing fold with hinges, lock pins and fold actuators (carrier parking)

New work made for this mod (not part of the original model)
  - Lua aircraft definition, flight model settings and loadouts (Entry\, UnitPayloads\)
  - SUU-11/A minigun pod and BLU-27/B fire bomb 3D shapes (Shapes\A1H_SUU11.edm,
    Shapes\A1H_BLU27.edm) and their texture
  - Nose art, livery and other textures, including the damage/hole texture (a1h_damage)
  - The damage zones in Entry\A-1H.lua (written for this mod)
  Made by R with AI assistance (Claude). These additions are released under
  CC BY-NC 4.0 (https://creativecommons.org/licenses/by-nc/4.0/, see LICENSE.txt):
  you may share and adapt them, including for your own free mods, as long as you give
  credit and do not use them commercially. The original 3D model stays under CC BY 4.0.

DCS content
  No Eagle Dynamics or third-party module files are included. Stock DCS weapons, the
  F-100D fuel tank shapes and the HVAR rocket shape are only referenced by name and load
  from the player's own DCS installation.

Reference
  Performance and weapon limits were checked against the A-1H/J NATOPS flight manual
  (NAVWEPS 01-40ALF-1). The manual is not included in this mod.

--------------------------------------------------------------------------
IF YOU SHARE OR CHANGE THIS MOD
--------------------------------------------------------------------------
  - Keep this README (or the same credits) with it.
  - Keep the credit and CC BY 4.0 link for the original model.
  - Say what you changed.
  - Do not add terms that stop others from sharing or adapting the original model.
  - Do not sell this mod or put it behind a paywall (CC BY-NC 4.0 for this mod's own work).

--------------------------------------------------------------------------
WHAT'S IN THE BOX
--------------------------------------------------------------------------
  Shapes\       aircraft model (A-1H.edm) and store shapes
  Textures\     DCS textures (DDS)
  Liveries\     paint schemes
  Entry\        aircraft definition, flight model, extra stores (A-1H_Weapons.lua)
  UnitPayloads\ ready-made loadouts
  Missions\     small Caucasus test mission

Weapons (per NATOPS station limits, 1956-1975 use): 4 x 20 mm cannon; Mk-81/82/83/84,
Mk-82 Snakeye, M117, AN-M57/64/65; CBU-1/2/7/38/52; LAU-3, LAU-68, LAU-10 Zuni, single
HVAR; SUU-25 flares; AGM-12B Bullpup; SUU-11/A minigun pod; BLU-27/B fire bomb;
150/300/400-gal tanks.

Known limits: AI only (no cockpit yet). Napalm hits as a large blast; DCS has no burning
fire spread. 20 mm guns use the DCS M39 set to the M3's ~800 rounds/min.
