Network hardening configs

# Tools

Members of the `users` group can run these without a password:

- `nj <command>` runs the command in a new network namespace that has only the
  loopback interface.
- `an <command>` runs the command in the host's network namespace, for use
  inside `nj`.

`nj` is a default, not a sandbox: the program it starts can get the network
back by calling `an` itself.

# Install

Copy aur/PKGBUILD to repo root dir.

```
makepkg --install --syncdeps
```

The network is not started unless network-hardening-check passes. It expects
the input chain of the `inet filter` table to have policy drop, as in the
stock /etc/nftables.conf, and systemd-resolved with /etc/resolv.conf linked to
its stub:

```
systemctl enable systemd-resolved.service
ln -sf ../run/systemd/resolve/stub-resolv.conf /etc/resolv.conf
```

Afterwards you should configure /etc/nftables.conf and enable nftables.service.
Make sure the following is in your nftables conf:
```
define inet_iface = <name>
include "/etc/nftables/*"
```
Put the include after the `inet filter` table: the package inserts a rule into
its input chain that lets DHCPv6 replies through.

The network services require nftables.service, which runs again each time one
of them is restarted. So:

- /etc/nftables.conf must recreate the `inet filter` table on every load, as
  the stock `destroy table inet filter` does. Otherwise the DHCPv6 rule is
  inserted again on each run.
- An error in /etc/nftables.conf keeps the network down after the next restart
  of systemd-networkd or NetworkManager. Check changes first with
  `nft -c -f /etc/nftables.conf`.
