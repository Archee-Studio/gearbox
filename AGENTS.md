# gearbox

A repository of four two-stage gearbox topologies written in Arc (`worm/`, `coaxial/`, `bevel/`, `split/`). The worked worm and helical reducer in `worm/` takes 10.45 kW at 1,460 rpm from a motor through a belt, and turns a conveyor at about 14 rpm.

We build the agents that build the machines that build the world, so that more people get to build and more places get the pump. Its part: show that a machine an agent designs can answer to the same tables as one a person designs, and say so in public when it doesn't.

## Where things are

| Path | Holds |
| --- | --- |
| `worm` | the worm and helical gearbox, in Arc 0.2. `assembly.arcl` holds `WormHelicalReducer(duty, choices)` and `Gearbox()` |
| `calc` | sums every gearbox uses: duty, fits, bearings, keys, steel limits, helical and bevel teeth, loads, shaft fatigue; `worm`, `bevel` and `coaxial` link to it |
| `worm/stage` | what only the worm gearbox has: drive, shaft line, loads and strength of its two stages |
| `worm/verify.arcl` | tests, some over generated input, for the 20,000 h spec, compact second duty, and regressions |
| `casing` | one cast housing that sizes itself round its shafts, seats and oil; `bevel/casing` and `coaxial/casing` link to it. It can hold a bearing seat between two shafts on one line |
| `coaxial` | two-stage coaxial helical reducer topology |
| `bevel` | two-stage bevel and helical reducer topology; `strength.arcl` proves it from power, speed and sizes, and `KnownFaults` names what it breaks |
| `split` | two-stage split-input helical reducer topology |
| `docs/bearing.md` | the mistake in our first version, with the sums |
| `docs/limits.md` | what is not checked, what is close to a limit, and the known faults |
| `docs/release.md` | how a version goes out |
| `.github/assets` | the pictures and the film in the README |

## Around it

| Repository | How it connects |
| --- | --- |
| arc | the language it is written in, and the command that checks and draws it |
| [cadaver](https://github.com/Archee-Studio/cadaver) | will open and change its DWG and DXF drawings |
| [linesman](https://github.com/Archee-Studio/linesman) | tests whether agents can draw work like this |
| [archee-studio](https://github.com/Archee-Studio/archee-studio) | the app where a person and their agent make a machine like this |

## Rules

- Every load follows from `motor_power` in `worm/plan.arcl`. Change a load or a rule, not the number at the end.
- `just verify` must pass, with strength proven. A check that is in the way is a finding, not an obstacle.
- Say what is not checked. This is a worked example, not an approved design.
- No comments in code. The reason for something goes in `docs`.
- Names and notes are in English.
- Commits and pull request titles read `type(scope): what changed`, for example `fix(worm): use a larger thrust bearing`.
- Commits, pull requests and issues credit people only.

## Check

`just check` needs [just](https://just.systems) and [Bun](https://bun.sh). It checks the layout, the links and the text. `just verify` needs Arc. Set `ARC` to its path if it is not on yours. GitHub runs it after the merge, and before that only for a pull request from a fork, once one of us starts it.
