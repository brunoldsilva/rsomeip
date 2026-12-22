# Configure a Rust development environment.

# Based on the current Debian stable.
# More info: <https://github.com/devcontainers/templates/tree/main/src/debian>
FROM mcr.microsoft.com/devcontainers/base:trixie

USER vscode

# Install dependencies required to build and run the projects.
COPY ./install-deps.sh /tmp/install-deps.sh
RUN /tmp/install-deps.sh --yes all

# Install tools required to develop and test the projects.
COPY ./install-tools.sh /tmp/install-tools.sh
RUN /tmp/install-tools.sh --yes all

USER root

# Update the environment with the correct paths.
ENV CARGO_HOME=/home/vscode/.cargo
ENV RUSTUP_HOME=/home/vscode/.rustup
ENV PATH="${CARGO_HOME}/bin:/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:${PATH}"
COPY ./update-path.sh /etc/profile.d/10.update-path.sh
