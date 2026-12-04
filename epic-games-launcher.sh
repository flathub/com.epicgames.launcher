#!/bin/bash
# Starts the Epic Games Launcher (/app/bin/egl-bin) with the umu hook watching
# its Proton runtimes, so Windows games run through umu-run with UMU-Proton
# instead of the launcher's pinned GE-Proton. The hook also installs the
# bundled umu-launcher zipapp for this user and puts stub runtimes in place,
# so the launcher does not download its GE-Proton.
#
# Settings (e.g. flatpak override --user --env=NAME=value com.epicgames.launcher):
#   PROTONPATH=...        Proton for umu: a build name (GE-Proton11-16, the
#                         -x86_64 suffix is optional) is looked up in the
#                         usual Proton folders; anything else (a umu keyword
#                         or a path) is passed to umu-run as given
#   EGL_PROTON_PIN=...    UMU-Proton/GE-Proton release for umu (default
#                         @EGL_DEFAULT_PIN@), downloaded if missing
#   EGL_UMU_DISABLE=1     use the launcher's own GE-Proton instead
#
# umu keeps its Steam Linux Runtime (umu/) and the Proton builds it uses
# (Steam/compatibilitytools.d/, where UMU-Proton is downloaded to) next to
# the launcher's own Proton runtimes, inside the app's data folder:
# ~/.var/app/com.epicgames.launcher/data/com.epicgames.eglv2/compat/umu
# No access to the host's folders is needed. To use Proton builds installed
# on the host, give the app read access to their folder, e.g.
#   flatpak override --user --filesystem=xdg-data/Steam/compatibilitytools.d:ro com.epicgames.launcher
# and set PROTONPATH to the build's name.
export UMU_FOLDERS_PATH=${UMU_FOLDERS_PATH:-${XDG_DATA_HOME:-$HOME/.local/share}/com.epicgames.eglv2/compat/umu}
mkdir -p "$UMU_FOLDERS_PATH"

# argv[0] stays EpicGamesLauncher so the window class matches the desktop
# entry.
/app/libexec/epic-games-launcher/umu-proton-hook --watch $$ </dev/null >/dev/null 2>&1 &
exec -a EpicGamesLauncher /app/bin/egl-bin "$@"
