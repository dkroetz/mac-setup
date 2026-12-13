# zsh

Plain macOS `/bin/zsh` with Homebrew plugins. No Oh My Zsh.

## Install

```sh
brew bundle --file=Brewfile   # starship, zoxide, fzf, mise, zsh plugins, …

cp zsh/.zshenv ~/.zshenv
cp zsh/.zprofile ~/.zprofile
cp zsh/.zshrc ~/.zshrc
starship preset pure-preset -o ~/.config/starship.toml

# Secrets stay out of git — fill in locally only
cp zsh/.zshenv.local.example ~/.zshenv.local
chmod 600 ~/.zshenv.local
```

## Files

| File | Loaded by | Role |
|---|---|---|
| `.zshenv` | every zsh (scripts, GUI-launched tools, background services) | Sources `~/.zshenv.local`, adds unversioned `python`/`pip` at the end of `PATH` |
| `.zprofile` | login shells | `brew shellenv`, Docker Desktop CLI path |
| `.zshrc` | interactive shells | `EDITOR=nvim`, history, completions, aliases, mise, zoxide, fzf, starship, plugins |
| `.zshenv.local.example` | — | Names of the secrets/env vars `~/.zshenv.local` should define |

## Aliases

| Alias | Runs |
|---|---|
| `oc` | `opencode` |
| `vim` | `nvim` |
| `lg` | `lazygit` |
| `clip` | `pbcopy` |
| `ll` / `la` | `ls -lh` / `ls -lAh` |

`python` and `pip` aren't aliases: `.zshenv` puts Homebrew's unversioned symlinks
(`/opt/homebrew/opt/python/libexec/bin`) at the **end** of `PATH`, so they work in
scripts too and an active `.venv`, pdm, uv or mise environment still wins.

## Secrets (`~/.zshenv.local`)

- Never put API keys in `.zshrc` or this repo.
- Keep the file mode at `600`.
- Because `.zshenv` sources it, restart the OpenCode service after changing keys:
  `exec zsh -l && opencode service restart`.

## Compinit "insecure directories" warning

Homebrew sometimes leaves `/opt/homebrew/share` group-writable, and zsh then prompts on startup:

```sh
chmod go-w /opt/homebrew/share
rm -f ~/.zcompdump*
```

## Verify

```sh
echo $SHELL        # /bin/zsh
echo $EDITOR       # nvim
which python pip   # /opt/homebrew/opt/python/libexec/bin/…
zsh -c 'echo ${JIRA_API_TOKEN:+set}'   # set (non-interactive shells see secrets)
```
