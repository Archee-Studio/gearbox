arc := env("ARC", "arc")

check:
    bun run .github/check.ts

verify:
    {{arc}} check worm coaxial bevel split && {{arc}} test worm/verify.arcl coaxial/verify.arcl bevel/verify.arcl split/verify.arcl
