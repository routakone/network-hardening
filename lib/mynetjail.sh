#!/bin/bash -p
set -eu

# WARNING: insecure path

/usr/bin/ip link set lo up
# NOTE assume sudo has not cleared the env
# recomended: Defaults!/usr/bin/mynetjail !env_reset, !secure_path, !requiretty, closefrom_override, !use_pty
exec /usr/bin/setcuruser "$@"
