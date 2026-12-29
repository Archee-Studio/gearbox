# What we have not checked

This is a worked example. Read this list before you trust it with anything.

## Not checked

- How the tolerances add up across the parts.
- How far the belt can be moved to tighten it.
- Whether the housing can be cast as drawn: draft, and sudden changes in wall thickness.
- The strength of the housing itself. There is no finite element run.

## Close to a limit

| What | Value | Limit |
| --- | --- | --- |
| Oil temperature, in a 25 °C room | 84.8 °C | 90 °C |
| Pressure on the worm wheel key | 98.7 MPa | 100 MPa |
| Pressure on the gear key | 97.2 MPa | 100 MPa |
| Worm wheel, tooth contact | 176.1 MPa | 190.1 MPa |
| Output bearing boss, wall | 25 mm | 25 mm |

Arc's own limit for oil is 80 °C. We set 90. The heat sum uses 1.7 m² of housing area, measured on the model.

## Assumed

- The coupling pushes at 0.75 of its outside diameter. 19 checks rest on that.
- The belts are as stiff and as heavy as those in the source's worked example.
- Belts are changed every 5,000 hours.
- The Section-B V-belt centre distance is enlarged to `900 mm` (172.7° small-pulley wrap, 2,613 mm pitch length, 3.98 of 4 belts needed) compared to the source worked example's `391.3 mm` (1,600 mm belt, 1,953 h belt life). At `391.3 mm` the simplified `VBeltCheck` formula requires 4.08 belts.

## Known faults

- There is no seal beside one of the worm bearings.
- The jacking screw's head rests on nothing.
- The breather cap sits 7.55 mm clear of its baffle, and its vent hole is 34 mm deep at 3 mm across. That is deeper than Arc's shop rules allow.
- Arc's rules for breathers do not run on this one.
- No tool is named for the worm's lock nut.
- The A0 sheet lacks the mark for the slant of the helical teeth.
- Arc cannot yet write STEP for the base and the lid. The release has STEP for the three shafts, and GLB for the whole gearbox.

# The cast housing of the bevel, coaxial and split gearboxes

`casing/plan.arcl` works out every size from the wall. The rules come from two places.

| Size | Rule | Source |
| --- | --- | --- |
| Wall | 0.025 of the centre distance + 3 mm, at least 8 mm; the three gearboxes give their own | textbook on machine drives, part 2, table 18-1, which has 0.03 and more than 6 mm |
| Rib | as thick as the wall | same table: 0.8 to 1 wall |
| Rim at the split | at least 1.4 of its bolt | same table: 1.4 to 1.8 |
| Sump floor | falls 1.5° to the drain, less where the foot is thin | same book, on drains: 1° to 2° |
| Rounds, feet, ribs, eyes, pads, boss draft | shares of the wall | measured on the bought drawings, no rule found |

# The bevel and helical gearbox

`bevel/strength.arcl` works out teeth, bearings, keys and shafts for 5.3 kW at 55 rpm over 37,248 hours. The gearbox as drawn does not pass. `golden.arcl` names each broken rule in `KnownFaults`, so the drawing still builds. Any other rule stops the build.

| Rule it breaks | Value | Limit |
| --- | --- | --- |
| Bevel teeth, contact | 619 MPa | 401 MPa |
| Helical teeth, contact | 746 MPa | 415 MPa |
| Helical wheel, tooth root | 353 MPa | 288 MPa |
| Inner bearing of shaft I | 22,758 h | 37,248 h |
| Worst key, under the helical wheel | 167 MPa | 100 MPa |
| Thinnest shaft place, the bevel pinion seat | 1.13 | 1.5 |

By the same sums, grade 7 teeth in 42CrMo4 at 340 and 320 HB pass on both pairs. The keys must be longer or doubled, and shaft I thicker.

What the sums take for granted:

- Light shocks multiply the load by 1.25.
- The belt and the coupling pull in the worst direction.
- Every shaft shoulder has a radius of 1 mm. The drawing does not say.
- The teeth have the largest errors their grade allows, and no crowning. Grade 9 teeth fail in contact on their errors alone, so a measured gear would do better.
- The bevel pair is rated by method B1 of ISO 10300 with 0.85 of the face width in contact and no correction for the shape of the contact patch.
- Some coefficients were checked against public pages. Those for the root strength and the flank strength of alloy steel, and some clause numbers, were not. None was read in the standard itself.

Not checked: how many belts it needs, static load on the bearings, the coupling, and bending of the shafts.

# The coaxial gearbox

`coaxial/strength.arcl` makes the same sums for 7 kW at 41 rpm over 21,440 hours, on the same assumptions. Here too `golden.arcl` names the broken rules.

| Rule it breaks | Value | Limit |
| --- | --- | --- |
| Fast teeth, contact | 818 MPa | 406 MPa |
| Slow teeth, contact | 843 MPa | 424 MPa |
| Slow pinion, tooth root | 326 MPa | 286 MPa |
| Slow wheel, tooth root | 337 MPa | 294 MPa |
| Key of the belt pulley, in cast iron | 63 MPa | 53 MPa |

Bearings, the other keys, shafts and motor pass. Grade 6 teeth in 42CrMo4 at 340 and 320 HB pass on the fast pair and miss by 0.3 percent on the slow pair.

The load ratings of bearings 307, 46211 and 217 are the ones the design already had. They were not checked in a catalogue.
