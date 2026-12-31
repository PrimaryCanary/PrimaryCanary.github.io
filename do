#!/usr/bin/env sh

main() {
    if [ $# -ge 1 ]; then
        for cmd in "$@"; do
            case "$cmd" in
                'update-submodules' | 'upsub') #/# Update submodules
                    git submodule update --remote --merge
                    ;;
                'help') #/# Show this help message
                    usage
                    ;;
                *)
                    error "Unknown argument: $1"
                    usage
                    ;;
            esac
        done
    else
        usage
    fi

    exit 0
}

usage() {
    echo "Repository command runner"
    echo ""
    echo "Usage: do [cmds]"

    sed -n "s|^\W* '\(.*\)') #/# \(.*\)|  \1: \2|p" "$0" | column --table --separator ':'
}

error() {
    echo "$1" >&2
    if [ "$2" ]; then
        exit "$2"
    fi
}

main "$@"