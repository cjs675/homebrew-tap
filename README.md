# Homebrew tap

Install [jobctl](https://github.com/cjs675/jobctl) on macOS or Linux with Homebrew.

```sh
brew install cjs675/tap/jobctl
jobctl
```

The dashboard starts the daemon. Press **q** to leave workers running or **Ctrl+C** twice to stop the idle daemon and exit.

## Upgrade

Wait for running workers to finish, then run these commands.

```sh
jobctl daemon stop
brew update
brew upgrade jobctl
jobctl
```

See the [installation guide](https://docs.jobctl.systems/install) for platform details and source builds.

## Update the formula

Download all release assets into a fresh directory. Run the update script from the root of this tap. It checks every archive and Linux package against `SHA256SUMS` before updating the four Homebrew downloads.

```sh
release="$(mktemp -d)"
gh release download --pattern "*" --repo cjs675/jobctl --dir "$release"
python3 scripts/update-jobctl.py "$release"
brew style Formula/jobctl.rb
git diff -- Formula/jobctl.rb
```
