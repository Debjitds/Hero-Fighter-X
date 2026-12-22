

---

## Entry - 2026-11-14 (2): v10 HERO-SELECT MOD - player can select computer's heroes in all modes, costume differentiation kept (`HeroFighterX-combo-select.apk`)

**Problem**: User request (mod 1 of 3, after combo-training.apk confirmed working on device): in some stages the player is BLOCKED from selecting heroes the computer has already picked; in others it is allowed and the computer's copy gets a different costume. Request: remove the prohibition in ALL modes, and keep the costume differentiation (using the game's existing alternate outfits). Previous mods must remain (built on v9; combo-training.apk untouched).

**Exact root cause / analysis**:
- The gate is `Global.not_allow_choose_enemy` (Data.Global static). `SetRuleParameters(act,mode,round)` marks every enemy hero id from `stage_setting[..][5]` into `enemy_hero[]`, then: if enough non-enemy heroes available AND mode != story/tournament AND at least one enemy-hero state=="a" -> else-branch sets `not_allow_choose_enemy = true`.
- Consumers (all combine `enemy_hero[x] && not_allow_choose_enemy`, MainTimeline): confirm-gate 11012 (blocks assignment), alert text 10987 ("Choosing enemy's heroes is not allowed in this stage"), icon darkening 10088 (enemyheroColorMatrix), random-pick filters 10748/11075 (exclude computer-used heroes from random, fallback to them only if nothing else). With the flag always false ALL these become no-ops: hero freely selectable in every mode, no alert, no darkening; random button prefers non-computer heroes but can fall back to computer's heroes (matches game design).
- Costume differentiation is ALREADY game-native, data-driven, and untouched: whenever the player assigns a hero that is also in the computer's list (`gamesetup_hero_assigned_to[id] != null`), the COMPUTER's copy automatically wears the alternate outfit: avatar strip MainTimeline ~12184 (`temps += "__3"`, or `livermore__0` -> `livermore__4`), battle spawn ~14218 (StoryObj `a` flag "d"/"e" costume variant, plus existing `z_`-prefix `__1` variant), and related preview sites (13856). The variants are in-game spt/avatar data (`G.char_avatar["lucas__3"]` etc.) - no new graphics needed.
- User's description confirmed: "computer heroes costumes are changed" = computer's copy changes, player's copy keeps normal look.

**Patch (v10 = v9 + 1 byte)**:
- Site S: abs 34124683 (Data.Global SetRuleParameters else-branch, body 180, codeStart 34124322, instr addr 361): `pushtrue` 0x26 -> `pushfalse` 0x27.
- Unique raw context: `61 FE 2A | 10 07 00 00 | 5E C1 2A | 26 | 61 C1 2A` = setproperty enemy_hero; jump; findproperty not_allow_choose_enemy; pushtrue; setproperty not_allow_choose_enemy (mn 5504 = C1 2A for not_allow_choose_enemy; mn 5374 = FE 2A for enemy_hero). Pattern unique in 35 MB (1 hit); instruction-level probe (findproperty+pushtrue+setproperty with matching multiname) unique in whole ABC.
- Tool: `swf_work/findraw/Mod1Probe.java` (instruction dumper + multiname resolution via name_index -> constant_string; Multiname has NO String "name" field - use name_index).

**Files changed**:
- `swf_work/findraw/Mod1Probe.java`, `MnDebug.java` (constant-pool introspection debug)
- `swf_work/patch-mod1.ps1` -> `swf_work/v10.swf` (v9 + 1 byte; verifies context uniqueness, exact offset, final diff = exactly 1 byte at 34124683)
- `swf_work/make-combo-select-apk.ps1` -> **`HeroFighterX-combo-select.apk`** (root): original APK, SWF entry swapped to v10.swf, old META-INF stripped, uber-apk-signer zipalign+sign v1/v2/v3
- `memory.md` (this entry)

**Verification**:
- patch script: pattern unique (1 hit), offset exact, whole-file diff v9->v10 = exactly 1 byte (34124683: 26->27).
- ffdec re-export `-selectclass Data.Global` v9 vs v10: 12,709 lines, EXACTLY 1 diff: SetRuleParameters else-branch `not_allow_choose_enemy = true;` -> `= false;` (both branches now false; flag can never enable). All previous mods untouched (byte diff proves it: only 1 byte changed vs v9).
- APK: SWF entry byte-verified == v10.swf; `classes.dex`, `resources.arsc`, `lib/arm64-v8a/libCore.so` byte-identical to original; uber VERIFY: zipalign verified + signature [v1,v2,v3]; cert SHA256 `1e08a903...b5953` identical to all previous builds (installs OVER without uninstall; save preserved). Final SHA256 `12ae0a073a70d43f3667d540f14ab4ef74f7eebd87bf2d611903d836a637617d`.

**Not done/remaining**: Device test by user. Expected: in stages that previously blocked enemy/computer heroes, those heroes are now selectable (no darkening, no "not allowed" alert), in ALL modes; when the player picks one, the computer's copy appears in a different outfit. Mods 2 (MP override-all-rules) and 3 (unlimited stamina) pending.

**Final status**: `HeroFighterX-combo-select.apk` delivered - awaiting user device test.
