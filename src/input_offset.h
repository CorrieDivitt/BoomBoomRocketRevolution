#pragma once
#include <cstdint>
#include <string>

namespace bbr {
// Hit timing readout, for the in-game HUD script (ui_scripts/Options/BBRR_hit.lua):
//   "bbrr.hit.enabled" -> "1" when --hit_timing is on
//   "bbrr.hit.summary" -> "1" after writing the finished song's timing line (average, spread,
//                         early and late counts) into stored string STR126; "0" if none
//   "bbrr.hit.advice"  -> "1" after writing which way to move Input Offset into stored string STR118
//                         (20+ hits and one side, early or late, has more than 1.5 times as
//                         many as the other, whatever the average); "0" if no suggestion. Works with Show Accuracy off too
//   "bbrr.hit.poll"    -> "" or "slot,x,grade" for the next hit not yet shown: the text is
//                         in stored string STR<slot>, x is a 640x480 layout coordinate,
//                         grade is the judgement (6 Perfect, 5 Awesome, 3 Good, 1 OK)
std::string HitCommand(const std::string& command);

// Scroll speed button presses since the last call: +1 for each RB, -1 for each LB (any pad).
// In Practice mode the game uses LB itself (slow motion), so there RT / LT step instead.
// Presses older than a quarter of a second are dropped, so ones made in a menu do not
// turn up later in a song. Starts the controller thread if it is not running.
int TakeShoulderSteps();
// Buttons the game just read for a user (XINPUT bits, host order) and its two trigger
// values (0-255): LB / RB presses, or LT / RT presses in Practice mode.
void NoteGuestButtons(uint32_t user, uint16_t buttons, uint8_t left_trigger, uint8_t right_trigger);
// Practice mode on or off (set by the song select screen and the HUD from the game's
// launch mode): picks LT / RT instead of LB / RB for the scroll speed.
void SetPracticeControls(bool practice);
bool PracticeControls();

// The song time now (the clock the game judges and launches by), or false when no song is
// running steadily (menus, pause).
bool SongTimeNow(double* out);
}  // namespace bbr
