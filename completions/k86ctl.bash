# bash completion for k86ctl

_k86ctl() {
    local cur=${COMP_WORDS[COMP_CWORD]} prev=${COMP_WORDS[COMP_CWORD-1]}
    local value_opts="--device --brightness --speed --color --option --layer --os --slot --delay --repeat --interval --checksum --sleep --deep --bt --24g --deep-bt --deep-24g"
    local commands="list info profile light sidelight debounce sleep options keys actions keymap macro perkey screen sysinfo reset raw"
    local modes="off static breath neon wave ripple raindrop snake reactive converge sinewave kaleidoscope linewave custom laser circlewave dazzle raindown meteor reactiveoff music screencolor"
    local side_modes="off static breath neon wave snake"

    # --dry-run=v1: bash splits the word at "=".
    if [[ $prev == "=" && ${COMP_WORDS[COMP_CWORD-2]} == --dry-run ]]; then
        COMPREPLY=($(compgen -W "v1 v2" -- "$cur"))
        return
    fi
    if [[ $cur == "=" && $prev == --dry-run ]]; then
        COMPREPLY=(v1 v2)
        return
    fi

    case $prev in
        --device) COMPREPLY=($(compgen -W "$(compgen -G '/dev/hidraw*')" -- "$cur")); return ;;
        --os) COMPREPLY=($(compgen -W "win mac" -- "$cur")); return ;;
        --checksum) COMPREPLY=($(compgen -W "bit7 bit8 none" -- "$cur")); return ;;
        --layer) COMPREPLY=($(compgen -W "0 1 2" -- "$cur")); return ;;
        --slot) COMPREPLY=($(compgen -W "1 2 3 4 5" -- "$cur")); return ;;
        --brightness | --speed) COMPREPLY=($(compgen -W "0 1 2 3 4" -- "$cur")); return ;;
        --color | --option | --delay | --repeat | --interval | --sleep | --deep | --bt | --24g | --deep-bt | --deep-24g) return ;;
    esac

    # The command, its subcommand and the number of plain arguments typed so far.
    local i w cmd="" sub="" npos=0
    for ((i = 1; i < COMP_CWORD; i++)); do
        w=${COMP_WORDS[i]}
        case $w in
            =) ((i++)) ;;
            --*) [[ " $value_opts " == *" $w "* ]] && ((i++)) ;;
            *)
                if [[ -z $cmd ]]; then cmd=$w; elif [[ -z $sub ]]; then sub=$w; fi
                ((npos++))
                ;;
        esac
    done

    if [[ $cur == -* ]]; then
        local opts="--device --force --dry-run --yes --version --help"
        case "$cmd $sub" in
            "light set") opts+=" --brightness --speed --color --rainbow --option" ;;
            "sidelight set") opts+=" --brightness --speed --color --rainbow" ;;
            "sleep "*) opts+=" --sleep --deep --bt --24g --deep-bt --deep-24g" ;;
            "keymap "*) opts+=" --layer --fn --os" ;;
            "macro set") opts+=" --repeat" ;;
            "perkey anim") opts+=" --delay" ;;
            "perkey "*) opts+=" --layer" ;;
            "screen upload") opts+=" --slot --delay" ;;
            "sysinfo "*) opts+=" --interval --once" ;;
            "raw "*) opts+=" --checksum --read" ;;
        esac
        COMPREPLY=($(compgen -W "$opts" -- "$cur"))
        return
    fi

    if [[ -z $cmd ]]; then
        COMPREPLY=($(compgen -W "$commands" -- "$cur"))
        return
    fi
    if [[ -z $sub ]]; then
        case $cmd in
            light | sidelight) COMPREPLY=($(compgen -W "modes set" -- "$cur")) ;;
            keymap) COMPREPLY=($(compgen -W "show set reset export import" -- "$cur")) ;;
            macro) COMPREPLY=($(compgen -W "show set clear" -- "$cur")) ;;
            perkey) COMPREPLY=($(compgen -W "show set fill anim" -- "$cur")) ;;
            screen) COMPREPLY=($(compgen -W "upload clock language erase" -- "$cur")) ;;
            profile) COMPREPLY=($(compgen -W "0 1 2" -- "$cur")) ;;
        esac
        return
    fi
    case "$cmd $sub" in
        "light set") ((npos == 2)) && COMPREPLY=($(compgen -W "$modes" -- "$cur")) ;;
        "sidelight set") ((npos == 2)) && COMPREPLY=($(compgen -W "$side_modes" -- "$cur")) ;;
        "screen language") ((npos == 2)) && COMPREPLY=($(compgen -W "0 1" -- "$cur")) ;;
        "keymap export" | "keymap import" | "screen upload" | "perkey anim")
            compopt -o filenames 2>/dev/null
            COMPREPLY=($(compgen -f -- "$cur"))
            ;;
    esac
}

complete -F _k86ctl k86ctl
