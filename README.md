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

Download the four archives and their checksum file into a fresh directory. Run the update script from the root of this tap. It verifies each archive before editing the formula.

```sh
release="$(mktemp -d)"
gh release download --pattern "*" --repo cjs675/jobctl --dir "$release"
python3 scripts/update-jobctl.py "$release"
brew style Formula/jobctl.rb
git diff -- Formula/jobctl.rb
```
