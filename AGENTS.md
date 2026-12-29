# gearbox

A two-stage worm and helical gearbox, written in Arc. It takes 10.45 kW at 1,460 rpm from a motor through a belt, and turns a conveyor at about 14 rpm.

We build the agents that build the machines that build the world, so that more people get to build and more places get the pump. Its part: show that a machine an agent designs can answer to the same tables as one a person designs, and say so in public when it doesn't.

## Where things are

| Path | Holds |
| --- | --- |
| `design` | the gearbox, in Arc (`arcl 0.1.0`). `assembly.arcl` holds `WormHelicalReducer(duty, choices)` and `Gearbox()` |
| `design/calc` | duty, drive, fits, bearings, keys, shaft line, loads, and strength invariants |
| `design/verify.arcl` | tests and property checks for the 20,000 h spec, compact second duty, and regressions |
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

- Every load follows from `motor_power` in `design/plan.arcl`. Change a load or a rule, not the number at the end.
- `just verify` must pass, with strength proven. A check that is in the way is a finding, not an obstacle.
- Say what is not checked. This is a worked example, not an approved design.
- No comments in code. The reason for something goes in `docs`.
- Names and notes are in English.
- Commits and pull request titles read `type(scope): what changed`, for example `fix(worm): use a larger thrust bearing`.
- Commits, pull requests and issues credit people only.

## Check

`just check` needs [just](https://just.systems) and [Bun](https://bun.sh). It checks the layout, the links and the text. `just verify` needs Arc. Set `ARC` to its path if it is not on yours.
