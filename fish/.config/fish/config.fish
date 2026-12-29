if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Clears fish greeting message. I could eventually add quotes or other messages here?
set fish_greeting ""

if not set -q IN_NIX_SHELL
    set -gx PATH /opt/homebrew/bin /opt/homebrew/sbin $PATH
    set -gx PATH ~/.cargo/bin $PATH
end

set -gx EDITOR vi

function tab-or-accept
    commandline -f accept-autosuggestion
    if test (commandline) = (commandline -b)
        commandline -f complete
    end
end

#bind \t tab-or-accept

abbr -a jekyll "bundle exec jekyll"
abbr -a kat "kitty +kitten icat"
abbr -a vi nvim # muscle memory /shrug
abbr -a vim nvim

abbr -a uvs "source .venv/bin/activate.fish" # im so tired

abbr -a ls eza # at least temporarily?
abbr -a la "eza -a"
abbr -a ll "eza -l"
abbr -a lt "eza -T --git-ignore"

abbr -a lg lazygit

abbr -a br "bun run"
abbr -a nr "npm run"

abbr -a z zellij
abbr -a za "zellij attach"

abbr -a jjdifit "jj diff -r @ --git | npx difit"

zoxide init fish --cmd cd | source

# Override the internal cd helper used by zoxide
function __zoxide_cd
    set -l start $PWD
    __zoxide_cd_internal $argv; or return

    # Don't drill after `cd -` or when moving to an ancestor, which would undo the move
    test "$argv" = -; and return
    set -l here (string escape --style=regex -- (string trim -r -c / -- $PWD))
    string match -qr -- "^$here(/|\$)" $start; and return

    # Drill down while the current directory has no files and exactly 1 subdirectory
    while true
        set -l entries (command ls -A)
        if test (count $entries) -eq 1 -a -d "$entries[1]"
            builtin cd -- "$entries[1]"; or break
        else
            break
        end
    end
end

set -gx PATH /usr/local/mysql/bin $PATH
set -gx PATH /Applications/Obsidian.app/Contents/MacOS/ $PATH

export PATH="$HOME/.local/bin:$PATH"

pay-respects fish --alias | source

# Added by apps:

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# >>> coursier install directory >>>
set -gx PATH "$PATH:$HOME/Library/Application Support/Coursier/bin"
# <<< coursier install directory <<<

# Added by Antigravity CLI installer
set -gx PATH "$HOME/.local/bin" $PATH

# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
test -r "$HOME/.opam/opam-init/init.fish" && source "$HOME/.opam/opam-init/init.fish" >/dev/null 2>/dev/null; or true
# END opam configuration

# Added by `rbenv init` on Mon May 19 12:01:22 PDT 2025
status --is-interactive; and rbenv init - --no-rehash fish | source

set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME
set -gx PATH $HOME/.cabal/bin $PATH $HOME/.ghcup/bin # ghcup-env

export PATH="$HOME/.blood/bin:$PATH" # blood

direnv hook fish | source
