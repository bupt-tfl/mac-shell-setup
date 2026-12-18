# Mac shell setup

Copy this folder to the new Mac, install Homebrew from https://brew.sh, then run:

```zsh
cd mac-shell-setup
chmod +x install.sh
./install.sh
```

The script installs the listed Homebrew formulae and Oh My Zsh, backs up existing
`~/.zshrc` and `~/.bash_profile` files once, then installs portable zsh and Bash
configurations. It does not migrate credentials, Conda environments, Java
installations, or GUI applications.

## Optional tools

- The old Bash profile also initialized Anaconda using a machine-specific path.
  Install Miniforge/Miniconda separately if you still use Conda, then initialize it
  on the new Mac with that installation's `conda init` command.
- The `Brewfile` lists useful standalone command line tools. It omits libraries
  that Homebrew installed only as dependencies.
- Configure Java with `jenv` after installing the desired JDK on the new Mac.
