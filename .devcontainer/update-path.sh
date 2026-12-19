# shellcheck shell=sh
path_prepend() {
    case ":${PATH}:" in
    *:"$1":*) ;;
    *) PATH="$1${PATH:+":$PATH"}" ;;
    esac
}
path_prepend /home/linuxbrew/.linuxbrew/sbin
path_prepend /home/linuxbrew/.linuxbrew/bin
path_prepend /home/vscode/.cargo/bin
export PATH
