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
_alto_patch_at \
  "$D/Managed/InControl.dll" \
  68916 \
  "287e050006" \
  "727df20070" \
  '\162\175\362\000\160' \
  "InControl.Utility::GetPlatformName -> Android"

# 2. InControl.dll @ 0x7f38 (32568): InControl.InputManager::add_OnActiveDeviceChanged -> notify activeDevice immediately
_alto_patch_at \
  "$D/Managed/InControl.dll" \
  32568 \
  "7ef20200040a060b0702283a00000a740700001b0c7ff20200040807281500002b0a060733e02a" \
  "7ef202000402283a00000a740700001b80f2020004027ef8020004252c066f0801000a2a26262a" \
  '\176\362\002\000\004\002\050\072\000\000\012\164\007\000\000\033\200\362\002\000\004\002\176\370\002\000\004\045\054\006\157\010\001\000\012\052\046\046\052' \
  "InControl.InputManager::add_OnActiveDeviceChanged -> notify activeDevice immediately"

# 3. InControl.dll @ 0x8783 (34691): InControl.InputManager::AttachDevice -> auto-activate first attached controller
_alto_patch_at \
  "$D/Managed/InControl.dll" \
  34691 \
  "7ef70200047e56040004252d17267e55040004fe0615090006731601000a2580560400046f1701000a" \
  "28330300067e3702000433180228340300067ef20200042c0b7ef2020004026f0801000a0000000000" \
  '\050\063\003\000\006\176\067\002\000\004\063\030\002\050\064\003\000\006\176\362\002\000\004\054\013\176\362\002\000\004\002\157\010\001\000\012\000\000\000\000\000' \
  "InControl.InputManager::AttachDevice -> auto-activate first attached controller"

# 4. Assembly-CSharp.dll @ 0x80999 (526745): Odyssey InputManager::Update -> skip FindObjectsOfType in Gameplay
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  526745 \
  "7e9e1500042c0b16809e1500043856010000" \
  "7e191600041b3b5d01000000000000000000" \
  '\176\031\026\000\004\033\073\135\001\000\000\000\000\000\000\000\000\000' \
  "Odyssey InputManager::Update -> skip FindObjectsOfType in Gameplay"

# 5. Assembly-CSharp.dll @ 0x1578b2 (1407154): Adventure InputManager::Update -> skip FindObjectsOfType in Gameplay
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1407154 \
  "7e5b4500042c0b16805b4500043879010000" \
  "7ea74500041b3b8001000000000000000000" \
  '\176\247\105\000\004\033\073\200\001\000\000\000\000\000\000\000\000\000' \
  "Adventure InputManager::Update -> skip FindObjectsOfType in Gameplay"

# 6. Assembly-CSharp.dll @ 0x177856 (1538134): SplashScreen.<WarmUpShaders> -> disable FANCY_ON noise shader (noiseless variants)
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1538134 \
  "02177d06500004" \
  "02167d06500004" \
  '\002\026\175\006\120\000\004' \
  "SplashScreen.<WarmUpShaders> -> disable FANCY_ON noise shader (noiseless variants)"

# 7. Assembly-CSharp.dll @ 0x7ff9e (524190): Odyssey GraphicsManager -> select built-in Low End mobile preset
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  524190 \
  "027b42160004079a0a" \
  "027b42160004179a0a" \
  '\002\173\102\026\000\004\027\232\012' \
  "Odyssey GraphicsManager -> select built-in Low End mobile preset"

# 8. Assembly-CSharp.dll @ 0x156c0e (1403918): Adventure GraphicsManager -> select built-in Low End mobile preset
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1403918 \
  "027bdb450004079a0a" \
  "027bdb450004179a0a" \
  '\002\173\333\105\000\004\027\232\012' \
  "Adventure GraphicsManager -> select built-in Low End mobile preset"

# 9. Assembly-CSharp.dll @ 0x1709e3 (1509859): GameSelectionInputManager.<ChangeInputType> -> preserve selected button focus
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1509859 \
  "7eb90300042c0b7eb9030004147d7d4c0004" \
  "000000000000000000000000000000000000" \
  '\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000' \
  "GameSelectionInputManager.<ChangeInputType> -> preserve selected button focus"

# 10. Assembly-CSharp.dll @ 0x68257 (426583): ButtonSound::OnClick -> skip DebugManager.Instance.debugAudio NRE
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  426583 \
  "28eb04000a7bee1500042c1b" \
  "2b2500000000000000000000" \
  '\053\045\000\000\000\000\000\000\000\000\000\000' \
  "ButtonSound::OnClick -> skip DebugManager.Instance.debugAudio NRE"

# 11. Assembly-CSharp.dll @ 0x68153 (426323): ButtonSound::OnHover -> skip DebugManager.Instance.debugAudio NRE
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  426323 \
  "28eb04000a7bee1500042c1b" \
  "2b2500000000000000000000" \
  '\053\045\000\000\000\000\000\000\000\000\000\000' \
  "ButtonSound::OnHover -> skip DebugManager.Instance.debugAudio NRE"

# 12. Assembly-CSharp.dll @ 0x681ee (426478): ButtonSound::OnPress -> skip DebugManager.Instance.debugAudio NRE
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  426478 \
  "28eb04000a7bee1500042c1b" \
  "2b2500000000000000000000" \
  '\053\045\000\000\000\000\000\000\000\000\000\000' \
  "ButtonSound::OnPress -> skip DebugManager.Instance.debugAudio NRE"

# 13. Assembly-CSharp.dll @ 0x7f56e (521582): Odyssey GameStateManager::Update -> disable mid-run UnloadUnusedAssets timer
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  521582 \
  "7e19160004" \
  "2a00000000" \
  '\052\000\000\000\000' \
  "Odyssey GameStateManager::Update -> disable mid-run UnloadUnusedAssets timer"

# 14. Assembly-CSharp.dll @ 0x15616e (1401198): Adventure GameStateManager::Update -> disable mid-run UnloadUnusedAssets timer
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1401198 \
  "7ea7450004" \
  "2a00000000" \
  '\052\000\000\000\000' \
  "Adventure GameStateManager::Update -> disable mid-run UnloadUnusedAssets timer"

# 15. Assembly-CSharp.dll @ 0x1847a9 (1591209): Adventure SocialManager.<PrepareEndOfRunShare> -> skip end-of-run ReadPixels + GC.Collect stall
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1591209 \
  "07285e6400062c08" \
  "2b0e000000000000" \
  '\053\016\000\000\000\000\000\000' \
  "Adventure SocialManager.<PrepareEndOfRunShare> -> skip end-of-run ReadPixels + GC.Collect stall"

# 16. Assembly-CSharp.dll @ 0x7f47c (521340): Odyssey GameStateManager::PauseGame -> skip pause UnloadUnusedAssets freeze
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  521340 \
  "0228de110006" \
  "000000000000" \
  '\000\000\000\000\000\000' \
  "Odyssey GameStateManager::PauseGame -> skip pause UnloadUnusedAssets freeze"

# 17. Assembly-CSharp.dll @ 0x15608a (1400970): Adventure GameStateManager::PauseGame -> skip pause UnloadUnusedAssets freeze
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1400970 \
  "0228a2630006" \
  "000000000000" \
  '\000\000\000\000\000\000' \
  "Adventure GameStateManager::PauseGame -> skip pause UnloadUnusedAssets freeze"

# 18. Assembly-CSharp.dll @ 0x8096b (526699): Odyssey InputManager::Update -> skip Command.WasReleased FindObjectsOfType hitch
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  526699 \
  "28141200066ffe07000a6fc403000a2d1d" \
  "2b0f000000000000000000000000000000" \
  '\053\017\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000' \
  "Odyssey InputManager::Update -> skip Command.WasReleased FindObjectsOfType hitch"

# 19. Assembly-CSharp.dll @ 0x157884 (1407108): Adventure InputManager::Update -> skip Command.WasReleased FindObjectsOfType hitch
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1407108 \
  "28dd6300066ffe07000a6fc403000a2d1d" \
  "2b0f000000000000000000000000000000" \
  '\053\017\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000' \
  "Adventure InputManager::Update -> skip Command.WasReleased FindObjectsOfType hitch"

# 20. Assembly-CSharp.dll @ 0x45d20 (285984): Odyssey PoolManager::Update -> rate-limit tutorial spawns instead of single-frame burst
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  285984 \
  "28bd03000a6fda0b00062c35" \
  "2b3f00000000000000000000" \
  '\053\077\000\000\000\000\000\000\000\000\000\000' \
  "Odyssey PoolManager::Update -> rate-limit tutorial spawns instead of single-frame burst"

# 21. Assembly-CSharp.dll @ 0x45d96 (286102): Odyssey PoolManager::Update -> cap spawnPerFrame to 1
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  286102 \
  "07027bf708000432" \
  "0717000000000032" \
  '\007\027\000\000\000\000\000\062' \
  "Odyssey PoolManager::Update -> cap spawnPerFrame to 1"

# 22. Assembly-CSharp.dll @ 0x14da61 (1366625): Adventure ItemPoolManager::Update -> cap spawnPerFrame to 1
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1366625 \
  "06027bde43000432" \
  "0617000000000032" \
  '\006\027\000\000\000\000\000\062' \
  "Adventure ItemPoolManager::Update -> cap spawnPerFrame to 1"

# 23. Assembly-CSharp.dll @ 0x179635 (1545781): Odyssey SocialManager.<PrepareEndOfRunShare> -> skip end-of-run ReadPixels + GC.Collect stall
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1545781 \
  "0728ac1200062c08" \
  "2b0e000000000000" \
  '\053\016\000\000\000\000\000\000' \
  "Odyssey SocialManager.<PrepareEndOfRunShare> -> skip end-of-run ReadPixels + GC.Collect stall"

# 24. Assembly-CSharp.dll @ 0x14da17 (1366551): Adventure ItemPoolManager::Start -> skip stop-the-world GC.Collect stall
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1366551 \
  "283806000a" \
  "0000000000" \
  '\000\000\000\000\000' \
  "Adventure ItemPoolManager::Start -> skip stop-the-world GC.Collect stall"

# 25. Assembly-CSharp.dll @ 0x172079 (1515641): Odyssey ItemManager.<Start> -> skip stop-the-world GC.Collect stall
_alto_patch_at \
  "$D/Managed/Assembly-CSharp.dll" \
  1515641 \
  "283806000a" \
  "0000000000" \
  '\000\000\000\000\000' \
  "Odyssey ItemManager.<Start> -> skip stop-the-world GC.Collect stall"

# 26. globalgamemanagers: TimeManager MaxAllowedTimestep (0.33333 -> 0.05), keeping FixedTimestep at 0.02
#    Caps Box2D/FixedUpdate catch-up to ~2.5 steps/frame instead of 16.7, preventing physics spirals of death,
#    while keeping Unity's native 50 Hz FixedTimestep (which avoids 60 Hz beat judder on 59.57 Hz handheld panels).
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
    -4) echo "post_convert: already applied: TimeManager MaxAllowedTimestep 0.05"; return 0 ;;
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
    "TimeManager MaxAllowedTimestep 0.05 (at offset $off)"
}
_alto_patch_timemanager "$D/globalgamemanagers"

# Generate data/jitwarm-seed.txt from the player's Assembly-CSharp.dll so ua_host
# pre-compiles all Adventure & Odyssey MonoBehaviour/ScriptableObject methods ahead
# of time (eliminating mid-stage Mono JIT stalls without a first-launch learning run).
if [ -n "${GAMEDIR:-}" ] && [ -x "${S:-}/pmu" ] && [ -f "$D/Managed/Assembly-CSharp.dll" ]; then
  mkdir -p "$GAMEDIR/data"
  "$S/pmu" jitwarm-seed "$D/Managed" "$GAMEDIR/data/jitwarm-seed.txt" \
    UnityEngine.MonoBehaviour UnityEngine.ScriptableObject \
    || echo "post_convert: jitwarm-seed failed (non-fatal)"
fi
