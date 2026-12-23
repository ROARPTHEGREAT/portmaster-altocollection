#!/bin/bash
# build-release.sh: End-to-end builder for The Alto Collection PortMaster port (altocollection.zip).
# Run on Linux, macOS, or WSL2 with git and Docker installed.
#
# Prerequisites:
#   - Two Unity 2019.2.6f1 donor APKs built with portmaster-unity's tools/donor/build.sh:
#       donor-2019.2.6f1-il2cpp-arm64.apk
#       donor-2019.2.6f1-mono-armv7.apk
#   - Set DONORS=/path/to/donors (or pass --donors <dir>) to produce out/altocollection.zip.
#     Without DONORS, the script still compiles all ARM64 binaries and verifies Wwise v134 tests.
#
# Environment overrides:
#   DONORS       Directory containing the two 2019.2.6f1 donor APKs
#   PMUNITY      Existing portmaster-unity checkout (default: ./.pmunity-work/portmaster-unity)
#   OUT          Output directory for altocollection.zip (default: ./out)
#   RUN_TESTS    Set to 0 to skip `cargo test -p wwise` (default: 1)
set -euo pipefail

HERE=$(cd "$(dirname "$0")" && pwd)
PATCH="$HERE/patches/portmaster-unity-wwise-v134.patch"
PMUNITY="${PMUNITY:-$HERE/.pmunity-work/portmaster-unity}"
OUT="${OUT:-$HERE/out}"
DONORS="${DONORS:-}"
RUN_TESTS="${RUN_TESTS:-1}"

while [ $# -gt 0 ]; do
  case "$1" in
    --donors) DONORS="$2"; shift 2 ;;
    --out) OUT="$2"; shift 2 ;;
    --pmunity) PMUNITY="$2"; shift 2 ;;
    --no-tests) RUN_TESTS=0; shift ;;
    -h|--help)
      sed -n '2,18p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
done

command -v git >/dev/null 2>&1 || { echo "git is required" >&2; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "Docker is required (Linux, macOS, or WSL2)" >&2; exit 1; }
[ -f "$PATCH" ] || { echo "Missing Wwise v134 patch: $PATCH" >&2; exit 1; }

# 1. Clone portmaster-unity with submodules if not already present
if [ ! -d "$PMUNITY/.git" ]; then
  mkdir -p "$(dirname "$PMUNITY")"
  echo "== Cloning wild1walker/portmaster-unity (with submodules)"
  git clone --recurse-submodules https://github.com/wild1walker/portmaster-unity.git "$PMUNITY"
else
  echo "== Using existing portmaster-unity checkout at $PMUNITY"
  git -C "$PMUNITY" submodule update --init --recursive
fi

# 2. Apply Wwise 2019.1 (BankVersion 132/134) patch idempotently
if git -C "$PMUNITY" apply --reverse --check "$PATCH" >/dev/null 2>&1; then
  echo "== Wwise v134 patch already applied"
else
  echo "== Applying patches/portmaster-unity-wwise-v134.patch"
  git -C "$PMUNITY" apply "$PATCH"
fi

# 3. Ensure Docker images required by setup-rs/tools/build_pmu.sh and pmu.sh exist
echo "== Ensuring Docker build images (ua-port-rehearse, ua-rust)"
if ! docker image inspect ua-port-rehearse >/dev/null 2>&1; then
  docker build --platform linux/arm64 -t ua-port-rehearse "$PMUNITY/tools/port/rehearse"
fi
if ! docker image inspect ua-rust >/dev/null 2>&1; then
  RUST_CTX=$(mktemp -d "${TMPDIR:-/tmp}/ua-rust-ctx.XXXXXX")
  curl -fsSL "https://github.com/PortsMaster/PortMaster-GUI/releases/latest/download/PortMaster.zip" -o "$RUST_CTX/PortMaster.zip"
  unzip -jo "$RUST_CTX/PortMaster.zip" "PortMaster/7zzs.aarch64" -d "$RUST_CTX"
  rm -f "$RUST_CTX/PortMaster.zip"
  docker build --platform linux/arm64 -t ua-rust -f "$PMUNITY/setup-rs/docker/Dockerfile" "$RUST_CTX"
  docker build --platform linux/arm64 -t ua-rust -f "$PMUNITY/setup-rs/docker/Dockerfile.gcc10" "$PMUNITY/setup-rs/docker"
  rm -rf "$RUST_CTX"
fi
case "$(uname -m)" in
  x86_64|amd64)
    if ! docker image inspect ua-rust-cross >/dev/null 2>&1; then
      echo "== Building ua-rust-cross for fast x86_64 -> aarch64 Rust compilation"
      docker build -t ua-rust-cross -f "$PMUNITY/setup-rs/docker/Dockerfile.cross" "$PMUNITY/setup-rs/docker"
    fi
    ;;
esac

# 4. Run Wwise v134 & check unit tests inside ua-rust
if [ "$RUN_TESTS" = 1 ]; then
  echo "== Running cargo test -p wwise -p check"
  RS_ROOT="$PMUNITY" "$PMUNITY/setup-rs/tools/rs.sh" "$PMUNITY" cargo test --locked -p wwise -p check
fi

# 5. Build all ARM64 binaries needed for mono-arm64 + D3D11 + Unity 2019.2.6f1
echo "== Building ua_host (aarch64)"
"$PMUNITY/runtime/build.sh"

echo "== Building pmu static binary (aarch64 musl, with Wwise v134)"
"$PMUNITY/setup-rs/tools/build_pmu.sh" "$PMUNITY/tools/port/out/pmu"

echo "== Building pmhlslcc (aarch64 HLSLcc for Direct3D 11 -> GLES3 shaders)"
ARCH=arm64 "$PMUNITY/tools/hlslcc/build.sh"

echo "== Building Mono64 bridge (libil2cpp_mono.so)"
"$PMUNITY/runtime/mono64/build.sh"

echo "== Building Unity 2019.2 Mono runtime (unity-2019.2-mbe, aarch64)"
"$PMUNITY/tools/mono64/build-mono.sh" 2019.2.6f1 "$PMUNITY/tools/mono64/work"

# 6. Regenerate generated port files from port.toml and package altocollection.zip
echo "== Validating port.toml with pmu port new"
"$PMUNITY/setup-rs/tools/pmu.sh" port new altocollection --out "$HERE"

if [ -n "$DONORS" ]; then
  DONORS=$(cd "$DONORS" && pwd)
  for d in donor-2019.2.6f1-il2cpp-arm64.apk donor-2019.2.6f1-mono-armv7.apk; do
    [ -f "$DONORS/$d" ] || { echo "Missing donor APK: $DONORS/$d" >&2; exit 1; }
  done
  mkdir -p "$OUT"
  OUT=$(cd "$OUT" && pwd)
  echo "== Packaging offline release $OUT/altocollection.zip (with donor APKs)"
  DONORS="$DONORS" "$PMUNITY/setup-rs/tools/pmu.sh" port package "$HERE" --donors "$DONORS" --out "$OUT"
  echo "== Done: $OUT/altocollection.zip"
else
  command -v zip >/dev/null 2>&1 || { echo "zip is required to package without DONORS" >&2; exit 1; }
  mkdir -p "$OUT"
  OUT=$(cd "$OUT" && pwd)
  STAGE=$(mktemp -d "${TMPDIR:-/tmp}/alto-zip.XXXXXX")
  trap 'rm -rf "$STAGE"' EXIT
  P="$STAGE/altocollection"
  mkdir -p "$P/setup/mono64/2019.2" "$P/licenses"
  cp "$HERE/The Alto Collection.sh" "$STAGE/"
  cp -a "$HERE/altocollection/." "$P/"
  cp "$PMUNITY/runtime/host/out/arm64/ua_host" "$P/ua_host"
  if [ -d "$PMUNITY/runtime/relayout" ]; then
    mkdir -p "$P/relayout"
    cp "$PMUNITY/runtime/relayout/"*.txt "$P/relayout/" 2>/dev/null || true
  fi
  cp "$PMUNITY/tools/port/out/pmu/pmu" "$P/setup/pmu"
  cp "$PMUNITY/tools/port/out/pmu/licenses/"* "$P/licenses/"
  cp "$PMUNITY/tools/hlslcc/out/linux-arm64/pmhlslcc" "$P/setup/pmhlslcc"
  cp "$PMUNITY/tools/hlslcc/out/linux-arm64/pmhlslcc.LICENSE.txt" "$P/licenses/LICENSE.pmhlslcc-HLSLcc.txt"
  cp "$PMUNITY/runtime/mono64/out/arm64/libil2cpp_mono.so" "$P/setup/mono64/2019.2/libil2cpp.so"
  for f in libmonobdwgc-2.0.so libMonoPosixHelper.so libmono-native.so; do
    [ -f "$PMUNITY/tools/mono64/work/out/unity-2019.2-mbe/$f" ] && \
      cp "$PMUNITY/tools/mono64/work/out/unity-2019.2-mbe/$f" "$P/setup/mono64/2019.2/$f"
  done
  cp "$HERE/LICENSE" "$P/licenses/LICENSE.port.txt"
  cp "$PMUNITY/runtime/thirdparty/libhybris/LICENSE.Apache2" "$P/licenses/LICENSE.libhybris.txt"
  for f in "$PMUNITY/runtime/media/out/arm64/licenses/"*; do
    [ -f "$f" ] || continue
    base=$(basename "$f")
    cp "$f" "$P/licenses/LICENSE.${base%.*}.txt"
  done
  MSRC="$PMUNITY/tools/mono64/work/src/unity-2019.2-mbe"
  [ -f "$MSRC/LICENSE" ] && cp "$MSRC/LICENSE" "$P/licenses/LICENSE.mono-2019.2.txt"
  [ -f "$MSRC/external/bdwgc/README.QUICK" ] && cp "$MSRC/external/bdwgc/README.QUICK" "$P/licenses/LICENSE.bdwgc-2019.2.txt"
  chmod 755 "$STAGE/The Alto Collection.sh" "$P/ua_host" "$P/setup/patchscript" "$P/setup/pmu" "$P/setup/pmhlslcc" "$P/setup/mono64/2019.2/"*.so
  rm -f "$OUT/altocollection.zip"
  (cd "$STAGE" && zip -ry "$OUT/altocollection.zip" "The Alto Collection.sh" "altocollection")
  echo "== Done (personal Wi-Fi-fetch build, no Unity donor APKs needed): $OUT/altocollection.zip"
fi
