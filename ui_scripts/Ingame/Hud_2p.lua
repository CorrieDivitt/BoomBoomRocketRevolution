-- Boom Boom Rocket Revolution: the game's own HUD plus the hit timing readout (see Options\BBRR_hit.lua).
System.LoadLuaScript("orig:Ingame\\Hud_2p.lua")
System.LoadLuaScript("Options\\BBRR_hit.lua")
-- Two-player modes are never Practice: the game's own controls (src/autoplay.cpp).
pcall(gcinfo, "bbrr.speed.practice", "0")
