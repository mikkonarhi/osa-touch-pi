# OSA touch-panel case — v0.6.1 (2026-11-30): spacers 4 mm

Official Raspberry Pi 7" Touch Display (v1) + Pi 4B + GPIB4PI rev 2.1 stacked on 25 mm standoffs.
Parametric source: `osa_touch_case.scad`.

**Size:** 208.8 × 116.4 mm (about 120 mm including the stand feet), 84 mm deep (front lip to pyramid tops).

## Changes in v0.6
- **Open USB/Ethernet/GPIB end.** The pod walls, lid and the two lid-screw pillars on that side now
  stop at the Pi's stacking screws (`post_x1`). The connectors are reachable from the back, and a GPIB
  cable with a right-angle hood clears the lid and the pillars: the lid ends 4.5 mm before the GPIB connector.
- **Lid:** no wider than the pillars in the short display direction. It reaches further toward the SD end,
  stopping clear of the display screws. **Two strap pyramids** side by side in the middle: one horizontal
  strap runs through both, or a vertical strap through each. M4 bosses and nut pockets removed.
- **Feet:** 12 mm thick with an M4 heat-set insert hole (5.6 mm × 10 mm, `foot_ins_d` / `foot_ins_l`)
  perpendicular to the table, so the case can be screwed down standing. Standing, it rests on the feet and the
  lid edge at 15°.

## Changes in v0.5 (v0.4 withdrawn: the 180° Pi rotation shifted the stack)
Same plate as v0.3 (Pi orientation and opening positions unchanged), plus:
- **Stand feet** on the GPIO-header edge of the plate (`feet_edge = 1`). Free standing, the case rests on
  the two feet and the two M4 bosses on that edge of the lid, and leans back 15° (`stand_tilt`). The
  USB-C and micro-HDMI connectors then point **up**, and the screen is upside down relative to v0.3, so
  rotate the display 180° in software (Raspberry Pi OS: *Screen Configuration → Orientation → inverted*).
  `feet_edge = -1` puts the feet on the other edge; `stand_feet = false` removes them.
- **GPIB clearance:** the pod is 5 mm taller (`top_clear` 2 → 7 mm in the model), since the connector hit the lid.
- **Spacers 3 mm** (`spacer_h`; 4 mm since v0.6.1). The bezel is unchanged.

## Changes in v0.3 (after the first test print)
- **Display M3 holes moved.** The drawing's 21.58 mm is measured from the glass edge, not from the
  metal frame, and the frame offset is 11.89 mm, not 12.54. The holes are now at X 31.89 / 158.09 and
  Y 23.53 / 89.18 from the glass's lower-left corner (back view). That matches a case built on real hardware.
- **Bezel:** the plate screws moved out of the glass area into thicker end walls (7.5 mm), so the
  display now drops in from the back. The case is 10 mm wider.
- **Plate:** the USB/GPIB end of the pod is open all the way up to the lid, so the plate slides over
  the GPIB connector. The lid closes the top.
- **Stack height:** 25 mm standoffs between the Pi and the GPIB4PI (`stack_gap`) make the case 6 mm deeper.
- More clearance at the USB-C/HDMI side (3.0 mm).

## Print
| Part | Orientation (as exported) | Notes |
|---|---|---|
| bezel | face down | no supports |
| plate | plate on bed, pod walls up | 208.8 × 132.4 mm footprint (with feet) |
| lid | inside face on bed, pyramids up | tunnel roofs are 22 mm bridges, no supports |
| spacers ×4 | flat | 4 mm tall |
| template | flat | 1.2 mm, print first to check the hole positions |

PETG or ASA recommended: the pod gets warm with a Pi 4 inside.

## Hardware
- 4 × M2.5 standoffs, display → Pi: the ones that came with the display.
- 4 × M2.5 × 25 mm male-female standoffs + 4 × M2.5 screws: Pi → GPIB4PI.
- 4 × M3 × 10: plate → display metal frame, through the 4 mm spacers (2.5 + 4 + ~3.5 mm thread).
  Check that the screw doesn't bottom out against the LCD.
- 4 × M3 × 10 self-tapping: bezel → plate (into the end walls).
- 4 × M3 × 10 countersunk self-tapping: lid → pod corner posts.
- Mounting: 20 mm straps through the pyramids, and/or 2 × M4 heat-set inserts (5.6 mm hole, ~8 mm long)
  in the feet for screwing the case down.
- Display power: short USB-A → micro-USB cable, right-angle ends, 10–15 cm (see below).

## Assembly order
1. Mount the Pi on the display's standoffs with the M2.5 × 25 standoffs. Connect the DSI ribbon.
2. Plug the display power cable into the adapter board (see below).
3. Plug the GPIB4PI onto the header extension and screw it to the standoffs.
4. Lay the display face down in the **bezel**.
5. Put the 4 **spacers** (4 mm) on the display frame's M3 holes. They hold the plate off the
   frame so it doesn't press on the adapter board or the panel ribbon.
6. Lower the **plate** over the stack (the USB/GPIB end is open). Screw it to the display frame
   through the spacers (M3 × 10), then to the bezel end walls (M3 × 10).
7. Screw on the **lid**. Set the M4 inserts in the feet with a soldering iron if you need them.

## Display power
The GPIB4PI and the header extension cover the GPIO header, so the usual jumper wires to the
Pi's 5 V / GND pins (2 and 6) have no place to go. Recommended: power the display from one of
the Pi's USB-A ports with a short USB-A → micro-USB cable into the display adapter's "PWR IN".
The cable leaves the USB port and comes back into the pod through the open USB/GPIB end, below the Pi.
The display draws about 0.5 A, within the Pi 4's 1.2 A USB budget. Three USB ports stay free
(keyboard, memory stick).
Alternatives: solder 5 V / GND wires to free pads on the GPIB4PI or the Pi, or power both
boards from one supply with a USB-C splitter.

## Mounting modes
- **Free standing:** leans back 15° on the plate feet and the edge of the lid. Power and HDMI
  come out of the top of the pod; rotate the screen 180° in software.
- **Strapped:** two pyramids with crossing 22 × 4.5 mm tunnels. A horizontal strap goes through both;
  a vertical strap goes through either one. Both directions can be used at once.
- **Screwed:** M4 screws from below into the heat-set inserts in the two feet (case standing at 15°).

## Still to measure
- `gpib_conn_h` (default 15): height of the GPIB connector above the GPIB4PI board.
- `plate_gap` (default 6): the adapter board and cables must fit under the plate outside the pod opening.
