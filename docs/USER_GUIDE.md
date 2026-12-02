# Boom Boom Rocket Revolution — user guide

A native Windows build of the Xbox 360 game Boom Boom Rocket. You need your own copy of the
game files; none are included.

## Setting up and starting the game
Run `BoomBoomRocketRevolution.exe`, the launcher.

**Setup tab**
1. **Game files:** press *Browse for the game* and choose either `default.xex` in your unpacked
   game folder, or the game's package file exactly as it came from the Xbox 360. The launcher
   checks every file against the copy the port was made from: green means verified, yellow
   means it can be installed but something differs (another version, or modified files), red
   says what is wrong.
2. **DLC (optional):** press *Add DLC* and choose your DLC package files (the long names such
   as `6AEA31EE…D758`). Unfinished prototype packs are accepted too; the game repairs what it
   can. You can also drop files or folders on the launcher's window.
3. When the launcher says **Ready to install**, press *Install*. Everything goes into the
   launcher's own folder: `Game Files` and `DLC`. Packs can be removed again in the DLC list.

**Game Settings tab:** Player 1's gamertag, the Video Settings page of BBRR Settings, plus Skip Intro
and Menu Layout. Changes are saved at once (Documents\boomboomrocket\settings.ini) and used the next
time the game starts; the in-game menu changes the same settings.

**Play** starts the game (`boomboomrocket.exe`), and the launcher closes unless you untick that
option. `BoomBoomRocketRevolution.exe --play` starts the game straight away once it is set up;
other options on the launcher's command line are passed on to the game. Starting
`boomboomrocket.exe` before anything is set up offers to open the launcher.

An Xbox controller is recommended. The start-up logos are skipped (Skip Intro). Alt+F4 closes
the game.

Without the launcher: put the unpacked game in a folder called `Game Files` (the one that
contains `default.xex`) and DLC packages in a folder called `DLC`, both next to the program or
in any folder above it. `--dlc_path=<folder>` uses a different DLC folder.

## BBRR Settings
**Help & Options > BBRR Settings.** A saves, B leaves without saving, X restores the defaults.

| Page | Setting | What it does |
|---|---|---|
| Profiles | Player 1 / Player 2 | Who is playing: each profile has its own gamertag, save data (scores, unlocks, progress) and achievements. Player 2 can be None. Saved with A; the game picks the new players up at once. The original profile is "User" and keeps everything from before profiles existed |
| | Player 1 Controller | Which connected controller plays as Player 1 (Left/Right through their names); the others follow in the order they were connected. Remembered for next time, and used again whenever that controller is connected. Takes effect when the page is saved (A) - after that the other controller drives the menus if you picked it |
| | Rename Player 1 / 2 | A opens a text box (keyboard) with the player's gamertag; Enter saves the new name (up to 15 characters). The profile keeps its data |
| | New Profile | A opens a text box for the new profile's gamertag; it then appears in the Player 1 / Player 2 lists (up to 8 profiles). Profiles are kept in Documents\boomboomrocket\profiles.ini |
| Calibration | Auto Calibration | Two short tap tests (sound, then picture) that set the two offsets below |
| | Audio Offset | Moves the notes against the music. Positive = notes arrive later |
| | Input Offset | Moves how presses are judged. Positive = presses count as made earlier |
| Video Settings | Resolution | 720p (default, the Xbox 360's own resolution), 1440p, 2160p, 2880p; higher is sharper but needs a stronger graphics card (a GTX 1650 managed about 35 fps at 1440p). Needs a restart, the game offers one |
| | Window Mode | Fullscreen (default), Windowed, or Borderless Window (a window without its title bar and frame); changes at once |
| | Aspect Ratio | Match Window (default), 16:9, 21:9, 32:9 |
| | Frame Rate | 60, 120, 144, 240, Unlocked, or Monitor (default: one frame per refresh of your display). On a slower PC with a high-refresh monitor, a fixed rate the PC can always reach (often 60) plays more steadily than Monitor. Unlocked runs as fast as the PC can. Needs a restart, the game offers one |
| | HDR | Off (default) or On, for HDR displays with HDR switched on in Windows; changes at once |
| | Anti-Aliasing | Off, FXAA, FXAA High; changes at once |
| | Texture Filtering | Off, 2x, 4x (default), 8x, 16x anisotropic filtering: keeps the city sharp at an angle; changes at once |
| | Particle Density | A multiplier on the number of particles in each firework: 0.25x, 0.5x, 0.75x, 1x (default, the original amount), then 2x to 5x; 0x turns the fireworks' sparks off completely; changes at once |
| | City Lighting | Off, Low, Medium (default), High, Very High, Acid Trip (deliberately over the top, no brightness cap): buildings near a firework are lit in its colour, fading with distance; Off is the original look; changes at once |
| | Water Glow | Off, Low, Medium, High (default): the moonlit shine on the water takes the colour of the fireworks and moves to where they burst, and their colour washes lightly over the water; changes at once |
| | Glow | Off (default), Low, Medium, High: a soft glow around fireworks and other bright things, but not the HUD; changes at once |
| Modifiers | Scroll Speed | 0.25x to 4x in steps of 0.25 (default 1x). Arrows travel faster and sit further apart, as in StepMania; the timing against the music does not change. During a song, **RB** raises it and **LB** lowers it one step (hold the button to keep going), without pausing (in Practice mode, where the game uses LB to slow the song down, **RT** / **LT** do this instead); the new speed shows briefly in the middle of the screen and is saved |
| | Show Accuracy | After each hit, shows how early (+) or late (-) it was in milliseconds; adds a timing line to the results screen |
| | Assist Tick | Plays a click at the exact moment of every rocket |
| | Autoplay | Off (default) or On: every rocket is hit automatically at exactly the right moment. While the song plays your own A, B, X and Y presses are ignored (they work again in the pause menu). For showing the game off and for testing - a song in which Autoplay was on at any moment saves no score, locally or on the leaderboards, and earns no achievements; and once it has been used the game does not save its profile again until it is restarted |
| | Background | Default or Off: when Off, during a song the city and sky are not drawn, so the arrows, fireworks and HUD are on black - for practising without distractions. Menus keep their city |
| | Camera Speed | 100 (default) down to 0 in steps of 10: how fast the camera travels through the city during a song, in percent. Lower values mean less background movement, for anyone who finds the moving city disorienting; at 0 the camera stays still. The launch and burst points slow down with it, so the arrows still reach the line on time. Applies from the next song |
| | Rocket Acceleration | Default (the game's own movement) or Static (arrows move at one even speed along their path the whole way up). Changes at once, also during a song |
| | Horizontal Drift | Default (the original): arrows drift sideways towards where their firework will go off. Off: each arrow climbs straight up and stays in the screen column where it first appears, even when the camera swings, so none come in from the sides. Changes at once |
| | DDR Mode | Off (default) or On: a novelty mode like DDR. Arrows climb straight up in four lanes in the middle of the screen, sorted by button: Left (X), Down (A), Up (Y), Right (B). Two arrows of the same button on the same beat share a lane and overlap. Changes at once |
| | Visualizer Sensitivity | Low, Normal (default), High, Very High: how strongly the Visualizer reacts to the music playing on the PC (Single Player > Visualizer, with music playing in any app). The music's loudness is evened out first, so the PC's volume does not matter |
| Keyboard | Use Keyboard | On (default) or Off: play with the keyboard. Default keys: W A S D are the face buttons where they sit on a pad (W = Y, A = X, S = A, D = B), arrow keys the d-pad, Enter also A, Backspace also B, Esc Start (pause), Q / E LB / RB (scroll speed), Space both triggers (Bonus Run), Tab Back |
| | D-pad | Arrow Keys, Numpad 8 4 2 6 or I J K L |
| | A, B, X, Y, LB, RB, Triggers, Start | Each row shows its key. Press A (S or Enter) on a row, then the new key: it becomes that button's only key and is taken off any other button. Esc cancels (except on the Start row). The keys are also in settings.ini |
| | Reset Keys | A puts the default keys back |
| Skip Intro | | Skips the start-up logos |
| Menu Layout | | Screen Edges (menus follow the window's edges on wide screens) or Centred |

The frame rate follows your display unless Frame Rate (Video Settings) says otherwise.

### Getting the timing right
1. Run **Auto Calibration** once. Tap A on every beat of the sound test, then every time a bar
   reaches the line in the picture test.
2. Play a song with **Show Accuracy** on. If the numbers are mostly negative you are being judged
   late: raise Input Offset. Mostly positive: lower it.
3. If the rockets look out of step with the music itself, change Audio Offset instead.

### Your own sounds
The game comes with a `calibration_sounds` folder holding `beat.wav` and `subbeat.wav`, the
metronome for the calibration test. Short WAV files of your own can replace them, and a `tick.wav`
there replaces the assist tick; without a file the built-in click is used. See the README in that folder.

## Song lists
Each song's bar shows its length at the left and its tempo at the right. The tempo is the song's
BPM multiplied by the current scroll speed, so it tells you how fast the arrows will feel. On the
song select screen the scroll speed is shown to the right of the list, and **LB** / **RB** lower
and raise it there too (**LT** / **RT** when you chose Practice).

## Visualizer
**Single Player > Visualizer** sets off fireworks to whatever music is playing on the PC. Hold
**RB** to zoom in, as in the original. Hold **A** to pull the camera back and up for a wide view
of the city with the fireworks in the distance, or **X** to go twice as far; let go and it glides
back.
`--visualizer_pull_back=<n>` and `--visualizer_pull_back_lift=<n>` set how far back and how far
up A takes it (defaults 6000 and 1500; X doubles both; 0 for both turns it off).

## Command-line options
Settings can also be given when starting the game; these win over the saved settings.

| Option | Meaning |
|---|---|
| `--audio_offset_ms=<n>` / `--input_offset_ms=<n>` | The two offsets, in milliseconds |
| `--precise_input=false` | Judge presses by whole frames, as the original game did |
| `--assist_tick_volume=<n>` | Loudness of the assist tick (default 2.5) |
| `--show_song_length=false` | No track lengths or tempos on the song lists |
| `--skip_intro=false` | Show the start-up logos |
| `--ui_mods=false` | Turn off every menu addition (BBRR Settings, hit timing, renamed texts) |
| `--game_debug_log=true` | Write the game's own debug messages to the log |
| `--game_volume=<n>` | The whole game's sound: 1 is as the game made it; the default is 1.5 (150%), as the original mix is quiet next to other PC sound. Up to 2 |
| `--scroll_speed=<n>` | Scroll speed multiplier, any value from 0.25 to 8 |
| `--scroll_speed_buttons=false` | LB / RB (LT / RT in Practice) do not change the scroll speed |
| `--no_background_draws=<list>` | Which draws No Background skips (vertex:pixel shader hash pairs); only needed if something is hidden that should not be, or the other way round |
| `--hdr_paper_white_nits=<n>` / `--hdr_peak_nits=<n>` | HDR: brightness of ordinary white (default 200) and of the brightest highlights (default: what the display reports) |

## Files
- `logs`, in the `boomboomrocket` folder inside your user folder (next to `settings.ini`): one log per
  start (`boomboomrocket_001.log`, ...; the newest 20 are kept) and, after a crash, a crash dump
  (`crash_<date>_<time>.dmp`; the newest 5 are kept). When reporting a problem, send the newest log
  and any crash dump. `--log_file=<path>` writes a single log there instead.
- `gamecontrollerdb.txt`, next to the game: button mappings for controllers Windows and SDL do not
  know by themselves (from SDL_GameControllerDB). Replace it with a newer copy if a pad's buttons are wrong.
- `settings.ini`, in the `boomboomrocket` folder inside your user folder: the saved settings.
  Delete it to return to the defaults.
- `cache`, in the same folder: saved shaders. Safe to delete; the game clears it by itself if the
  previous start did not finish.
