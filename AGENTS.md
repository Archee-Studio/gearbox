# gearbox

A two-stage worm and helical gearbox, written in Arc. It takes 10.45 kW at 1,460 rpm from a motor through a belt, and turns a conveyor at about 14 rpm.

## Where things are

| Path | Holds |
| --- | --- |
| `design` | the gearbox, in Arc. `assembly.arcl` is the whole of it |
| `design/rules.arql` | the rules it must obey, such as how long a bearing has to last |
| `docs/bearing.md` | the mistake in our first version, with the sums |
| `docs/limits.md` | what is not checked, what is close to a limit, and the known faults |
| `docs/release.md` | how a version goes out |
| `.github/assets` | the pictures and the film in the README |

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
