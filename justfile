arc := env("ARC", "arc")
checker := env("ARCHEE_CHECK", "../.github/.github/scripts/check.ts")

check:
    bun run {{checker}}

verify:
    {{arc}} check calc worm coaxial bevel split && {{arc}} test calc/verify.arcl worm/verify.arcl coaxial/verify.arcl bevel/verify.arcl split/verify.arcl
