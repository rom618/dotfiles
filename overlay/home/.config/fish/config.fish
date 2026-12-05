# Commands to run in interactive sessions can go here
if status is-interactive
    # No greeting
    set fish_greeting

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end
    
    # Colors
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # share:begin fish-aliases
    # Aliases, kept sorted alphabetically
    # share:else
    #     # Aliases
    #     # kitty doesn't clear properly so we need to do this weird printing
    #     alias clear "printf '\033[2J\033[3J\033[1;1H'"
    # share:end
    # share:begin ai-sidebar-extras
    alias aiconfig="python3 ~/.config/hypr/custom/scripts/ai-config.py"
    # share:end
    # share:begin fish-aliases
    # kitty doesn't clear properly so we need to do this weird printing;
    # celar/claer are deliberate typo-catches for clear, not deprecated
    # share:end
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    # share:begin fish-aliases
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    # share:end
    # share:begin nvim-vim
    alias fishrc="nv ~/.config/fish/config.fish"
    alias keybinds="nv ~/.config/hypr/custom/keybinds.lua"
    # share:end
    # share:begin fish-aliases
    alias ll='lsl'
    alias lla='lsl -a'
    function ls --description "eza listing that fills columns top to bottom, LS_ROWS (default 10) rows high before starting the next column"
        set -l base eza --follow-symlinks --no-quotes
        if not isatty stdout; or string match -qr -- '^-([^-]*[lT1xG]|-(long|tree|oneline|across|grid))' $argv
            $base --icons=auto $argv
            return
        end
        set -l items ($base -1 --color=always --icons=always $argv)
        set -l st $pipestatus[1]
        set -l n (count $items)
        set -l maxrows 10
        set -q LS_ROWS; and set maxrows $LS_ROWS
        if test $n -le $maxrows; or contains -- '' $items
            test $n -gt 0; and printf '%s\n' $items
            return $st
        end
        set -l widths (string length --visible -- $items)
        set -l widest (math max (string join ' ' $widths | string replace -a ' ' ,))
        set -l fit (math "max(1, floor(($COLUMNS + 2) / ($widest + 2)))")
        set -l rows (math "max($maxrows, ceil($n / $fit))")
        set -l cols (math "ceil($n / $rows)")
        set -l colw
        for c in (seq $cols)
            set -l first (math "($c - 1) * $rows + 1")
            set -l last (math "min($n, $c * $rows)")
            set -a colw (math max (string join , $widths[$first..$last]))
        end
        for r in (seq $rows)
            set -l line ''
            for c in (seq $cols)
                set -l i (math "($c - 1) * $rows + $r")
                test $i -gt $n; and break
                set line "$line$items[$i]"
                set -l next (math "$i + $rows")
                if test $c -lt $cols; and test $next -le $n
                    set line "$line"(string repeat -n (math "$colw[$c] - $widths[$i] + 2") ' ')
                end
            end
            printf '%s\n' $line
        end
        return $st
    end
    alias lsa='ls -a'
    alias lsl='eza --icons=auto --long --header --group -M'
    # share:end
    # share:begin nvim-vim
    alias nv="nvim"
    # share:end
    alias pamcan pacman
    alias q 'qs -c ii'
    # share:begin fish-aliases
    alias reload="exec fish"
    alias renametab="kitten @ set-window-title --"
    alias rot13="tr 'A-Za-z' 'N-ZA-Mn-za-m'"
    alias tree='eza --icons=auto --tree --level=3 --follow-symlinks --no-quotes'
    # if test "$TERM" != "linux"
    #     alias ls 'eza --icons=auto'
    # end
    # share:else
    #     if test "$TERM" != "linux"
    #         alias ls 'eza --icons=auto'
    #     end
    # share:end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end
end
# share:begin fish-aliases

# Created by `pipx` on 2026-07-01 19:12:24
# share:end
# share:begin nvim-vim
set -x SUDO_EDITOR nvim
# share:end
# share:begin fish-aliases
fish_add_path $HOME/.local/bin
# share:end
test -d $HOME/.pi/agent/bin; and fish_add_path $HOME/.pi/agent/bin
