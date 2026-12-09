# homebrew-tap

Homebrew tap for Joey's macOS apps.

## Install

One-liner, no separate tap step:

```bash
brew install --cask XueshiQiao/tap/xtools
```

Or tap first, then install by short name:

```bash
brew tap XueshiQiao/tap
brew trust XueshiQiao/tap   # Homebrew 6.0+; earlier versions can skip this line
brew install --cask xtools
```

The `brew trust` line is what Homebrew 6.0 made mandatory: a cask from a third-party tap
will not load unless the tap is trusted, *or* the cask is named in full on the
command line. That is why the one-liner above works without it and the short
name does not.

## Apps

| Cask | App | What it does |
|---|---|---|
| `xtools` | [XTools](https://github.com/XueshiQiao/XTools) | Menu bar toolbox of small macOS system utilities, one per tab |
| `ccswitcher` | [CCSwitcher](https://github.com/XueshiQiao/CCSwitcher) | Menu bar app to manage and switch between Claude Code accounts |
| `hypercapslock` | [HyperCapslock](https://github.com/XueshiQiao/HyperCapslock) | Caps Lock enhancement utility |
| `netstat-cat` | [Netstat Cat](https://github.com/XueshiQiao/netstat-cat) | GUI application for netstat |

Formulae (command-line programs, built from source):

| Formula | Program | What it does |
|---|---|---|
| `attache` | [Attaché](https://github.com/XueshiQiao/Attache) | Terminal client for tmux on every host, with each pane's AI agent (`brew install XueshiQiao/tap/attache`) |

Attaché's formula is updated by hand for each release; the cask pipeline below
does not cover formulae.

AnyDrag is no longer in this tap: it is in the official Homebrew cask repository now, so
install it with `brew install --cask anydrag`. `tap_migrations.json` points the old
`XueshiQiao/tap/anydrag` name at it.

Install several at once:

```bash
brew install --cask xtools ccswitcher
```

## Generate Casks (Python)

Each cask is generated from `scripts/apps.yml` plus that app's `latest.json`
release asset — the script reads the version and the per-architecture download
URLs from `latest.json`, downloads the assets, and computes the sha256 itself.

Generate all casks:

```bash
./scripts/generate_homebrew_casks.py
```

Generate one cask only:

```bash
./scripts/generate_homebrew_casks.py xtools
```

Normally you don't run this by hand: each app's release workflow fires a
`repository_dispatch` at this repo and the `Update Casks` workflow regenerates
the cask and commits it. See [PIPELINE.md](PIPELINE.md).

To re-run it manually for one app:

```bash
gh workflow run update-casks.yml --repo XueshiQiao/homebrew_tap -f app_token=xtools
```
