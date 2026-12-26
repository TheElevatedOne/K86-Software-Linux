# bash completion for k86-gui

_k86_gui() {
    local cur=${COMP_WORDS[COMP_CWORD]} prev=${COMP_WORDS[COMP_CWORD-1]}
    if [[ $prev == "=" && ${COMP_WORDS[COMP_CWORD-2]} == --dry-run ]]; then
        COMPREPLY=($(compgen -W "v1 v2" -- "$cur"))
        return
    fi
    if [[ $cur == "=" && $prev == --dry-run ]]; then
        COMPREPLY=(v1 v2)
        return
    fi
    case $prev in
        --page) COMPREPLY=($(compgen -W "keys fn lighting perkey macros screen settings" -- "$cur")); return ;;
        --screenshot)
            compopt -o filenames 2>/dev/null
            COMPREPLY=($(compgen -f -- "$cur"))
            return
            ;;
    esac
    COMPREPLY=($(compgen -W "--minimize --dry-run --read-only --page --screenshot --self-test --version --help" -- "$cur"))
}

complete -F _k86_gui k86-gui
