# Twinlane downloads

Signed and notarized builds of the Twinlane host agent, and the Homebrew formula. Twinlane runs
clean macOS and Linux build lanes on your own Apple-silicon hardware. Early access: see
https://twinlane.dev.

Requires an Apple-silicon computer with macOS 15 or later.

## Install

```sh
brew tap twinlane/twinlane
brew trust twinlane/twinlane      # recent Homebrew versions ask you to trust third-party taps
brew install twinlane
```

Or download `twinlane-<version>-arm64.zip` from [Releases](../../releases), unzip it, and move
`twinlaned` and `twinlane` to a folder on your PATH. Verify the download against the `.sha256` file
published with each release.

## Connect the host

```sh
twinlaned connect
```

It prints an 8-letter code and opens twinlane.dev. Sign in, check the code, choose your organisation
and approve. The host needs no inbound connections: it only makes outbound HTTPS calls, so it works
behind NAT and firewalls. Job data stays on your hardware; the dashboard receives job metadata only.

## Licence

Apache License 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE). The agent's source code will be
published under the same licence. This repository holds only the release builds and the formula.
