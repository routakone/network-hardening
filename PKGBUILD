# Maintainer: me

pkgname=network-hardening
# Taken from the checkout. With no pkgver() makepkg leaves this file alone
pkgver=$(git describe | sed 's/^v//;s/\([^-]*-g\)/r\1/;s/-/./g')
pkgrel=1
pkgdesc='Network hardening'
arch=('any')
depends=(
    nftables
    iptables-nft
)
makedepends=(
    git
)
license=('Apache-2.0')
url="https://github.com/routakone/network-hardening.git"
source=("$pkgname::git+file://$PWD#commit=$(git rev-parse HEAD)?signed")
validpgpkeys=(D47AF080A89B17BA083053B68DFE60B7327D52D6) # routakone
sha256sums=(SKIP)

package() {
  cd "$pkgname"

  # Warn about permissions if not correct
  mkdir -m700 "$pkgdir"/boot

  mkdir -p "$pkgdir"/usr/lib/sysctl.d
  install -m644 sysctls.conf "$pkgdir"/usr/lib/sysctl.d/80-network-hardening.conf

  mkdir -p "$pkgdir"/usr/lib/systemd/networkd.conf.d
  install -m644 networkd-privacy.conf "$pkgdir"/usr/lib/systemd/networkd.conf.d/80-network-hardening.conf

  mkdir -p "$pkgdir"/usr/lib/NetworkManager/conf.d
  install -m644 networkmanager.conf "$pkgdir"/usr/lib/NetworkManager/conf.d/80-network-hardening.conf

  mkdir -p "$pkgdir"/usr/lib/systemd/resolved.conf.d
  install -m644 resolved-dnssec.conf "$pkgdir"/usr/lib/systemd/resolved.conf.d/80-network-hardening.conf

  install -Dm644 -t "$pkgdir"/usr/lib/systemd/system network-hardening-check.service

  # Don't start the internet if the firewall fails. NetworkManager is covered
  # too in case it is installed next to networkd.
  local unit
  for unit in systemd-networkd NetworkManager; do
    mkdir -p "$pkgdir"/usr/lib/systemd/system/$unit.service.requires
    ln -s /usr/lib/systemd/system/nftables.service "$pkgdir"/usr/lib/systemd/system/$unit.service.requires
    ln -s /usr/lib/systemd/system/network-hardening-check.service "$pkgdir"/usr/lib/systemd/system/$unit.service.requires
  done

  mkdir -p "$pkgdir/usr/lib/$pkgname"
  install -D -m755 lib/* "$pkgdir/usr/lib/$pkgname/"

  mkdir -p "$pkgdir"/usr/bin
  install -D -m755 bin/* "$pkgdir"/usr/bin/

  install -d -m750 "$pkgdir"/etc/sudoers.d
  install -m600 sudoers.d/* "$pkgdir"/etc/sudoers.d/

  mkdir -p "$pkgdir"/etc/nftables
  install -m644 nftables.conf "$pkgdir"/etc/nftables/hardening.conf
}

# vim: filetype=PKGBUILD
