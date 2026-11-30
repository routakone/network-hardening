Network hardening configs

# Install

Copy aur/PKGBUILD to repo root dir.

```
makepkg --install --syncdeps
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
