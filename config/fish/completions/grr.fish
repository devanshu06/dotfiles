
function __complete_grr
    set -lx COMP_LINE (commandline -cp)
    test -z (commandline -ct)
    and set COMP_LINE "$COMP_LINE "
    /opt/homebrew/bin/grr
end
complete -f -c grr -a "(__complete_grr)"

