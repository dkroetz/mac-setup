# mac-setup

Configs and setup notes for my Apple silicon Mac. Copy what you need; nothing here runs automatically.

## Setup order

### 1. Homebrew packages
```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew bundle --file=Brewfile
```
Apps from vendor sites, the App Store or Company Portal are listed at the bottom of the [`Brewfile`](Brewfile).

### 2. macOS settings
```sh
./macos/defaults.sh
```
Covers Finder, Dock, Mission Control, the menu bar and screenshots. The settings that need the
System Settings app or `sudo` (Reduce Motion, display sleep, sidebar, keyboard shortcuts, …) are
in [`system_settings/`](system_settings/).

### 3. Shell
zsh + starship (`pure-preset`), zoxide, fzf, mise. Details: [`zsh/README.md`](zsh/README.md).
```sh
cp zsh/.zshenv zsh/.zprofile zsh/.zshrc ~/
starship preset pure-preset -o ~/.config/starship.toml
cp zsh/.zshenv.local.example ~/.zshenv.local && chmod 600 ~/.zshenv.local   # then fill in
```

### 4. Git & GitHub
```sh
cp git/.gitconfig ~/.gitconfig
git config --global user.signingkey <KEY_ID>   # gpg --list-secret-keys --keyid-format LONG
gh auth login && gh auth setup-git
```

### 5. App configs

| Tool | Repo path | Destination |
|---|---|---|
| [Ghostty](https://ghostty.org/) | `ghostty/config.ghostty` | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` |
| Ghostty shaders | `ghostty/shaders/` | `~/.config/ghostty/shaders/` |
| [OpenCode](https://opencode.ai/) | `opencode/` | `~/.config/opencode/` (see below) |
| [herdr](https://herdr.dev/) | `herdr/config.toml` | `~/.config/herdr/config.toml` |
| [Neovim](https://www.lazyvim.org/) (LazyVim) | `neovim/` | `~/.config/nvim/` |
| [Lazygit](https://github.com/jesseduffield/lazygit) | `lazygit/config.yml` | `~/Library/Application Support/lazygit/config.yml` |
| [btop](https://github.com/aristocratos/btop) | `btop/btop.conf` | `~/.config/btop/btop.conf` |
| [mise](https://mise.jdx.dev/) | `mise/config.toml` | `~/.config/mise/config.toml` |
| [Zed](https://zed.dev/) | `zed/settings.json`, `zed/keymap.json` | `~/.config/zed/` |
| [VS Code](https://code.visualstudio.com/) | `vscode/settings.json`, `vscode/keybindings.json` | `~/Library/Application Support/Code/User/` |
| [Raycast](https://raycast.com/) | `raycast/Raycast_settings.rayconfig` | Raycast → Settings → Advanced → Import |
| [eqMac](https://eqmac.app/) | `eqmac/DT770 PRO X.txt` | Recreate as an Advanced EQ preset |

```sh
mkdir -p ~/.config/{ghostty,herdr,btop,mise,zed,nvim} "$HOME/Library/Application Support/com.mitchellh.ghostty"
cp ghostty/config.ghostty "$HOME/Library/Application Support/com.mitchellh.ghostty/"
cp -R ghostty/shaders ~/.config/ghostty/
cp herdr/config.toml ~/.config/herdr/
cp -R neovim/. ~/.config/nvim/
cp btop/btop.conf ~/.config/btop/
cp mise/config.toml ~/.config/mise/
cp zed/settings.json zed/keymap.json ~/.config/zed/
```

VS Code: to get the `code` CLI, run
`ln -sf "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" ~/.local/bin/code`.

#### OpenCode
```sh
mkdir -p ~/.config/opencode
cp -R opencode/. ~/.config/opencode/
opencode mcp list
```
- The Jira URL, Azure Foundry endpoint and Databricks URL come from `~/.zshenv.local`
  (`JIRA_URL`, `AZURE_FOUNDRY_BASE_URL`, `DATABRICKS_MCP_URL`), so no work endpoints are in this repo.
- Only `browse` and `jira` are enabled. Turn the others on with `/mcps`.
- The Jira MCP needs `uv` (`uvx mcp-atlassian`). It's in the Brewfile.
- `service.json` (service password) is machine-local and git-ignored.

## Troubleshooting

### Ghostty text looks blurry on external monitors
On non-Retina (1x) screens, use a slightly larger font and thicker strokes. These are already in `config.ghostty`:
```
font-size = 14
font-thicken = true
font-thicken-strength = 180
alpha-blending = linear-corrected
```

### Azure Storage Explorer: "authentication library … .NET 10"
```sh
brew install --cask dotnet-runtime
```

### Akko keyboard: `<` and `^` are swapped
```sh
sudo plutil -convert xml1 /Library/Preferences/com.apple.keyboardtype.plist
```
Then edit `/Library/Preferences/com.apple.keyboardtype.plist` and change keyboard type `43` to `41` (or the other way round).
