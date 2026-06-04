# homebrew-nexus

Homebrew tap for [Nexus](https://nexuscli.dev) — a local-first agent layer for tabular data.

## Install

```sh
brew tap scottshapiro142/nexus
brew install nexuscli
```

Or in one command:

```sh
brew install scottshapiro142/nexus/nexuscli
```

> Formula is named `nexuscli` (not `nexus`) to avoid colliding with Sonatype's `nexus` formula in homebrew-core. The installed binary is still called `nexus`.

## What you get

A `nexus` CLI on your PATH that turns any spreadsheet, CSV, or SQLite file into a local MCP server your AI agent can query — without your data leaving your machine.

```sh
nexus connect ~/Desktop/sales.csv
nexus serve
```

See [nexuscli.dev](https://nexuscli.dev) for the full pitch and [the GitHub repo](https://github.com/scottshapiro142/nexuscli) for the source.

## Why a tap?

The tap pins `node@22` (LTS), which avoids a known `better-sqlite3` build failure on Node 23. If you'd rather install via npm directly, run `npm i -g @pixeldesigns/nexus` on Node 20 or 22 LTS.

## License

MIT
