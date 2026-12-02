-- Boom Boom Rocket Revolution: the game's own HUD plus the hit timing readout (see Options\BBRR_hit.lua).
System.LoadLuaScript("orig:Ingame\\Hud.lua")
System.LoadLuaScript("Options\\BBRR_hit.lua")
-- Autoplay presses buttons on the controller that plays the song (src/autoplay.cpp).
pcall(gcinfo, "bbrr.autoplay.pad", tostring(UIGlobals and UIGlobals.primary_pad or 0))
-- Practice mode: the game changes the song's play speed with LB, so the scroll speed moves to
-- LT / RT for this song (src/input_offset.cpp).
do
  local init = UIGlobals and UIGlobals.game_init_table
  local practice = init ~= nil and UIEnums ~= nil and UIEnums.LaunchMode ~= nil and
    init.launch_mode == UIEnums.LaunchMode.Practice
  pcall(gcinfo, "bbrr.speed.practice", practice and "1" or "0")
end
