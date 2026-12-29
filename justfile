arc := env("ARC", "arc")

check:
    bun run .github/check.ts

verify:
    {{arc}} check design && {{arc}} test design
