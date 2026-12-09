# Install Commands

Use only these. Pick the row for the user's operating system, check that the package manager exists, and show the command before running it.

## Git (Required)

| System | Command |
| ------ | ------- |
| macOS | `xcode-select --install` (opens a system dialog), or `brew install git` if Homebrew is present |
| Windows | `winget install --id Git.Git -e` |
| Debian, Ubuntu | `sudo apt-get install -y git` |
| Fedora | `sudo dnf install -y git` |

## Node.js 22.20 or Newer (Required)

| System | Command |
| ------ | ------- |
| macOS with Homebrew | `brew install node` |
| macOS without Homebrew | download the installer from https://nodejs.org (choose LTS) and let the user run it |
| Windows | `winget install --id OpenJS.NodeJS.LTS -e` |
| Linux | download the LTS build from https://nodejs.org/en/download, or use the user's version manager if they already have one (`fnm`, `nvm`). Do not rely on the distribution's default package |

After installing, ask the user to open a new terminal, then run `node --version`.

## GitHub CLI 2.90.0 or Newer (Optional)

| System | Command |
| ------ | ------- |
| macOS with Homebrew | `brew install gh` |
| Windows | `winget install --id GitHub.cli -e` |
| Linux | follow https://github.com/cli/cli/blob/trunk/docs/install_linux.md |

Some labs also need a login. That is interactive and belongs to the user: Tell them to run `gh auth login` themselves and follow the prompts. Never ask them to paste a token into the chat.

## Python 3.11 or Newer (Optional)

| System | Command |
| ------ | ------- |
| macOS with Homebrew | `brew install python@3.12` |
| Windows | `winget install --id Python.Python.3.12 -e` |
| Linux | `sudo apt-get install -y python3 python3-venv` on a recent Debian or Ubuntu; check the version afterwards |
