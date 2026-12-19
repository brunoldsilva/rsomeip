#!/usr/bin/env bash

# Bash Strict Mode.
set -euo pipefail
IFS=$'\n\t'

# Name of the script.
readonly SCRIPT="install-deps.sh"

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
        echo "$SCRIPT: missing argument 'DEPENDENCIES'" >&2
        exit 1
    fi

    # Install the dependencies.
    while [[ $# -gt 0 ]]; do
        case "$1" in
        llvm)
            install-llvm
            ;;
        rust)
            install-rust
            ;;
        all)
            install-llvm
            install-rust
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
Installs the dependencies required to build and run the packages in this project.

USAGE
    $SCRIPT <OPTIONS> <DEPENDENCIES>

DEPENDENCIES
    llvm    LLVM toolchain
    rust    Rust toolchain
    all     Installs all dependencies

OPTIONS
    -y --yes        Answer 'yes' to all prompts
    -h --help       Display this message

ENVIRONMENT
    RUSTUP_HOME     Path to the rustup root folder
    CARGO_HOME      Path to the cargo cache

EXIT CODE
    0   Success
    1   Failure

EXAMPLES
    Install all dependencies.
    > ./$SCRIPT --yes all

    Install 'rust' dependency on a specific path.
    > RUSTUP_HOME=/opt/rustup CARGO_HOME=/opt/cargo ./$SCRIPT rust
EOF
}

# Installs the LLVM toolchain.
function install-llvm {
    echo "$SCRIPT: install-llvm: not implemented"
}

# Installs the Rust toolchain.
function install-rust {
    # Install rustup if necessary.
    if ! rustup-bin; then
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- ${options[yes]:+-y}
    fi

    # Install the toolchains.
    "$(rustup-bin)" toolchain install --profile default stable 1.85

    # Install a `no_std` target.
    "$(rustup-bin)" target install thumbv7m-none-eabi
}

# Returns the path to the rustup binary.
function rustup-bin {
    PATH="${PATH}:${CARGO_HOME:-${HOME}/.cargo}/bin" command -v rustup
}

# Entry point into the script.
main "$@"
