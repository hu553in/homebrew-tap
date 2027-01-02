# hu553in tap

[![Homebrew audit](https://github.com/hu553in/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/hu553in/homebrew-tap/actions/workflows/tests.yml)

## Casks

- [GitIDK](https://github.com/hu553in/gitidk): `brew install --cask hu553in/tap/gitidk` (Apple
  silicon, macOS 14 Sonoma or later, Safari 17.4 or later, Git 2.45 or later). Previewing Markdown
  images from the index or `HEAD` requires Git 2.51 or later.
- [NoSleep](https://github.com/hu553in/no-sleep): `brew install --cask hu553in/tap/no-sleep` (Apple
  silicon, macOS 13 Ventura or later)
- [Skill Issue](https://github.com/hu553in/skill-issue):
  `brew install --cask hu553in/tap/skill-issue` (Apple silicon, macOS 26 Tahoe or later)
- [T3Usage](https://github.com/hu553in/t3-usage): `brew install --cask hu553in/tap/t3-usage` (Apple
  silicon, macOS 13 Ventura or later)

## Formulas

- [Garrote](https://github.com/hu553in/garrote): `brew install hu553in/tap/garrote` (Apple silicon,
  macOS 15 Sequoia or later; Linux on [supported architectures](Formula/garrote.rb), static musl)

## Development

Requires Make, Bun, Ruby, `lefthook`, `actionlint`, and `shellcheck`.

```bash
make check
```

Run `make check-fix` to apply supported fixes before the checks. For optional Git hooks, install
Cocogitto (`cog`) and run `lefthook install`.

On pull requests opened by [Brew bump](.github/workflows/autobump.yml), select **Approve workflows
to run** to start the audit. Pull requests from release workflows start the audit automatically.

## License

[MIT](LICENSE)
