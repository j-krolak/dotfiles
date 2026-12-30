if set -q SSH_CONNECTION
    set -gx EDITOR vim
else
    set -gx EDITOR nvim
end
set -gx MANPAGER 'nvim +Man!'

# Qemu
set -gx SDL_VIDEODRIVER wayland

# Android sdk
set -gx ANDROID_HOME $HOME/Android/Sdk

# ROCM
set -gx ROCM_PATH /opt/rocm
set -gx HSA_OVERRIDE_GFX_VERSION 11.0.0

# pnpm
set -gx PNPM_HOME $HOME/.local/share/pnpm

# fish_add_path skips directories that don't exist and never duplicates entries.
fish_add_path -g /usr/local/bin $HOME/.local/bin
fish_add_path -g $HOME/.cargo/bin $HOME/.bend/bin $BUN_INSTALL/bin $PNPM_HOME
fish_add_path -ga $HOME/.npm-global/bin $PNPM_HOME/bin $HOME/MATLAB25/bin $HOME/.dotnet/tools

# TTY1 login starts Hyprland
if status is-login
    if test -z "$WAYLAND_DISPLAY"; and test "$XDG_VTNR" = 1
        exec start-hyprland
    end
end

if status is-interactive
    set -g fish_greeting

    alias gcc "gcc -Wall -Wextra -Wpedantic"
    alias remove-orphans "sudo pacman -Qdtq | sudo pacman -Rns -"
    alias governor "cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"

    alias v nvim

    
    alias g git
    alias ga "git add"
    alias gc "git commit -m"
    alias gs "git status"
    alias gl "git log"
    alias gd "git diff"
    alias ll "ls -lA"
    alias dc "docker compose"
    alias logout "hyprctl dispatch 'hl.dsp.exit()'"


    starship init fish | source

    zoxide init fish | source
    fnm env --use-on-cd --shell fish | source

    test -f /opt/miniconda3/etc/fish/conf.d/conda.fish; and source /opt/miniconda3/etc/fish/conf.d/conda.fish
end
