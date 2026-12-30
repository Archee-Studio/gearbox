arc := env("ARC", "arc")

check:
    bun run .github/check.ts

verify:
    {{arc}} check calc worm coaxial bevel split && {{arc}} test calc/verify.arcl worm/verify.arcl coaxial/verify.arcl bevel/verify.arcl split/verify.arcl
