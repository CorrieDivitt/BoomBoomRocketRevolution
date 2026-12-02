-- Boom Boom Rocket Revolution: the game's own HUD plus the hit timing readout (see Options\BBRR_hit.lua).
System.LoadLuaScript("orig:Ingame\\Hud_2p.lua")
System.LoadLuaScript("Options\\BBRR_hit.lua")
-- Two-player modes are never Practice: LB / RB step the scroll speed (src/input_offset.cpp).
pcall(gcinfo, "bbrr.speed.practice", "0")
