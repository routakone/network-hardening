#!/bin/bash -p
set -eu

# WARNING: insecure path

/usr/bin/ip link set lo up
# NOTE assumes sudo has not cleared the env; see the Defaults line in
# /etc/sudoers.d/30-network-hardening
exec /usr/bin/setcuruser "$@"
