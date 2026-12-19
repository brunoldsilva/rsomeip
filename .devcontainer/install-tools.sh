#!/usr/bin/env bash

# Bash Strict Mode.
set -euo pipefail
IFS=$'\n\t'

# Name of the script.
readonly SCRIPT="install-tools.sh"

# Processes arguments and executes commands.
function main {
    # Options passed to the script.
    local -A options=(
        # Whether to answer yes to all prompts.
        [yes]=""
    )

    # Parse commandline options.
    while [[ $# -gt 0 && "$1" = -* ]]; do
        case "$1" in
        -y | --yes)
            options[yes]=true
            ;;
        -h | --help)
            usage
            exit 0
            ;;
        --)
            shift
            break
            ;;
        *)
            echo "$SCRIPT: unknown option '$1'" >&2
            exit 1
            ;;
        esac
        shift
    done

    # Check for missing arguments.
    if [[ $# -eq 0 ]]; then
        usage
        echo "$SCRIPT: missing argument 'TOOLS'" >&2
        exit 1
    fi

    # Install the tools.
    while [[ $# -gt 0 ]]; do
        case "$1" in
        brew)
            install-brew
            ;;
        cargo)
            install-cargo
            ;;
        doc)
            install-doc
            ;;
        script)
            install-script
            ;;
        all)
            install-brew
            install-cargo
            install-doc
            install-script
            ;;
        *)
            echo "$SCRIPT: unknown dependency '$1'" >&2
            exit 1
            ;;
        esac
        shift
    done
}

# Prints script usage to standard output.
function usage {
    cat <<EOF
Installs the tools required to develop and test the packages in this project.

USAGE
    $SCRIPT <OPTIONS> <TOOLS>

TOOLS
    brew    Installs the Homebrew package manager
    cargo   Installs additional cargo commands
    doc     Installs documentation tools
    script  Installs scripting tools
    all     Installs all tools

OPTIONS
    -y --yes        Answer 'yes' to all prompts
    -h --help       Display this message

EXIT CODE
    0   Success
    1   Failure

EXAMPLES
    Install all tools.
    > ./$SCRIPT --yes all
EOF
}

# Installs the Homebrew package manager.
function install-brew {
    # Install Homebrew if necessary.
    if ! brew-bin; then
        curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh | NONINTERACTIVE="${options[yes]:+1}" /bin/bash
    fi
}

# Installs additional cargo commands.
function install-cargo {
    "$(brew-bin)" install ${options[yes]:+--yes} \
        cargo-deny \
        cargo-hack \
        cargo-llvm-cov \
        cargo-mutants \
        cargo-shear
}

# Installs documentation tools.
function install-doc {
    "$(brew-bin)" install ${options[yes]:+--yes} \
        markdownlint-cli \
        vale
}

# Installs scripting tools.
function install-script {
    "$(brew-bin)" install ${options[yes]:+--yes} \
        just \
        shellcheck \
        shfmt
}

# Returns the path to the Homebrew binary.
function brew-bin {
    PATH="${PATH}:/home/linuxbrew/.linuxbrew/bin" command -v brew
}

# Entry point into the script.
main "$@"
