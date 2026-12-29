function brew_outdated_req --description 'List or upgrade outdated formulae installed on request'
    argparse 'u/upgrade' -- $argv; or return

    set -l requested (brew list --installed-on-request)
    set -q requested[1]; or return 0

    if set -q _flag_upgrade
        set -l outdated (brew outdated --formula -q $requested)
        set -q outdated[1]; or return 0
        brew upgrade $outdated
    else
        brew outdated --formula $requested
    end
end
