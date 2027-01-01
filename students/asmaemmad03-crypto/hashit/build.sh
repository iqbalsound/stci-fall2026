#!/usr/bin/env bash
set -euo pipefail
V=${1:?usage: build.sh X.Y.Z}
rm -rf build dist
mkdir -p build/deb/DEBIAN build/deb/usr/bin dist
chmod 755 build/deb/DEBIAN
sed "s/@VERSION@/$V/" hashit.sh > build/hashit
install -m 755 build/hashit build/deb/usr/bin/hashit

cat > build/deb/DEBIAN/control <<CTL
Package: hashit
Version: $V
Architecture: all
Maintainer: asma emmad <asmaemmad03@gmail.com>
Description: Print SHA-256 hashes of files
CTL
dpkg-deb --root-owner-group --build build/deb \
  "dist/hashit_${V}_all.deb"

rpmbuild -bb packaging/hashit.spec \
  --define "_topdir $PWD/build/rpm" \
  --define "ver $V" --define "src $PWD/build"
cp build/rpm/RPMS/noarch/*.rpm dist/
(cd dist && sha256sum *.deb *.rpm > SHA256SUMS)
