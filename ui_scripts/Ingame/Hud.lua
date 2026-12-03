-- Boom Boom Rocket Revolution: the game's own HUD plus the hit timing readout (see Options\BBRR_hit.lua).
-- Practice mode: slow motion is on LT here (src/autoplay.cpp), so its prompt ("~~{LB}~~ Slow
-- motion") is pointed at our own text with the LT icon. UIText entries are text IDs the game
-- looks up itself, so the entry is swapped, as Ingame\Pause.lua does for "Exit to Menu". The
-- prompt is only shown in Practice; the game's own text comes back when its text table is
-- rebuilt (a language change). The swap is made again when the HUD sets up, in case.
local function BBRR_SlowMoPrompt()
  if UIText ~= nil and UIText.BBRR_SLOW_MO_LT ~= nil then
    UIText.IDS_SLOW_MO = UIText.BBRR_SLOW_MO_LT
  end
end
BBRR_SlowMoPrompt()
System.LoadLuaScript("orig:Ingame\\Hud.lua")
System.LoadLuaScript("Options\\BBRR_hit.lua")
-- Autoplay presses buttons on the controller that plays the song (src/autoplay.cpp).
pcall(gcinfo, "bbrr.autoplay.pad", tostring(UIGlobals and UIGlobals.primary_pad or 0))
-- Practice mode: the game's slow motion moves from LB to LT and the Bonus Run to RT, so LB / RB
-- stay the scroll speed buttons (src/autoplay.cpp).
do
  local init = UIGlobals and UIGlobals.game_init_table
  local practice = init ~= nil and UIEnums ~= nil and UIEnums.LaunchMode ~= nil and
    init.launch_mode == UIEnums.LaunchMode.Practice
  pcall(gcinfo, "bbrr.speed.practice", practice and "1" or "0")
end
-- The slow motion prompt (see the top of this script): again when the HUD sets up.
do
  local game_Init = Init
  if game_Init ~= nil then
    function Init(...)
      BBRR_SlowMoPrompt()
      return game_Init(...)
    end
  end
end
