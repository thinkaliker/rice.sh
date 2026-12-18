# rice-gh

Installs the GitHub CLI (`gh`) from the official GitHub CLI apt repository, following the Debian instructions at [cli.github.com](https://github.com/cli/cli/blob/trunk/docs/install_linux.md).

Adds the GitHub CLI keyring to `/etc/apt/keyrings` and the repository to `/etc/apt/sources.list.d/github-cli.list`, then installs `gh` with apt. Skips the install if `gh` is already installed; use `sudo apt update && sudo apt install gh` to upgrade. Run `gh auth login` afterwards to sign in. Requires curl; runs rice-base to install it if missing.
