# FlightCheck Homebrew tap

This is the first-party, owner-maintained tap for [FlightCheck](https://github.com/spring-labs-inc/FlightCheck), with one `flightcheck` formula. PyPI/pip remains the recommended installation route; see the [installation choices and shared project setup](https://github.com/spring-labs-inc/FlightCheck/blob/main/setup/README.md).

## Install with Homebrew

Install Homebrew separately and provide working macOS Git through Command Line Tools. Inspect the formula before granting Homebrew 7 formula trust:

```sh
brew tap spring-labs-inc/tap
brew cat spring-labs-inc/tap/flightcheck
brew trust --formula spring-labs-inc/tap/flightcheck
brew install spring-labs-inc/tap/flightcheck
"$(brew --prefix)/bin/flightcheck" --version
```

The formula installs the exact verified `0.2.0` wheel from the [immutable GitHub release](https://github.com/spring-labs-inc/FlightCheck/releases/tag/v0.2.0), SHA-256 `4ed198aee9722e2b05395245d0b305fa05f3e8a9821821dea12b398327e3ff95`, embedded source `c09b3df8bfad933ae71abcdb56636b18c3e28dc3`. It uses Homebrew Python 3.13 in an isolated tool environment, macOS Git and the existing CLI setup engine. FSL-1.1-MIT notices are retained in the distribution and installed keg; see [LICENSE](LICENSE). This tap is not a Homebrew endorsement or a homebrew/core/cask submission. There are no bottles or additional formulae.

Clean install and upgrade were verified on macOS 27.2.1/Apple silicon, Homebrew 7.0.13 and Python 3.13.18 in isolated Homebrew prefixes using existing runtime dependencies. The formula is macOS/arm64 only. Other platform/version combinations and clients are not qualified by this channel check.

## Configure each project explicitly

Installing the CLI configures no project and installs no application dependencies. Follow the one [shared inspect/init/doctor and first-use sequence](https://github.com/spring-labs-inc/FlightCheck/blob/main/setup/README.md#recommended-terminal-first-setup), choosing the project's persistent Python outside the tool's `libexec`. Existing owner policy, dependencies and license are preserved. Setup previews its changes and requires confirmation. Activation remains opt-in, and provider/reviewer write authority is not implied.

Use the full `"$(brew --prefix)/bin/flightcheck"` path if the command is not on PATH; `brew shellenv` prints Homebrew's shell configuration. If trust, checksum or executable conflicts occur, stop and reconcile them. Do not disable Homebrew trust or overwrite an unrelated executable. Detailed prerequisites, troubleshooting and remote/browser guidance are in the shared Setup guide.

## Maintain the formula

Use `brew update`, then the formula name `spring-labs-inc/tap/flightcheck` with `brew upgrade`, `brew reinstall` or `brew uninstall`. The verified upgrade from `0.1.0` to `0.2.0` preserved the configured test project’s files and recorded FlightCheck version. Global tool maintenance does not migrate or remove configured projects or their pinned workflow/runtime/evidence. Keep each project's selected Python installed; project migrations remain unsupported.

A later formula update requires a newly verified immutable release, synchronized version/source URL/SHA-256, retained FSL notices, scoped checks and independent review, and explicit publication authority. Never rebuild an already published release, retag it, or replace its assets. Report issues in [FlightCheck](https://github.com/spring-labs-inc/FlightCheck/issues).
