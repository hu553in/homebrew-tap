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

- [Garrote](https://github.com/hu553in/garrote): `brew install hu553in/tap/garrote` (macOS 15+ on
  Apple silicon, Linux with glibc 2.36+ on [supported architectures](Formula/garrote.rb))

## Development

Requires Make, Bun, Ruby, `lefthook`, `actionlint`, `shellcheck`, and `cog`.

```bash
lefthook install
make check
```

Run `make check-fix` to apply supported fixes before rerunning checks (or `make check-static-fix`,
as used by the pre-commit hook).

On pull requests opened by [Brew bump](.github/workflows/autobump.yml), select **Approve workflows
to run** to start the audit. Pull requests from release workflows start the audit automatically.

## License

[MIT](LICENSE)
