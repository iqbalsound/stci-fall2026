#!/usr/bin/env bash
set -euo pipefail
printf 'abc' > sample.txt
got=$(bash hashit.sh sample.txt | cut -d' ' -f1)
want=ba7816bf8f01cfea414140de5dae2223
want+=b00361a396177a9cb410ff61f20015ad
rm sample.txt
[ "$got" = "$want" ] && echo PASS || { echo FAIL; exit 1; }
