# fish completion for k86-gui

complete -c k86-gui -f
complete -c k86-gui -l minimize -d 'Start hidden with an icon in the system tray'
complete -c k86-gui -l dry-run -d 'Use a simulated K86 (=v1 or =v2 picks the firmware)'
complete -c k86-gui -l read-only -d 'Never write to the keyboard'
complete -c k86-gui -l page -x -a 'keys fn lighting perkey macros screen settings' -d 'Page to show first'
complete -c k86-gui -l screenshot -r -F -d 'Save every page as PREFIX-NAME.png and exit'
complete -c k86-gui -l self-test -d 'Click through every page against a simulated keyboard'
complete -c k86-gui -l version -d 'Print the version'
complete -c k86-gui -s h -l help -d 'Show help'
