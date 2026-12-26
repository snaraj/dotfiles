# CONFIG ROOT DIR LOCATION
export CONFIG_DIR=$HOME/.config

# change default starship config location
export STARSHIP_CONFIG=$CONFIG_DIR/starship/starship.toml

# wallpaper library for the theme CLI — searched recursively, all subfolders
export THEME_WALLPAPER_DIR=$CONFIG_DIR/wallpapers

# text contrast
export THEME_CONTRAST=7

# Machine-only settings that stay out of this public repository live in
# zsh/local.zsh (gitignored), sourced here when present.
[[ -r $CONFIG_DIR/zsh/local.zsh ]] && source $CONFIG_DIR/zsh/local.zsh

# Firefox CSS config file. The profile directory name is per machine, so it
# comes from FIREFOX_PROFILE in zsh/local.zsh. Otherwise keep any inherited value.
if [[ -n ${FIREFOX_PROFILE:-} ]]; then
    export FIREFOX_USER_CHROME="$HOME/Library/Application Support/Firefox/Profiles/$FIREFOX_PROFILE/chrome"
fi

# kitty reads this env var to locate its config directory
export KITTY_CONFIG_DIRECTORY=$CONFIG_DIR/kitty

# Use an absolute state directory outside the checkout. If neither the new
# location nor a one-time move is usable, keep the old path for this shell.
() {
    local old=$CONFIG_DIR/zsh/.zsh_history
    local dir=${XDG_STATE_HOME:-$HOME/.local/state}/zsh
    if [[ $dir != /* || ${dir:P} == "${CONFIG_DIR:P}"(|/*) ]]; then
        dir=$HOME/.local/state/zsh
    fi
    local new=$dir/history
    if [[ ${dir:P} != "${CONFIG_DIR:P}"(|/*) && ! -L $new ]] &&
       { [[ -d $dir ]] || command mkdir -p -m 700 -- $dir 2>/dev/null } &&
       [[ -w $dir && -x $dir ]]; then
        if [[ ! -e $new && -f $old && ! -L $old && -r $old && -w $old ]]; then
            command mv -n -- $old $new 2>/dev/null
        fi
        if [[ ( -f $new && -r $new && -w $new ) ||
              ( ! -e $new && ! -e $old && ! -L $old ) ]]; then
            HISTFILE=$new
            return
        fi
    fi
    HISTFILE=$old
    print -ru2 -- "zsh: cannot use $new; history stays in $old this session"
}
export HISTFILE
export HISTSIZE=100000
export SAVEHIST=100000
