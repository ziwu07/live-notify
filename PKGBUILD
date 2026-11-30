# Maintainer: ziwu07 <76572511+ziwu07@users.noreply.github.com>

pkgname=live-notify
pkgver=0.1.0
pkgrel=1
pkgdesc="Holodex desktop notification daemon"
arch=('x86_64')
url="https://github.com/ziwu07/live-notify/"
license=('NONE')
depends=('glibc' 'libcurl.so' 'systemd-libs')
source=(
  "build.sh"
  "common-config.h"
  "common.h"
  "jsmn.h"
  "live-notify.c"
  "live-notify-config-apply.c"
  "live-notify-config-setup.c"
  "live-notify.service"
  "session-restore.h"
  "xdg-base-directory.h"
)
sha256sums=('SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP' 'SKIP')

build() {
  sh build.sh
}

package() {
  install -Dm0755 "$pkgname" "$pkgdir/usr/bin/$pkgname"
  install -Dm0755 "$pkgname-config-apply" "$pkgdir/usr/bin/$pkgname-config-apply"
  install -Dm0755 "$pkgname-config-setup" "$pkgdir/usr/bin/$pkgname-config-setup"
  install -Dm0644 "${pkgname}.service" "$pkgdir/usr/lib/systemd/user/${pkgname}.service"
}
