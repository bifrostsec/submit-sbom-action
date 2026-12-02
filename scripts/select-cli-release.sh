#!/usr/bin/env bash

set -euo pipefail

cli_version="v0.4.1"

# Select the asset and pinned checksum for this runner; update together with cli_version.
case "${RUNNER_OS}:${RUNNER_ARCH}" in
  Linux:X64)
    asset_name="bifrost-linux-amd64"
    expected_sha="48458b4e51a38a1a37ca226b991a095e8a5a92d0b16f9ffbaf1f87731fbc0158"
    ;;
  Linux:ARM64)
    asset_name="bifrost-linux-arm64"
    expected_sha="4847f2f71c4417d14ec88ad27c82529d96ccdf6989a39391c512d128ae3fe3b4"
    ;;
  macOS:X64)
    asset_name="bifrost-darwin-amd64"
    expected_sha="96b617d2e7ed7a0be8395a0824ce1120a13ea763acb32a827a16f9ba1e79d95d"
    ;;
  macOS:ARM64)
    asset_name="bifrost-darwin-arm64"
    expected_sha="03e6ed858905b5810aa1205889ab3eae091f6993fcb0bb3e0127e6974fbc18bd"
    ;;
  Windows:X64)
    asset_name="bifrost-windows-amd64"
    expected_sha="b5203db38d35df2bd271a4a15a2420d5eca686d2d9343c79497ed1587b4da4c1"
    ;;
  Windows:X86)
    asset_name="bifrost-windows-386"
    expected_sha="53e63829866fbe4a360b8689fa51fb41b1e38c817d21df84642ebed769ad5e0c"
    ;;
  *)
    echo "::error::Unsupported runner platform: ${RUNNER_OS}/${RUNNER_ARCH}"
    exit 1
    ;;
esac

cli_dir="${RUNNER_TEMP}/bifrost-cli"
cli_path="${cli_dir}/${asset_name}"
if [ "${RUNNER_OS}" = "Windows" ]; then
  cli_path="${cli_path}.exe"
fi
download_url="https://github.com/bifrostsec/bifrost-cli/releases/download/${cli_version}/${asset_name}"
cache_key="bifrost-cli-${asset_name}-${expected_sha}"

export cli_path download_url expected_sha cache_key
