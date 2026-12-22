# Commands for checking the correctness of source code.

# Enable `no-cd`, otherwise these commands always run in this folder.
set no-cd

# Perform static code analysis checks.
all: rust shellscript docs

# Perform static analysis of Rust code.
rust:
    # Check if Rust code is correctly formatted.
    cargo fmt --check
    # Check if Clippy complains.
    cargo hack --feature-powerset clippy --no-deps --all-targets -- --deny warnings
    # Check if docs are correct.
    RUSTDOCFLAGS="-Dwarnings" cargo hack --feature-powerset doc --no-deps --document-private-items

alias rs := rust

# Perform static analysis of Shell scripts.
shellscript:
    # Check if shell scripts are correctly formatted.
    {{ git-ls }} '*.sh' | xargs -r -0 shfmt --indent 4 --diff
    # Check if Shell scripts are correct.
    {{ git-ls }} '*.sh' | xargs -r -0 shellcheck

alias sh := shellscript

# Perform static analysis of documentation files.
docs:
    # Check Markdown files.
    {{ git-ls }} '*.md' | xargs -r -0 markdownlint --config "$(git rev-parse --show-toplevel)"/.markdownlint.yml
    # Check prose in documentation.
    {{ git-ls }} | xargs -r -0 vale

# Lists files tracked by git.
git-ls := "git ls-files --cached --others --exclude-standard -z"
