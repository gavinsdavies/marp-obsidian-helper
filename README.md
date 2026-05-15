# marp-obsidian-helper

A minimal Makefile wrapper for exporting [Marp](https://marp.app/) slide notes from an Obsidian vault (or any markdown-based project directory) — without putting build tooling into the vault itself.

## Why

Obsidian vaults work best when they stay clean markdown. Rendering slides with Marp normally requires running a CLI command with several flags. This helper wraps those flags into simple `make` targets and keeps your output paths configured in one place.

## Requirements

- [Node.js](https://nodejs.org/) (for `npx @marp-team/marp-cli`)  
  Or install Marp CLI globally: `npm install -g @marp-team/marp-cli`
- GNU `make`

## Quick start

```bash
git clone https://github.com/yourusername/marp-obsidian-helper.git
cd marp-obsidian-helper
cp .env.example .env
# edit .env to set your VAULT and OUT_DIR paths
make pdf FILE=path/to/your/slides.md
```

## Configuration

All variables can be set in `.env` (git-ignored), on the command line, or as environment variables.

| Variable | Default | Description |
|---|---|---|
| `VAULT` | `~/vault` | Root directory; `FILE` paths are relative to this |
| `OUT_DIR` | `~/Documents/Slides` | Where rendered PDFs and HTML decks are written |
| `DOWNLOADS_DIR` | *(unset)* | If set, PDFs are also copied here after rendering |
| `MARP` | `npx @marp-team/marp-cli` | Marp CLI command |

Copy `.env.example` to `.env` and fill in your paths — it is git-ignored so personal paths never leave your machine.

## Targets

```bash
make pdf  FILE=relative/path/to/slides.md   # render PDF
make html FILE=relative/path/to/slides.md   # render self-contained HTML deck
make deck FILE=relative/path/to/slides.md   # render both PDF and HTML
make help                                    # show usage and current variable values
```

## Examples

Export a slide from your vault:

```bash
make pdf FILE=1-Projects/Research/talk.md
```

Export HTML to a specific directory:

```bash
make html FILE=presentations/deck.md OUT_DIR=/tmp/preview
```

Export slides from a separate project repo (e.g. a course website):

```bash
make deck \
  VAULT=~/github/my-course \
  FILE=docs/slides/lecture-01.md \
  OUT_DIR=~/github/my-course/docs/slides
```

Copy the PDF to a Windows Downloads folder (WSL users):

```bash
make pdf FILE=path/to/slides.md DOWNLOADS_DIR=/mnt/c/Users/yourname/Downloads
```

Or set `DOWNLOADS_DIR` in `.env` so it applies automatically.

## Using a global Marp install

If you have Marp installed globally (`npm install -g @marp-team/marp-cli`), override the default command:

```bash
make MARP=marp pdf FILE=path/to/slides.md
```

Or add `MARP=marp` to your `.env`.

## License

MIT
