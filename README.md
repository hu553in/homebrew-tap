# hu553in tap

[![Homebrew audit](https://github.com/hu553in/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/hu553in/homebrew-tap/actions/workflows/tests.yml)

## Casks

- [NoSleep](https://github.com/hu553in/no-sleep): `brew install --cask hu553in/tap/no-sleep` (Apple
  silicon, macOS 13 Ventura or later)
- [Skill Issue](https://github.com/hu553in/skill-issue):
  `brew install --cask hu553in/tap/skill-issue` (Apple silicon, macOS 26 Tahoe or later)
- [T3Usage](https://github.com/hu553in/t3-usage): `brew install --cask hu553in/tap/t3-usage` (Apple
  silicon, macOS 13 Ventura or later)

## Formulas

- [Garrote](https://github.com/hu553in/garrote): `brew install hu553in/tap/garrote` (Apple silicon,
  macOS 15 Sequoia or later; Linux x86-64)

## Development

Requires Make, Bun, `lefthook`, `actionlint`, `cog`, and Ruby.

```bash
lefthook install
make check
```

Run `make check-fix` to apply supported fixes before rerunning checks (or `make check-static-fix`,
as used by the pre-commit hook).

On automated bump pull requests, select **Approve workflows to run** to start the cask and formula
audit.

## License

[MIT](LICENSE)
