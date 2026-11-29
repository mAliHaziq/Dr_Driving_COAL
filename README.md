# Dr. Driving Lite

A first-person driving game written in 8086 assembly (NASM) for DOS, VGA mode 13h (320x200, 256 colours).
Final project for Computer Organization and Assembly Language, FAST NUCES Lahore (BCS-3H).

The game has a menu with two levels: **Highway** (drive 1000 m through traffic before time or fuel runs out) and **Parking** (stop inside the bay marked P without touching anything).

## Team

| Name | Roll number | Parts done |
|---|---|---|
| Ali Haziq | 25L-0686 | Phase 1 screen setup, time bar, fuel bar, distance, score and stats, fuel depletion and cheat keys, braking and reversing tuning, parking scene, parking car movement, parking sensor, Enter-to-park, new menu with car and clouds, finish line |
| Shabi ul Hassan | 25L-0636 | Highway car movement, traffic cars and smooth lane changes, main menu and pause menu, scoring changes, parking success condition and fuel bar colours, steering wheel (Bonus 2), roadside trees and city skyline, parking HUD and stricter parking logic |

### Contribution details (from the commit history)

**Ali Haziq (mAliHaziq)**

| Date | Work |
|---|---|
| 13 Nov | Drew the background rectangle (start of Phase 1) |
| 16 Nov | Completed Phase 1 (screen layout) |
| 22 Nov | Implemented the fuel bar, time bar, score, distance and stats |
| 22 Nov | Increased the fuel depletion rate and added two cheats |
| 22 Nov | Added a few more cheat codes (documented in this README) |
| 25 Nov | Sped up braking (stronger at higher speeds) and fixed reversing |
| 27 Nov | Drew the parking scene |
| 28 Nov | Implemented the car movement in the parking level (sliding left and right) |
| 28 Nov | Implemented the parking distance sensor |
| 28 Nov | Added the Enter-to-park rule, as in the original game |
| 29 Nov | Made a new menu with the car in the centre and clouds |
| 29 Nov | Added the finish line and changed the fuel logic a bit |

**Shabi ul Hassan (l250636-wq)**

| Date | Work |
|---|---|
| 21 Nov | Implemented the car movement (collision logic and other cars came later) |
| 22 Nov | Added the other cars, improved the drawing and made lane changes smoother |
| 27 Nov | Made the main menu and the pause menu |
| 27 Nov | Changed the scoring system; reversing no longer reduces the score |
| 28 Nov | Finished the parking level (it ends when the player stops inside the bay) and added the yellow and red fuel bar colours |
| 28 Nov | Bonus 2: steering wheel that turns when steering left or right |
| 29 Nov | Improved the highway level with roadside trees and buildings on the horizon instead of a plain sky |
| 29 Nov | Added a similar HUD to the parking level and made the parking logic stricter |

## How to run

You need **NASM** and **DOSBox**.

1. Assemble the program (on Windows, Linux or macOS):
   ```
   nasm -f bin phase3.asm -o phase3.com
   ```
2. Start DOSBox and mount the folder that holds `main.com`:
   ```
   mount c C:\path\to\dr-driving-lite
   c:
   main.com
   ```
3. Recommended DOSBox speed: `cycles=3000` (press Ctrl+F11 / Ctrl+F12 to lower or raise it). The game is timed by the BIOS clock (about 18 frames per second), so the speed stays the same on any machine that is fast enough.

## Keys

### Menu
| Key | Action |
|---|---|
| 1 | Start the Highway level |
| 2 | Start the Parking level |
| Esc | Leave the game and return to DOS |

### Highway level
| Key | Action |
|---|---|
| Up Arrow | Accelerate (up to 120 km/h) |
| Space | Brake |
| Left / Right Arrow | Change lane (one lane per press) |
| Down Arrow | Reverse, only at speed 0 (speed climbs gradually to 15); it never brakes |
| Shift (hold) | Raise the speed limit to 240 km/h |
| Ctrl (hold) | Raise the speed limit to 360 km/h |
| P | Pause (P resumes, Esc returns to the menu) |
| R | Restart the level |
| F | Cheat: refill the fuel |
| D | Cheat: halve the fuel (to test the fuel warning) |
| A | Cheat: reset the distance to 0 |

### Parking level
| Key | Action |
|---|---|
| Up Arrow | Drive forward (up to 45 km/h) |
| Space | Brake |
| Left / Right Arrow | Steer sideways (only while moving) |
| Down Arrow | Reverse, only at speed 0 (speed climbs gradually to 15); it never brakes |
| Enter | Park: finishes the level, only while "Press ENTER to park" is shown |
| P | Pause (P resumes, Esc returns to the menu) |

In both levels the steering wheel turns about 20 degrees while Left or Right is held, and goes back to straight when it is released.

### End-of-level box
| Key | Action |
|---|---|
| R | Play the same level again |
| Space | Return to the menu |

## Rules

### Highway
- Three lanes with traffic in a repeating pattern. Cars are drawn in perspective and get bigger as they come closer.
- A city skyline sits on the horizon, and pine trees on both roadsides rush past at road speed.
- **Collision:** hitting a car in your lane stops you, takes 50 points off the score (never below 0) and pushes you back a little. You can then drive on.
- **Time bar** (left side) drains over time. **Fuel** goes down faster at higher speed.
- The fuel bar changes colour: green, yellow at 60% or less, orange at 30% or less, red at 15% or less, maroon at 5% or less. At 15% or less, a blinking **LOW FUEL** warning appears in the sky.
- **Distance** grows with speed. **Score** per metre: 1.5 points up to 120 km/h, 2 up to 240 km/h, 3 above that.
- The level ends with a message: **Level Complete** (1000 m), **Time's Up** or **Out of Fuel**.

### Parking
- The scene shows parked cars, two orange cones, a grey bay with yellow borders marked **P**, a city skyline with trees behind the lot, and the banner **PARKING - LEVEL 2**. The parked cars get different colours each time.
- The scene grows and slides as you drive forward, reverse or steer (a perspective view).
- **Parking sensor:** the bar of 8 segments lights up as you get closer to the nearest object ahead (green, then yellow, then red), and the text shows the distance in metres.
- **Collision** with a parked car or a cone: you stop, lose 50 points (the score starts at 100) and bounce back.
- **Right position:** the bay borders turn **green** when the car is fully inside the bay (front bumper close to the back line, centred between the side lines), even while still moving. Otherwise they are yellow.
- **Success:** with the borders green, stop fully (speed 0). The message **Press ENTER to park** appears; press Enter to finish. You cannot park while moving. If you never touched anything you get **Level Complete** and the remaining time is added to your score. If you touched something, the level ends with a failure message.
- The level also ends with **Time's Up** or **Out of Fuel**.

## Program structure

Everything is in one file, `main.asm`. The main parts:

| Part | Procedures |
|---|---|
| Drawing basics | `draw_rectangle`, `span`, `draw_table`, `fill_rows`, `draw_ring`, `set_palette` |
| Text | `get_font`, `print_at`, `print_text`, `print_small`, `number_to_text` |
| Double buffering | everything draws into a back buffer (segment 0x4000); `flip` waits for the vertical retrace and copies it to the screen |
| Keyboard | `key_isr` (own INT 9 handler that remembers which keys are held), `install_keys`, `restore_keys` |
| Menu and pause | `run_menu`, `draw_menu` (city street with the orange car, drawn from `menu_table`, `menu_rings`, `menu_texts`), `print_big` (8x16 BIOS font, scalable), `check_pause`, `draw_pause_box` |
| Scenery | `table_skyline` (highway horizon), `draw_trees`, `update_trees` (roadside trees), `table_park_back` (parking background) |
| Highway | `run_highway`, `read_keys`, `update_game`, `update_cars`, `update_status`, `check_end`, `draw_road`, `draw_car`, `draw_frame`, `draw_hud` |
| Parking | `run_parking`, `update_parking`, `map_point` (perspective), `draw_bay`, `draw_park_car`, `check_obstacle`, `check_collisions`, `draw_sensor`, `check_park_end` |
| Steering wheel | `draw_wheel_top` (ring over the bonnet), `draw_wheel_spokes` (spokes tilted by the Left/Right keys, hub) |
| Shared | `update_fuel_time`, `update_rev_speed`, `draw_fuel`, `draw_time_fill`, `draw_speed`, `draw_low_fuel`, `draw_end_box`, `wait_choice` |

## Bonus tasks

- [ ] Bonus 1: original Dr. Driving layout (Didn't implement it)
- [x] Bonus 2: steering wheel movement (spokes tilt about 20 degrees while Left/Right is held, in both levels)
