arc := env("ARC", "arc")

check:
    bun run .github/check.ts

verify:
    {{arc}} verify design/assembly.arcl design/rules.arql --strict-rules
