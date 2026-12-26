# al-maisan/homebrew-tap

[Homebrew](https://brew.sh) formulae for [gmt-mail](https://github.com/al-maisan/gmt-mail) and [node-tracker](https://github.com/al-maisan/node-tracker), for macOS and Linux.

A tap is a third-party formula repository. With this one you install, upgrade and remove both tools with the usual `brew` commands. Each release download (source archive or binary) is checked against a SHA-256 checksum stored in the formula; see [Integrity](#integrity) for what is not.

## Formulae

| Formula | What it does | Version | Installs | Project |
|---|---|---|---|---|
| [`gmt-mail`](Formula/gmt-mail.rb) | Sends personalized bulk emails (mail merge) from the terminal over SMTP with TLS. | ![gmt-mail version][gmt-mail-version] | Built from source | [al-maisan/gmt-mail](https://github.com/al-maisan/gmt-mail) |
| [`node-tracker`](Formula/node-tracker.rb) | Alerts you on Telegram when your Bitcoin node falls behind the chain tip, and when it catches up. | ![node-tracker version][node-tracker-version] | Release binary | [al-maisan/node-tracker](https://github.com/al-maisan/node-tracker) |

The version badges are read from the formula files on `main`, so they show what `brew install` gives you now.

[gmt-mail-version]: https://img.shields.io/badge/dynamic/regex?url=https%3A%2F%2Fraw.githubusercontent.com%2Fal-maisan%2Fhomebrew-tap%2Fmain%2FFormula%2Fgmt-mail.rb&search=tags%2Fv(%5B0-9.%5D%2B)%5C.tar%5C.gz&replace=%241&label=version
[node-tracker-version]: https://img.shields.io/badge/dynamic/regex?url=https%3A%2F%2Fraw.githubusercontent.com%2Fal-maisan%2Fhomebrew-tap%2Fmain%2FFormula%2Fnode-tracker.rb&search=version%20%22(%5B%5E%22%5D%2B)%22&replace=%241&label=version

## Quick start

```sh
brew install al-maisan/tap/gmt-mail
brew install al-maisan/tap/node-tracker
```

`brew install al-maisan/tap/<name>` adds the tap by itself, so one command per tool is enough.

## Install

Add the tap first, if you like short names:

```sh
brew tap al-maisan/tap
brew install gmt-mail
brew install node-tracker
```

Or use the full name, with no `brew tap` step:

```sh
brew install al-maisan/tap/gmt-mail
brew install al-maisan/tap/node-tracker
```

What you get:

- **gmt-mail**: the `gmt-mail` binary and its man page (`man gmt-mail`). Homebrew builds it from the source archive of the release tag and installs Go for the build.
- **node-tracker**: the `node-tracker` binary, its man page (`man node-tracker`), the docs in `$(brew --prefix)/share/doc/node-tracker`, and the systemd units and example config in `$(brew --prefix)/share/node-tracker`.

To build gmt-mail from its newest `master` commit instead of a release:

```sh
brew install --HEAD al-maisan/tap/gmt-mail
```

### Run node-tracker in the background

The node-tracker formula defines a service (`node-tracker run`, restarted if it stops): launchd on macOS, a systemd user service on Linux.

```sh
brew services start node-tracker
```

It logs to `$(brew --prefix)/var/log/node-tracker.log`. On Linux, also run `loginctl enable-linger`, or the service stops when you log out. Write the config first: see [node-tracker's install guide](https://github.com/al-maisan/node-tracker/blob/main/docs/install.md#macos-and-linux-homebrew).

## Upgrade

```sh
brew update
brew upgrade al-maisan/tap/gmt-mail
brew upgrade al-maisan/tap/node-tracker
```

`brew update` fetches the newest formulae. `brew upgrade` with no name upgrades these two together with everything else.

A `--HEAD` install of gmt-mail does not move with these. To rebuild it from the newest `master` commit:

```sh
brew upgrade --fetch-HEAD al-maisan/tap/gmt-mail
```

## Uninstall

```sh
brew uninstall al-maisan/tap/gmt-mail
brew uninstall al-maisan/tap/node-tracker
brew untap al-maisan/tap
```

`brew untap` removes the tap itself. Uninstall the tools first: Homebrew refuses to untap while a formula from the tap is installed.

## Supported platforms

As the formulae declare them:

| Formula | macOS | Linux |
|---|---|---|
| `gmt-mail` | yes | yes |
| `node-tracker` | Apple silicon (arm64) and Intel (amd64) | arm64 and amd64 |

- `gmt-mail` has no platform limit in its formula: it builds from source wherever Homebrew and its `go` formula work.
- `node-tracker` has one release archive per platform in its formula: `darwin_arm64`, `darwin_amd64`, `linux_arm64`, `linux_amd64`. For other platforms (for example 32-bit ARM) see [node-tracker's install guide](https://github.com/al-maisan/node-tracker/blob/main/docs/install.md).

## How the formulae are updated

This repo has no automation of its own (no GitHub workflows). Each project's release command pushes the new formula here:

- **gmt-mail**: `make brew` (part of `make publish`) sets the formula's `url` and `sha256` to the source archive of the new tag and commits it as `gmt-mail X.Y.Z`. See "Releasing" in [gmt-mail's CONTRIBUTING.md](https://github.com/al-maisan/gmt-mail/blob/master/CONTRIBUTING.md#releasing).
- **node-tracker**: `make brew` (part of `make release`) writes the whole formula from the release's `SHA256SUMS` and commits it as `node-tracker vX.Y.Z`. See "Releasing" in [node-tracker's CONTRIBUTING.md](https://github.com/al-maisan/node-tracker/blob/main/CONTRIBUTING.md#releasing).

Both never move a formula back to an older version, and both release commands skip the tap for prereleases.

Do not edit `Formula/node-tracker.rb` by hand: the next release overwrites it. Change `scripts/brew-formula.sh` in node-tracker instead.

## Integrity

- **Checksums.** Each formula stores the SHA-256 of each release download (gmt-mail's source archive, node-tracker's binary archives). Homebrew checks the download against it and stops on a mismatch.
- **gmt-mail.** The checksum is that of GitHub's source archive of the release tag, taken when the formula is bumped. The tag is signed with the release key, but neither the bump nor Homebrew checks that signature.
- **node-tracker.** The checksums come from the release's `SHA256SUMS` file. The bump script first checks that this file is signed by the release key (`SHA256SUMS.asc`) and stops if it is not.
- **Go modules (gmt-mail).** `go build` downloads gmt-mail's dependencies during the install. The formula has no checksums for them; Go checks them against the `go.sum` file in the source archive.
- **`--HEAD` (gmt-mail).** `brew install --HEAD` clones the `master` branch with git. Nothing checks it against a checksum or a signature.
- **No signature check at install time.** The formulae carry checksums, not signatures, so with `brew install` you trust the checksums in this repo. To check a node-tracker download against the release key yourself, see ["Verify a download"](https://github.com/al-maisan/node-tracker/blob/main/docs/install.md#verify-a-download).

## Troubleshooting

See what Homebrew knows about a formula, and run the formula's own test:

```sh
brew info al-maisan/tap/node-tracker
brew test al-maisan/tap/node-tracker
```

A problem with a tool itself belongs in its project: [gmt-mail issues](https://github.com/al-maisan/gmt-mail/issues), [node-tracker issues](https://github.com/al-maisan/node-tracker/issues). A problem with installing through Homebrew belongs [here](https://github.com/al-maisan/homebrew-tap/issues).

## Licence

The formulae declare the licences of the tools: gmt-mail is `GPL-3.0-or-later`, node-tracker is `GPL-3.0-only`.
