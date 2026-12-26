# fish completion for k86ctl

set -l commands list info profile light sidelight debounce sleep options keys actions keymap macro perkey screen sysinfo reset raw
set -l modes off static breath neon wave ripple raindrop snake reactive converge sinewave kaleidoscope linewave custom laser circlewave dazzle raindown meteor reactiveoff music screencolor

complete -c k86ctl -f

# Global options
complete -c k86ctl -l device -r -F -d 'hidraw node to use'
complete -c k86ctl -l force -d 'Skip the firmware id check'
complete -c k86ctl -l dry-run -d 'Do not touch hardware (=v1 or =v2 picks the firmware)'
complete -c k86ctl -l yes -d 'Do not ask for confirmation'
complete -c k86ctl -l version -d 'Print the version'
complete -c k86ctl -s h -l help -d 'Show help'

# Commands
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a list -d 'List detected keyboards'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a info -d 'Firmware id, versions and settings'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a profile -d 'Show or select the active profile'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a light -d 'Backlight effect'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a sidelight -d 'Side light effect'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a debounce -d 'Show or set the debounce time'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a sleep -d 'Show or set the sleep timers'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a options -d 'Show or change option flags'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a keys -d 'List the key slots'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a actions -d 'List the key action syntax'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a keymap -d 'Show or change key assignments'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a macro -d 'Show or change macros'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a perkey -d 'Per-key colours'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a screen -d 'LCD image, clock and language'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a sysinfo -d 'Stream system stats to the screen'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a reset -d 'Factory reset'
complete -c k86ctl -n "not __fish_seen_subcommand_from $commands" -a raw -d 'Send a raw command'

# profile
complete -c k86ctl -n "__fish_seen_subcommand_from profile" -a '0 1 2'

# light / sidelight
complete -c k86ctl -n "__fish_seen_subcommand_from light sidelight; and not __fish_seen_subcommand_from modes set" -a modes -d 'List the effects'
complete -c k86ctl -n "__fish_seen_subcommand_from light sidelight; and not __fish_seen_subcommand_from modes set" -a set -d 'Select an effect'
complete -c k86ctl -n "__fish_seen_subcommand_from light; and __fish_seen_subcommand_from set; and not __fish_seen_subcommand_from $modes" -a "$modes"
complete -c k86ctl -n "__fish_seen_subcommand_from sidelight; and __fish_seen_subcommand_from set; and not __fish_seen_subcommand_from $modes" -a 'off static breath neon wave snake'
complete -c k86ctl -n "__fish_seen_subcommand_from light sidelight" -l brightness -x -a '0 1 2 3 4' -d 'Brightness'
complete -c k86ctl -n "__fish_seen_subcommand_from light sidelight" -l speed -x -a '0 1 2 3 4' -d 'Speed'
complete -c k86ctl -n "__fish_seen_subcommand_from light sidelight" -l color -x -d 'Colour, RRGGBB'
complete -c k86ctl -n "__fish_seen_subcommand_from light sidelight" -l rainbow -d 'Multi-colour'
complete -c k86ctl -n "__fish_seen_subcommand_from light" -l option -x -d 'Direction or pattern'

# sleep
complete -c k86ctl -n "__fish_seen_subcommand_from sleep" -l sleep -x -d 'Sleep after, both radios (s)'
complete -c k86ctl -n "__fish_seen_subcommand_from sleep" -l deep -x -d 'Deep sleep after, both radios (s)'
complete -c k86ctl -n "__fish_seen_subcommand_from sleep" -l bt -x -d 'Sleep after, Bluetooth (s)'
complete -c k86ctl -n "__fish_seen_subcommand_from sleep" -l 24g -x -d 'Sleep after, 2.4 GHz (s)'
complete -c k86ctl -n "__fish_seen_subcommand_from sleep" -l deep-bt -x -d 'Deep sleep after, Bluetooth (s)'
complete -c k86ctl -n "__fish_seen_subcommand_from sleep" -l deep-24g -x -d 'Deep sleep after, 2.4 GHz (s)'

# keymap
complete -c k86ctl -n "__fish_seen_subcommand_from keymap; and not __fish_seen_subcommand_from show set reset export import" -a 'show set reset export import'
complete -c k86ctl -n "__fish_seen_subcommand_from keymap; and __fish_seen_subcommand_from export import" -F
complete -c k86ctl -n "__fish_seen_subcommand_from keymap" -l layer -x -a '0 1 2' -d 'Profile (default: the active one)'
complete -c k86ctl -n "__fish_seen_subcommand_from keymap" -l fn -d 'The Fn layer'
complete -c k86ctl -n "__fish_seen_subcommand_from keymap" -l os -x -a 'win mac' -d 'Fn layer variant'

# macro
complete -c k86ctl -n "__fish_seen_subcommand_from macro; and not __fish_seen_subcommand_from show set clear" -a 'show set clear'
complete -c k86ctl -n "__fish_seen_subcommand_from macro" -l repeat -x -d 'Repeat count'

# perkey
complete -c k86ctl -n "__fish_seen_subcommand_from perkey; and not __fish_seen_subcommand_from show set fill anim" -a 'show set fill anim'
complete -c k86ctl -n "__fish_seen_subcommand_from perkey; and __fish_seen_subcommand_from anim" -F
complete -c k86ctl -n "__fish_seen_subcommand_from perkey" -l layer -x -a '0 1 2 3 4' -d 'Pattern'
complete -c k86ctl -n "__fish_seen_subcommand_from perkey" -l delay -x -d 'Animation frame delay'

# screen
complete -c k86ctl -n "__fish_seen_subcommand_from screen; and not __fish_seen_subcommand_from upload clock language erase" -a 'upload clock language erase'
complete -c k86ctl -n "__fish_seen_subcommand_from screen; and __fish_seen_subcommand_from upload" -F
complete -c k86ctl -n "__fish_seen_subcommand_from screen" -l slot -x -a '1 2 3 4 5' -d 'Still image slot'
complete -c k86ctl -n "__fish_seen_subcommand_from screen" -l delay -x -d 'GIF frame delay (ms)'

# sysinfo
complete -c k86ctl -n "__fish_seen_subcommand_from sysinfo" -l interval -x -d 'Seconds between updates'
complete -c k86ctl -n "__fish_seen_subcommand_from sysinfo" -l once -d 'Send once'

# raw
complete -c k86ctl -n "__fish_seen_subcommand_from raw" -l checksum -x -a 'bit7 bit8 none' -d 'Checksum type'
complete -c k86ctl -n "__fish_seen_subcommand_from raw" -l read -d 'Read the answer'
