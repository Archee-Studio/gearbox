# The bearing that lasts 23 days

Our first version had two 30307 tapered roller bearings on the worm shaft. They face each other, so when the worm pushes one way, one bearing takes the whole push.

## The load

| | | |
| --- | --- | --- |
| Torque on the worm wheel | T | 1,734.64 N·m |
| Pitch diameter of the worm wheel | d | 400 mm |
| Push along the worm shaft | 2T / d | **8,673 N** |
| Side load on the bearing, smooth running, no belt pull | Fr | 2,949 N |
| Speed of the worm | n | 879.5 rpm |

## The life

ISO 281 gives the life that 90 percent of bearings reach. A 30307 has a dynamic rating C of 48.1 kN and an axial factor Y of 1.88.

```text
P = 0.4 × 2,949 + 1.88 × 8,673       = 17.5 kN
L = (48.1 / 17.5)^(10/3)             = 29 million turns
29 million / (879.5 × 60 per hour)   = about 550 hours
```

That is 23 days without a stop. With the pull of a belt and the shocks of a conveyor it is about 215 hours, or nine days.

## What we had checked

All 120 parts were in place, none of them collided, and 34 of 34 checks held. They were checks of sizes and ratios. None of them asked how long anything lasts. Arc did say it, in one line: `strength not proven`.

## What we changed

The hours are at full load, turning either way, with the pull of the belt and a shock factor of 1.3. The first version is shown at its worst case.

| Bearing | First version | Hours | Now | Hours |
| --- | --- | --- | --- | --- |
| Worm, takes the push | 30307 | 215 | 32310 | 23,646 |
| Worm, far end | 6207 | 2,587 | NU308 | 35,785 |
| Middle shaft, first | 7216 AC | 3,610 | 32216 | 103,331 |
| Middle shaft, second | 7216 AC | 15,336 | 32216 | 96,808 |
| Output shaft, shorter lived | 7022 AC | about 13,957 | 30222 | 357,837 |

The helical gears had the same trouble. Their teeth carry 575 MPa and the steel was good for 455. They are now 42CrMo4 at 300 HB, good for 609.

## What to take from it

A model can be complete, tidy and wrong. Count what a check does not cover before you trust that it passed.
