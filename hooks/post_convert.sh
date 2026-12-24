# Post-conversion patches for The Alto Collection (Windows Unity 2019.2.6f1 build)
# Sourced by setup/patchscript with $D set to the converted game data folder.
# Every patch verifies exact original bytes (or already-patched bytes) before writing,
# and skips safely if another build is encountered.

_alto_patch_at() {
  # _alto_patch_at <file> <decimal_offset> <orig_hex> <repl_hex> <octal_repl> <label>
  local f="$1" off="$2" orig="$3" repl="$4" oct="$5" label="$6"
  [ -f "$f" ] || { echo "post_convert: missing $f (skipped: $label)"; return 0; }
  local n=$(( ${#orig} / 2 ))
  local cur
  cur=$(dd if="$f" bs=1 skip="$off" count="$n" 2>/dev/null | od -v -An -tx1 | tr -d ' \t\r\n')
  if [ "$cur" = "$repl" ]; then
    echo "post_convert: already applied: $label"
    return 0
  fi
  if [ "$cur" != "$orig" ]; then
    echo "post_convert: unexpected bytes at $off in $(basename "$f") (got $cur); skipping: $label"
    return 0
  fi
  printf "$oct" | dd of="$f" bs=1 seek="$off" conv=notrunc 2>/dev/null || return 1
  local after
  after=$(dd if="$f" bs=1 skip="$off" count="$n" 2>/dev/null | od -v -An -tx1 | tr -d ' \t\r\n')
  if [ "$after" != "$repl" ]; then
    echo "post_convert: verify failed for $label (got $after)" >&2
    return 1
  fi
  echo "post_convert: patched $label"
}

# 1. InControl.dll @ 0x10d34 (68916): InControl.Utility::GetPlatformName -> Android
#    Windows-compiled InControl calls GetWindowsVersion() instead of SystemInfo.operatingSystem,
#    causing Android profiles to be rejected. Load existing #US string "Android" (0x7000f27d)
#    so InControl selects XboxOneBluetoothAndroidUnityProfile for UA_PAD_NAME='Xbox Wireless Controller'.
_alto_patch_at \
  "$D/Managed/InControl.dll" \
  68916 \
  "287e050006" \
  "727df20070" \
  '\162\175\362\000\160' \
  "InControl.Utility::GetPlatformName -> Android"

# 2. Assembly-CSharp.dll @ 0x80999 (526745): Odyssey InputManager::Update -> skip FindObjectsOfType in Gameplay
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  526745 \
  "7e9e1500042c0b16809e1500043856010000" \
  "7e191600041b3b5d01000000000000000000" \
  '\176\031\026\000\004\033\073\135\001\000\000\000\000\000\000\000\000\000' \
  "Odyssey InputManager::Update -> skip FindObjectsOfType in Gameplay"

# 3. Assembly-CSharp.dll @ 0x1578b2 (1407154): Adventure InputManager::Update -> skip FindObjectsOfType in Gameplay
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1407154 \
  "7e5b4500042c0b16805b4500043879010000" \
  "7ea74500041b3b8001000000000000000000" \
  '\176\247\105\000\004\033\073\200\001\000\000\000\000\000\000\000\000\000' \
  "Adventure InputManager::Update -> skip FindObjectsOfType in Gameplay"

# 4. Assembly-CSharp.dll @ 0x177856 (1538134): SplashScreen.<WarmUpShaders> -> disable FANCY_ON noise shader (noiseless variants)
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1538134 \
  "02177d06500004" \
  "02167d06500004" \
  '\002\026\175\006\120\000\004' \
  "SplashScreen.<WarmUpShaders> -> disable FANCY_ON noise shader (noiseless variants)"

# 5. Assembly-CSharp.dll @ 0x7ff9e (524190): Odyssey GraphicsManager -> select built-in Low End mobile preset
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  524190 \
  "027b42160004079a0a" \
  "027b42160004179a0a" \
  '\002\173\102\026\000\004\027\232\012' \
  "Odyssey GraphicsManager -> select built-in Low End mobile preset"

# 6. Assembly-CSharp.dll @ 0x156c0e (1403918): Adventure GraphicsManager -> select built-in Low End mobile preset
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1403918 \
  "027bdb450004079a0a" \
  "027bdb450004179a0a" \
  '\002\173\333\105\000\004\027\232\012' \
  "Adventure GraphicsManager -> select built-in Low End mobile preset"

# 7. Assembly-CSharp.dll @ 0x80893 (526483): Odyssey InputManager::Update -> disable Application.Quit on TitleScreen
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  526483 \
  "281606000a" \
  "0000000000" \
  '\000\000\000\000\000' \
  "Odyssey InputManager::Update -> disable Application.Quit on TitleScreen"

# 8. Assembly-CSharp.dll @ 0x15775f (1406815): Adventure InputManager::Update -> disable Application.Quit on TitleScreen
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1406815 \
  "281606000a" \
  "0000000000" \
  '\000\000\000\000\000' \
  "Adventure InputManager::Update -> disable Application.Quit on TitleScreen"

# 9. globalgamemanagers: TimeManager.MaxAllowedTimestep (0.33333f -> 0.05f)
#    Caps Box2D/FixedUpdate catch-up to 2 steps/frame instead of 16.7, preventing
#    500+ ms/frame physics spirals of death after a collision hitch.
#    Locates the unique 16-byte TimeManager float quartet (0.02, 0.33333, 1.0, 0.03)
#    via stdin (no ARG_MAX limit) so offset shifts from pmu convert do not break it.
_alto_patch_timemanager() {
  local f="$1"
  [ -f "$f" ] || { echo "post_convert: missing $f (skipped: TimeManager)"; return 0; }
  local orig="0ad7a33c3baaaa3e0000803f8fc2f53c"
  local repl="0ad7a33ccdcc4c3d0000803f8fc2f53c"
  local off
  off=$(od -v -An -tx1 "$f" | awk -v p="$orig" -v r="$repl" '
    { gsub(/[ \t\r\n]/, ""); h = h $0 }
    END {
      i = index(h, p)
      if (i > 0) {
        if (index(substr(h, i + 2), p) > 0) { print -2; exit }
        if ((i - 1) % 2 != 0) { print -3; exit }
        print int((i - 1) / 2)
      } else if (index(h, r) > 0) {
        print -4
      } else {
        print -1
      }
    }')
  case "$off" in
    -4) echo "post_convert: already applied: TimeManager.MaxAllowedTimestep 0.05"; return 0 ;;
    -1) echo "post_convert: TimeManager quartet not found in $(basename "$f"); skipping"; return 0 ;;
    -*) echo "post_convert: ambiguous TimeManager match ($off) in $(basename "$f"); skipping"; return 0 ;;
    ""|*[!0-9]*) echo "post_convert: invalid TimeManager offset ($off); skipping"; return 0 ;;
  esac
  _alto_patch_at \
    "$f" \
    "$off" \
    "$orig" \
    "$repl" \
    '\012\327\243\074\315\314\114\075\000\000\200\077\217\302\365\074' \
    "TimeManager.MaxAllowedTimestep 0.33333 -> 0.05 (at offset $off)"
}
_alto_patch_timemanager "$D/globalgamemanagers"
