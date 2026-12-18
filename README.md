# Mac shell setup

Clone this repository on the new Mac and run the setup script:

```zsh
git clone https://github.com/bupt-tfl/mac-shell-setup.git && cd mac-shell-setup && ./install.sh
```

The script installs Homebrew if needed, then installs iTerm2, the listed Homebrew
formulae, and Oh My Zsh. It backs up existing shell files and iTerm preferences,
installs portable zsh and Bash configurations, and imports the included iTerm2
profiles and preferences. Restart iTerm2 after running the script if it was
already open. It does not migrate credentials, Conda environments, Java
installations, or other GUI applications.

## Optional tools

- The old Bash profile also initialized Anaconda using a machine-specific path.
  Install Miniforge/Miniconda separately if you still use Conda, then initialize it
  on the new Mac with that installation's `conda init` command.
- The `Brewfile` lists useful standalone command line tools. It omits libraries
  that Homebrew installed only as dependencies.
- The iTerm2 export includes profiles and selected keyboard/behavior preferences.
  It excludes window geometry, local home-directory paths, API-server state, and
  saved session state.
- Configure Java with `jenv` after installing the desired JDK on the new Mac.
