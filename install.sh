#!/bin/sh
# Installs the latest DevOS in Applications, or updates the copy that is there.
#
#   curl -fsSL https://raw.githubusercontent.com/DanieleRiccelli/devos-releases/main/install.sh | sh
#
# It downloads the DMG of the latest release and checks its signature against the
# certificate every DevOS release is signed with. Nothing is replaced if the check fails,
# and it never asks for a password. Settings and sessions are not touched.
#
# DEVOS_INSTALL_DIR picks another folder; the default is /Applications.

set -eu

main() {
    repo="https://github.com/DanieleRiccelli/devos-releases"
    signed_by='certificate leaf = H"e8ecd1aff6f7c26b128e8b76b1ad8871193bd4c7"'
    folder=${DEVOS_INSTALL_DIR:-/Applications}
    app="$folder/DevOS.app"

    [ "$(uname -s)" = Darwin ] || fail "DevOS runs on macOS only."
    [ "$(sw_vers -productVersion | cut -d. -f1)" -ge 14 ] || fail "DevOS needs macOS 14 or later."
    [ -d "$folder" ] && [ -w "$folder" ] \
        || fail "You cannot write to $folder. Download the DMG instead: $repo/releases/latest"
    not_running

    latest=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$repo/releases/latest") \
        || fail "GitHub did not answer. Try again in a moment."
    version=${latest##*/v}
    case $version in
        '' | *[!0-9.]*) fail "The latest version could not be read from $latest" ;;
    esac

    work=$(mktemp -d)
    mounted=no
    trap clean EXIT
    trap 'exit 1' INT TERM

    say "Downloading DevOS $version"
    curl -fL --progress-bar -o "$work/DevOS.dmg" \
        "$repo/releases/download/v$version/DevOS-$version.dmg" || fail "The download failed."

    mkdir "$work/disk"
    hdiutil attach -quiet -nobrowse -readonly -mountpoint "$work/disk" "$work/DevOS.dmg" \
        || fail "The DMG could not be opened."
    mounted=yes

    # Copied next to its destination first, so the old app goes only when the new one is ready.
    fresh=$(mktemp -d "$folder/.devos-install.XXXXXX")
    ditto "$work/disk/DevOS.app" "$fresh/DevOS.app" || fail "DevOS could not be copied to $folder."

    say "Checking the signature"
    codesign --verify --deep --strict -R="$signed_by" "$fresh/DevOS.app" 2>/dev/null \
        || fail "This download is not signed by DevOS. Nothing was installed."

    not_running
    if [ -e "$app" ]; then mv "$app" "$fresh/previous.app"; fi
    if ! mv "$fresh/DevOS.app" "$app"; then
        if [ -e "$fresh/previous.app" ]; then mv "$fresh/previous.app" "$app"; fi
        fail "DevOS could not be moved to $folder."
    fi

    say "DevOS $version is in $folder"
}

say() { printf '==> %s\n' "$1"; }

fail() {
    printf 'error: %s\n' "$1" >&2
    exit 1
}

not_running() {
    if pgrep -f "^$app/Contents/MacOS/DevOS" >/dev/null 2>&1; then
        fail "DevOS is open. Quit it and run this again, or update from inside DevOS."
    fi
}

clean() {
    if [ "$mounted" = yes ]; then hdiutil detach -quiet "$work/disk" || true; fi
    rm -rf "$work"
    if [ -n "${fresh:-}" ]; then rm -rf "$fresh"; fi
}

main
