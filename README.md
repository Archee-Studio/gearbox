<img alt="We typed a gearbox. Real steel gears melting out of a purple sky." src=".github/assets/banner.png">

## Why can agents build an app but not a gearbox?

<img alt="Six lines of text are typed, and a gearbox of 126 parts builds itself beside them, then opens to show its gears turning." src=".github/assets/film.webp" width="100%">

This one is text. Change a line, and the gearbox changes with it. [Watch it in full](.github/assets/film.mp4).

You need [Arc](https://github.com/Archee-Studio/arc) to run it (`brew install archee-studio/tap/arc`, or [Windows and Linux](https://github.com/Archee-Studio/arc/blob/main/docs/install.md)). Then it's one line:

```sh
arc check worm && arc test worm
```

This repository holds four two-stage reducer topologies: `worm/`, `coaxial/`, `bevel/`, and `split/`. The worked example below is the worm and helical gearbox in `worm/`.

## This bearing lasts 23 days.

<img alt="This bearing lasts 23 days. A steel roller bearing, close up." src=".github/assets/bearing.png">

It was in our first version. The drawing looked right. All 120 parts were there, nothing collided, and all 34 of the checks we had written held.

Then we worked out the load. The worm pushes along its shaft with 8.7 kN, about the weight of a small car, and one bearing takes all of it. At full power it would be worn out in about 550 hours. [Here is the sum](docs/bearing.md).

So we did the sum for every bearing, gear, shaft and key. With a belt pulling and the load jolting, not one bearing would have reached 20,000 hours, and three keys would have been crushed. The gearbox here has bigger ones. Each bearing now lasts 20,000 hours or more, and [a `require`](worm/stage/loads.arcl) fails the design if one does not.

An app that is wrong shows you an error. A gearbox that is wrong looks perfect, right up until a conveyor stops, or a lift does. That is why agents write software every day and almost never design machines. Drawing the part was never the hard bit. Knowing it will hold is.

People learned that slowly, from things that broke. Every bearing table and every safety factor is there because something failed and someone wrote down why. We think agents should have to answer to the same tables, and that anyone should be able to read the answer.

So the whole gearbox is here: every size, every load, every sum, the mistakes we made, and [what we have not checked](docs/limits.md). Take it apart. If you find the next bearing, tell us.

## Try to break it

| Do this | What happens |
| --- | --- |
| Double `motor_power` in `worm/plan.arcl` | 20 checks fail, from the belts to the keys |
| Set `worm_pair` back to `30307` | it lasts 202 hours, and no longer fits |
| Ask your agent to make it lighter | you tell us |

This is a worked example. Have a qualified engineer check it before you build one.
