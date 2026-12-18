# Homebrew Tap for Senji

Official Homebrew tap and prebuilt binaries for [Senji](https://senji.bot) by Yves Computer Company LLC.

## Install Senji Collector

```sh
brew install yvescomputer/tap/senji-collector
```

Or with the checksum-verified shell installer (macOS & Linux):

```sh
curl -fsSL https://senji.bot/install-collector.sh | sh
```

Export local Grok Bot or ChatGPT history to Markdown & JSON offline (no Senji account required):

```sh
senji-collector --export-dir ./grok-history
```

Or open the local browser UI to review and import into [senji.bot/app](https://senji.bot/app):

```sh
senji-collector
```

Migration guide: [senji.bot/migrate/grok-bot](https://senji.bot/migrate/grok-bot)
