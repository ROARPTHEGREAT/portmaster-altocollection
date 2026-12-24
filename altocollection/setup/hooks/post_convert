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

# 1. InControl.dll: InControl.Utility::GetPlatformName (file offset 0x10d34 = 68916)
#    Windows-compiled InControl unconditionally calls GetWindowsVersion() instead of
#    SystemInfo.operatingSystem, causing all Android profiles to be rejected and falling
#    back to Xbox360WindowsUnityProfile (dead Start/Select, L2/R2 firing Pause/Command,
#    mis-mapped D-Pad). Load the existing #US string "Android" (0x7000f27d) so InControl
#    selects XboxOneBluetoothAndroidUnityProfile for UA_PAD_NAME='Xbox Wireless Controller'.
_alto_patch_at \
  "$D/Managed/InControl.dll" \
  68916 \
  "287e050006" \
  "727df20070" \
  '\162\175\362\000\160' \
  "InControl.Utility::GetPlatformName -> Android"

# 2. Assembly-CSharp.dll: Odyssey InputManager::Update (file offset 0x80999 = 526745)
#    Skip full-scene FindObjectsOfType<ChangeGameState> / FindObjectsOfType<UIButton>
#    scans (~74 ms hitch per B/Action2 press) while GameStateManager.currentGameState == Gameplay (5).
#    Replaces the dead 18-byte AchievementManager.overlayOpen check in-place (zero branch shift).
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  526745 \
  "7e9e1500042c0b16809e1500043856010000" \
  "7e191600041b3b5d01000000000000000000" \
  '\176\031\026\000\004\033\073\135\001\000\000\000\000\000\000\000\000\000' \
  "Odyssey InputManager::Update -> skip FindObjectsOfType in Gameplay"

# 3. Assembly-CSharp.dll: Adventure Alto.Adventure.InputManager::Update (file offset 0x1578b2 = 1407154)
#    Same fix for Alto's Adventure (Alto.Adventure.GameStateManager.currentGameState == Gameplay (5)).
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1407154 \
  "7e5b4500042c0b16805b4500043879010000" \
  "7ea74500041b3b8001000000000000000000" \
  '\176\247\105\000\004\033\073\200\001\000\000\000\000\000\000\000\000\000' \
  "Adventure InputManager::Update -> skip FindObjectsOfType in Gameplay"

# 4. globalgamemanagers: TimeManager.MaxAllowedTimestep (0.33333f -> 0.05f)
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
