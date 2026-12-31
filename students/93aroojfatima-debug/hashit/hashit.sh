#!/usr/bin/env bash
set -euo pipefail
VERSION="@VERSION@"
case "${1:-}" in
  -v|--version) echo "hashit $VERSION" ;;
  ""|-h|--help) echo "usage: hashit [-c CHECKFILE] FILE [FILE...]" ;;
  -c|--check) sha256sum -c "$2" ;;
  *) sha256sum -- "$@" ;;
esac
