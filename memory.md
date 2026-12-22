# memory.md — Permanent Change Log (append-only)

Future AI agents: append a new dated entry below for EVERY code/config/database change. Never modify or delete previous entries.

---

## Entry — 2026-11-03: APK decompilation setup (HeroFighterX)

**Problem**: User requested decompiling `HeroFighterX_FullVer-armv8.apk` with apktool using the `android-reverse-engineering-skill` repo, then customizing the app.

**Exact root cause**: Not a bug — tooling setup. `apktool` was not installed; only `winget` available (skill's `install-dep.ps1` apktool path requires scoop/choco). Java is 1.8.0_503, so latest 2.x apktool (2.12.1, Java 8 compatible) chosen instead of 3.x (needs Java 11+).

**Files changed**:
- Cloned skill repo to `.android-reverse-engineering-skill/`
- Added `tools/apktool/apktool.jar` (v2.12.1) + `tools/apktool/apktool.bat` wrapper
- Created `HeroFighterX-decompiled/` (apktool d output: smali, res, assets, lib, AndroidManifest.xml, apktool.yml)
- Created this `memory.md`

**Verification**: `java -jar tools/apktool/apktool.jar -version` → 2.12.1; `apktool d` completed with no errors; manifest decoded (`air.com.martialstudio.herofighterx1`, Adobe AIR 51.2 app, game content = `assets/HeroFighterX_FullVer.swf` 33.4 MB).

**Not done/remaining**: Customization not yet started — awaiting user's choice of targets (app-level apktool edits vs. game-level SWF edits via JPEXS ffdec; SWF tooling not installed yet). Rebuild (`apktool b`) + signing flow pending after edits.

**Final status**: Decompile + inspection complete. Workspace ready for modification phase.

---

## Entry — 2026-11-03 (2): Hero unlock-all + player level 60 mod

**Problem**: User wants every character unlocked and player-side hero levels forced to 60 (AI opponents must stay unchanged). Game logic lives entirely in `assets/HeroFighterX_FullVer.swf` (Adobe AIR; Java/smali layer is only the AIR runtime + ad SDKs).

**Exact root cause**: Not a bug. Hero roster `Global.pow` (class `Data.Global`) is merged at startup in `LoadGameSaveData` from SharedObject `heroFighterX` keys `pow_c` (exp; `lv = floor(c/1000)`) and `pow_lc` (level caps). Saved `pow_c[i-1] == 0` ⇒ hero `state="l"` (locked). AI enemy levels come from `GetStageLevel`/`playing_lv` (stage scripts), NOT from `pow` — so forcing `pow` values affects players only. `CountHeroNo()` is called after every load/merge/reward point (LoadGameSaveData:9870, GetHeroWithStar, GetHeroWithId, ReplaceGameProgress), making it the ideal single hook.

**Files changed**:
- `swf_work/patch/scripts/Data/Global.as` — `CountHeroNo()` patched: when `Global.so != null`, loops all `pow` entries with `i != null`, sets `c=60000`, `lv=60`, `lc=-1` (cap removed), `state="a"`, and persists `so.data["pow_c"]=60000`, `so.data["pow_lc"]=-1` + flush
- `HeroFighterX-decompiled/assets/HeroFighterX_FullVer.swf` — replaced via FFDec 26.4.0 `-importScript` (recompiled Data.Global with abcss), source `swf_work/HeroFighterX_FullVer.patched.swf`
- `HeroFighterX-mod.apk` (workspace root) — rebuilt with `apktool b`, zipaligned + signed v1/v2/v3 with uber-apk-signer 1.3.0 embedded debug keystore (alias androiddebugkey; cert SHA256 1e08a903…b5953)
- Added `tools/uber-apk-signer.jar`

**Verification**: Re-exported AS3 from patched SWF round-trips and contains the new CountHeroNo body; APK contains patched SWF (33.39 MB entry) and uber-apk-signer VERIFY reports signature verified [v1, v2, v3] + zipalign verified. `full_version=true` in this build, so `lc` UI clamps (`!full_version && …`) are inactive.

**Not done/remaining**: Not runtime-tested on a device (no adb connected). GetHeroWithStar reward popup now falls back to returning "lucas" since nothing is locked (benign). Story stage progress (`act_reached`, `stages`) is NOT unlocked — uninstalling original wipes the SharedObject save and stages restart from act 0; can be modded on request.

**Final status**: `HeroFighterX-mod.apk` ready to install. NOTE: signed with debug key → must uninstall the original Play APK first (signature mismatch; this also clears the old save).

---

## Entry — 2026-11-03 (3): FIX for instant crash on Android 12 (mod v1)

**Problem**: `HeroFighterX-mod.apk` (Entry 2) installed fine but closed instantly on launch on Android 12.

**Exact root cause**: The apktool `b` rebuild was unsafe for this Adobe AIR app: aapt2 regenerated `resources.arsc` (185,348 → 196,180 bytes) and baksmali→smali→dex round-trip altered `classes.dex` (3,154,520 → 3,161,676 bytes). The AIR native runtime (`libCore.so` / `AIRAppEntry`) looks up resource IDs baked in at original build time; renumbered IDs / changed dex → immediate crash. (Native libs themselves were verified stored-uncompressed in both, so `extractNativeLibs` was NOT the issue.)

**Fix pattern**: Surgical ZIP edit — take the ORIGINAL APK, replace ONLY `assets/HeroFighterX_FullVer.swf` with the FFDec-patched SWF, delete old `META-INF/CERT.{SF,RSA}` + `MANIFEST.MF`, then zipalign (built-in zipalign 33.0.2 auto page-aligns uncompressed `.so`) and re-sign v1+v2+v3 with uber-apk-signer. Everything else byte-identical.

**Files changed**:
- Added `swf_work/swap-swf.ps1` (requires `Add-Type System.IO.Compression` for ZipArchiveMode on PS 5.1)
- Added `HeroFighterX-mod-v2.apk` (workspace root) — the fixed deliverable
- `memory.md` (this entry)

**Verification**: MD5 of `classes.dex`, `resources.arsc`, `lib/arm64-v8a/libCore.so` in mod-v2 == original (9F4AE488…, DEA37C12…, 7831812A…); uber-apk-signer VERIFY: zipalign verified + signature verified [v1, v2, v3]; same embedded debug key as Entry 2 (cert SHA256 1e08a903…b5953) ⇒ installs over mod v1 without uninstall.

**Not done/remaining**: A12 device launch test by user. If v2 STILL instant-closes, next suspect is the abcss-recompiled `Data.Global` bytecode itself — get `adb logcat` during launch to confirm (offer to build a p-code-level patch of CountHeroNo instead of source recompile).

**Final status**: `HeroFighterX-mod-v2.apk` delivered as crash fix; awaiting user confirmation.

---

## Entry — 2026-11-03 (4): mod-v2 still crashes — narrowed to SWF bytecode; adb installed

**Problem**: User reports `HeroFighterX-mod-v2.apk` still instantly closes (returns to home) on Android 12.

**Exact root cause**: Not yet confirmed — needs device logcat. Static evidence isolates it to the abcss-recompiled `Data.Global` class inside DoABC2: mod-v2's dex/arsc/libs verified MD5-identical to working original; SWF tag dump shows identical tag count/order (3898), identical SymbolClass; only change is DoABC2 len 1363510→1375321 (recompiled class). Leading hypothesis: AVM2 VerifyError/RuntimeError at startup from FFDec source recompile.

**Files changed**:
- Installed adb via winget `Google.PlatformTools` (skill's `install-dep.ps1 adb`) → `C:\Users\User\AppData\Local\Microsoft\WinGet\Packages\Google.PlatformTools_Microsoft.Winget.Source_8wekyb3d8bbwe\platform-tools\adb.exe`
- `swf_work/HeroFighterX_FullVer.orig.swf`, `swf_work/dump_orig.txt`, `swf_work/dump_patched.txt` (diagnostic artifacts)

**Verification**: `adb devices` runs (daemon up); no device connected yet.

**Not done/remaining**: User must enable USB debugging + connect phone. Then: reproduce crash under `adb logcat` to confirm AVM2 error. Planned fix if confirmed: **p-code-level patch** — export Data/Global.as disassembly (`-export pcode`), hand-edit only `CountHeroNo` method body in the .asm, re-import with FFDec so all other methods keep their ORIGINAL Flex SDK bytecode (no full-class source recompile).

**Final status**: Blocked on device connection for logcat; fallback patch strategy prepared.

---

## Entry — 2026-11-04 (5): v3 — minimal 2-instruction p-code patch delivered

**Problem**: mod-v2 still instant-crashed on Android 12. Static evidence (Entry 4) pointed to the FFDec **abcss source-recompile** of the whole 12k-line `Data.Global` class producing bytecode the AIR runtime rejects. User re-scoped strictly: "unlock all heroes + starting level 60 for players only, change NOTHING else."

**Exact root cause**: (of the crash, confirmed by reasoning + version-test absence) whole-class recompile, not the logic change itself.

**Fix pattern (v3)**: p-code-level single-method replace — no source recompile at all:
1. Exported `script:pcode` for the SWF: `-format script:pcode` is a PRE-option (not `export.formats`); single class via `-selectclass Data.Global` → `swf_work/pcode_single/scripts/Data/Global.pcode`.
2. Edited exactly 2 instructions in `LoadGameSaveData` fresh-save branch: `pushshort 1000` → `pushint 60000` and loop `pushbyte 0` → `pushint 60000`. Effect: on a NEW save every hero's stored exp becomes 60000 → game's own rules (`lv = c/1000`, `c>0 ⇒ state="a"`) unlock everyone at level 60. AI levels come from stage scripts (`GetStageLevel`) — untouched. `full_version=true` ⇒ level caps inert.
3. Payload file for `-replace` must be the slice from the `method` line through `end ; method` (body-only loses the param signature; trait-line included → "No trait expected").
4. **Method body index discovery**: GUI `showMethodBodyId` doesn't affect CLI export; naive trait-order counting is WRONG (ffdec `-replace` silently no-ops or hits a foreign body). Solved by a Java probe (`swf_work/probe_java/FindBody.java`) compiled with `tools/ecj.jar` (Eclipse batch compiler, runs on system JRE 8; `javac` absent) against `C:\Program Files (x86)\FFDec\lib\*`: loads SWF via ffdec lib, reflects `Traits` containers — `ScriptInfo.traits`, `ClassInfo.static_traits`, `InstanceInfo.instance_traits` — matches trait multiname `LoadGameSaveData` → **global body index 280** (DoABC2Tag #0).
5. `-replace orig.swf v3b.swf Data.Global body_full.pcode 280` → verified.

**Files changed**:
- Added `swf_work/v3b.swf` (patched SWF), `swf_work/body_full.pcode` (payload), `swf_work/probe_java/` (FindBody tool), `tools/ecj.jar`, `swf_work/classify-diff.ps1`, `swf_work/compare-all.ps1`, `swf_work/make-v3.ps1`
- Added **`HeroFighterX-mod-v3.apk`** — original APK with only the SWF entry swapped (v3b.swf), old META-INF sigs stripped, zipaligned, signed v1+v2+v3 (same embedded debug key as before → installs over v1/v2 without uninstall)
- `memory.md` (this entry)

**Verification** (all machine-checked):
- `Data.Global` p-code diff vs original: exactly **2 semantic changes** (the two pushes); 178 other diff lines are pure label renames `ofsXXXX→ofsYYYY` (assembler offset recompute, semantically identical) — `classify-diff.ps1`
- Full-SWF diff: exported all **873 scripts** from v3b.swf, hash-compared vs original export → only `Data\Global.pcode` changed — `compare-all.ps1`
- APK: `classes.dex`, `resources.arsc`, `libCore.so` MD5-identical to original; SWF entry == v3b.swf (35,001,259 B); uber-apk-signer VERIFY: zipalign verified, signature verified [v1, v2, v3]

**Not done/remaining**: On-device launch test (no adb device connected). Patch only forces the fresh-save initialization values; existing saves already written by v1/v2 runs (unlikely — they crashed at startup) or later exp gains still level normally ≥60. Note: deleting `pushshort`→`pushint` shifts code bytes; ffdec reassembled branch offsets consistently (verified by re-decompile parse + diff classification).

**Final status**: `HeroFighterX-mod-v3.apk` delivered — minimal-change build per user spec (unlock all + player starting level 60, nothing else). Awaiting user device test.

---

## Entry — 2026-11-04 (6): v3 STILL crashes — control-APK differential test prepared

**Problem**: User reports mod-v3 (2-instruction patch) also instant-closes on Android 12.

**Exact root cause**: Undetermined — but v3's crash means either (1) the modded SWF is rejected even when semantically minimal (ffdec re-serializes the whole DoABC tag on `-replace`; AIR 51.2 may dislike something in that rewrite), (2) the game/AIR performs a signing-key integrity check (all three mods are debug-key signed; original is vendor-signed), or (3) the ORIGINAL APK never ran on this device either (never verified by user!). Alignment/packaging fully RULED OUT.

**Files changed**:
- Added `swf_work/make-control.ps1`, `swf_work/check-align.ps1`
- Added **`HeroFighterX-control.apk`** — differential test build: original APK, original SWF, ONLY old signatures stripped + re-signed with our debug key (zipalign verified, v1+v2+v3)
- `memory.md` (this entry)

**Verification**: check-align.ps1 output: `libCore.so` & `libysshared.so` dataOff identical in original/v3/control, all %16384==0; dex/arsc/libs previously verified MD5-identical in v3. `adb devices` → still no device connected.

**Not done/remaining**:
- User to test: (a) does the UNMODIFIED original run on the phone? (b) does control run? Decision tree: original fails → device/incompatible-baseline problem, modding irrelevant; control fails but original runs → signature-integrity check (locate + patch the check); control runs but v3 fails → SWF serialization issue → next fix = surgical byte-level patch of the method body's code array in the raw DoABC (keep ALL other ABC bytes identical; only edit the 2 push instructions + code_size + crossing branch offsets; pushint 60000 costs +2 bytes per site).
- adb logcat capture remains the fastest full diagnosis if user connects the phone.

**Final status**: HeroFighterX-control.apk ready for user differential test; awaiting results or logcat.

---

## Entry — 2026-11-04 (7): v4 — byte-spliced ABC into pristine SWF (control test isolated culprit to FFDec's SWF writer)

**Problem**: User confirmed: **original APK runs fine AND control (re-signed, unmodified SWF) runs fine** ⇒ signing/packaging exonerated; the crash was introduced by FFDec **re-saving the whole SWF** in v2 (abcss recompile) and v3 (`-replace` ABC rewrite) — FFDec's SWF-level re-serialization produces a file AIR 51.2 refuses at load.

**Exact root cause (working theory)**: When FFDec saves, it re-emits every tag from its parsed model (may drop/reorder per-runtime minutiae beyond the ABC). Fix: never let FFDec write the file — splice only the new DoABC tag bytes into the original file's byte stream.

**Files changed**:
- Added `swf_work/splice-abc.ps1` — raw SWF tag walker + DoABC (tag code 82) replacement. SWF tag header format is `(TagType << 6) | Length`, 0x3F sentinel + u32 for long tags (initial 12/4 split guess was wrong; RECT = ceil((4*Nbits+5)/8) bytes). Original: nbits=16, tagsStart=21, DoABC at 0x02010f9c.
- Added `swf_work/v4.swf` — original SWF bytes with ONLY the DoABC payload replaced by v3b's (patched) one; FileLength header field fixed; verified: 1 diff byte outside tag region = the length field itself; ffdec re-export of v4.swf confirms it parses and contains exactly the 2 `pushint 60000` edits.
- Added `swf_work/make-v4.ps1`, **`HeroFighterX-mod-v4.apk`** (zip-swap of v4.swf into original APK, sigs stripped, zipaligned, signed v1+v2+v3, same debug key → updates over control without uninstall)
- `memory.md` (this entry)

**Verification**: uber VERIFY: zipalign + signature [v1,v2,v3] OK. v4.swf delta vs original: +1 byte total (= the 2-instruction edit's reassembled body size). All other game content bit-identical to original file (byte-level diff of the SWF stream outside the DoABC tag: 0).

**Not done/remaining**: Device test of v4 by user. If v4 crashes anyway → ABC content itself (ffdec's re-serialization of the pool/multinames) is the problem → next approach: raw byte-patch inside the ORIGINAL DoABC payload (locate `25 00 11 E8 03` pushbyte0+pushshort1000 signature, patch code array in place, fix code_size u30 + crossing s24 branch displacements + tag/file lengths manually). If v4 works → consider consolidating this splice method as the standard pipeline for SWF mods in this workspace.

**Final status**: `HeroFighterX-mod-v4.apk` delivered for device test.

---

## Entry — 2026-11-04 (8): v4 crashed → P1 confirmed likely; diag v5null + raw-patch plan (v6)

**Problem**: User: v4 (pristine SWF bytes + spliced ffdec ABC) still crashes. Control worked ⇒ only the ABC block's origin matters now: ffdec's ABC *serializer* vs. the 60000-values themselves.

**Exact root cause (leading theory P1, strong)**: `diff-abc.ps1` proved FFDec's `-replace` rewrote **58% of the ABC's bytes** (792,254 of 1.36MB) — a full pool/section re-serialization, not a surgical edit. This ABC is version 46.0 with **LONG-pool encoding** (pool entry kind 0xFF observed at payload offset 81; ints count=358, no uints) — ffdec's writer evidently re-emits structures AIR 51.2's AVM2 dislikes (possibly the 0xFF long-string handling / pool layout).
  MapSites.java (READ-only, via ffdec API): original pool contains **INT[330]=60000**, INT[224]=50000, INT[209]=1000, INT[71]=60; doubles: no 60000.0. body 280 (LoadGameSaveData) codeBytes.len=3223. ffdec exposes `MethodBody.codeBytes` (private) and `Constants.constant_int` (HashArrayList) — used via reflection.

**Files changed**:
- `swf_work/diff-abc.ps1`, `swf_work/findraw/Find60.java` (raw pool parse attempt; ABC data starts at payload+5: 16.46; discovered kind 0xFF = long-literals), `swf_work/findraw/MapRaw.java`, `swf_work/findraw/MapSites.java`
- `swf_work/body_null.pcode` (unmodified body 280 slice), `swf_work/v5null-ffdec.swf`, `swf_work/v5.swf` (pristine bytes + ffdec-reserialized ABC, ZERO semantic edits, delta 0)
- **`HeroFighterX-diag-v5null.apk`** — diagnostic build (signed v1/v2/v3)
- `swf_work/make-v5.ps1`, `swf_work/splice-abc-v5.ps1`
- `memory.md` (this entry)

**Verification**: v5 splice reported delta-0 file size and 0 diffs outside DoABC; uber signature verified. v5null deliberately contains NO value edits — it isolates the re-serialization variable.

**Not done/remaining**:
- User tests v5null: crash ⇒ P1 confirmed (writer is poison) ⇒ build **v6 = raw byte-patch of the ORIGINAL ABC** (no ffdec writing at all): site1 `11 E8 03`→`12 CA 02` (pushint idx330=60000, size-preserving 3B; VERIFY operand convention first by locating All50's existing `pushint 50000` bytes: candidate `12 E0 01` vs `12 E1 01`); site2 `A3 A6 05 25 00`→`... 12 CA 02` (+1B ⇒ adjust crossing s24 branches +1/-1 by direction, code_size +1 (varint stays 2B, 3223→3224), tag len +1, FileLength +1); then load v6 through ffdec READ to confirm it parses and shows exactly the two edits.
- v5null runs ⇒ P2 (values) — reconsider (unlikely).
- Opcode/branch inventory for body 280 will come from ffdec's parsed instruction list (next MapSites iteration: probe AVM2Code getters, instruction fields `commandInfo/displacement/operands`).

**Final status**: Diagnostic `HeroFighterX-diag-v5null.apk` delivered for user test; raw-patch v6 fully designed, pending v5null verdict.

---

## Entry — 2026-11-04 (10): v5null RAN ⇒ writer relocated body; USER RESCOPED to task-1-only; shipped `HeroFighterX-unlock.apk` = 1-byte raw patch

**Problem**: v5null (ffdec re-serialized, zero value edits) runs fine on device ⇒ -replace's replaced-body relocation/appending is what AIR rejects (diff-45.ps1: v4 vs v5null differ ONLY in tag-tail runs + 1-byte shifts ⇒ replaced body emitted at tail, not in place). User directive: **task 1 only — unlock all heroes from start; level changes deferred.**

**Exact root cause (crash family, final)**: FFDec `-replace` writes the modified method body at the ABC tail (bodies-array reference moved) — mobile AIR 51.2 rejects that layout. Plain serialization is safe; pool edits never happened (60000 dedup untestable — moot now).

**Fix pattern (the shipped patch)**: single raw byte flip in the PRISTINE file — no size/offset/pool/serialization changes:
- Body header search: `98 02 08 0B 03 04 97 19` (method 280, maxstack 8, locals 11, scopes 3/4, code_size 3223) found at **file offset 34157513**; code starts +8; `MethodBody.codeBytes` equals that file region (verified `true`).
- Instruction mapping via Locate.java (read-only ffdec model): instrs carry `definition.toString()`, `operands:int[]`, `address` = byte offset in codeBytes. Site: fresh-init loop `_loc3_[_loc5_] = 0` = instruction #285 `pushbyte 0` at rel **706**.
- **KEY FINDING — this ABC v46 uses the NEW opcode number block**: getlocal_3=`D3`, getlocal=`62`, pushbyte=`24`, pushshort=`11`(observed via pushshortS16 at rel 688?? unconfirmed — earlier classic-table guesses A3/A6/66 produced 0 hits; actual context bytes `D3 62 05 24 00 61` ⇒ setproperty=`61`). All earlier pattern misses explained. Classic-ISO patterns must not be assumed in this workspace.
- Patch: abs 34158228 `00`→`01` ⇒ every hero (except slot 0, still exp 1000/lv1) starts with exp 1; game's merge rule `c>0 ⇒ state="a"` unlocks all. Heroes start at level floor(1/1000)=0 — task 2 (levels) deferred by user.

**Files changed**:
- `swf_work/findraw/Locate.java` (+ `instrs280.txt` dump), `swf_work/probe-unlock.ps1`, `swf_work/patch-unlock.ps1`, `swf_work/diff-45.ps1`, `swf_work/make-unlock.ps1`
- `swf_work/v6.swf`, **`HeroFighterX-unlock.apk`** (root; same debug key → installs over mods)
- `memory.md` (this entry)

**Verification**: whole-file byte diff original↔v6 = exactly 1 (at 34158228); context pattern `D3 62 05 24 00 61` unique in 35 MB (1 hit); ffdec re-export of v6: 44189 lines, exactly ONE semantic diff `pushbyte 0`→`pushbyte 1`, zero label changes; APK dex/arsc/libCore MD5-identical to original; uber signature verified [v1,v2,v3].

**Not done/remaining**: Device test of HeroFighterX-unlock.apk (expect opens normally — surrounding code is byte-identical to the running v5null/original; only the constant operand differs). If OK and user proceeds with task 2 (level 60): raw-edit site #277 `pushshort 1000` (rel 688, 3B) → pushint-family referencing existing int idx 330; MUST first decode the new-table opcode by finding a known `pushint`-class instruction in instrs280.txt (definition.toString + operands [330] or value 60000) elsewhere; branch fixups avoided by size-preserving swap (confirm operand width from a real example first).

**Final status**: `HeroFighterX-unlock.apk` delivered (task 1 only, per user). Task 2 gated on device confirmation.

---

## Entry — 2026-11-09 (11): shipped `HeroFighterX-modified.apk` = unlock + (1) allow choosing computer's heroes w/ auto alternate costume + (2) PLAYER-ONLY infinite MP

**Request**: New `HeroFighterX-modified.apk` based on the unlock mod (preserve all-heroes-unlocked). Two rule changes: (1) revoke the ban on selecting the heroes the computer picks; when mirrored, the computer's copy must wear a DIFFERENT existing costume (outfits already in game — reuse, don't create). (2) Player hero MP never decreases no matter how often used consecutively — **PLAYER SIDE ONLY; AI MP behavior unchanged** (user-confirmed).

**Approach**: raw byte-patch of `v6.swf` (the unlock SWF; size-preserving unlock flip keeps all offsets valid). NO ffdec writing (crash family avoided). ffdec used READ-ONLY for instruction mapping + verification.

**Change 1 — allow mirror hero selection (1-byte flip)**:
- `Global.not_allow_choose_enemy` is the sole gate on the selection bans (MainTimeline gates 10088/10987/11012 all `&& Global.not_allow_choose_enemy`). It is set true ONLY in `SetRuleParameters` else-branch.
- Body 180 `SetRuleParameters` (codeStart 34124322): instr 158 `pushtrue` (opcode **0x26**, this ABC's swapped true/false block) at rel 361 / **abs 34124683**, context `5E C1 2A 26 61 C1 2A` (findproperty[5441]/pushtrue/setproperty[5441], multiname 5441 = not_allow_choose_enemy). Flip **0x26→0x27** (pushfalse) ⇒ flag always false ⇒ selection allowed.
- Costume differentiation needs NO patch: already wired — `gamesetup_hero_assigned_to[hero]!=null` triggers `temps += "__3"` (MainTimeline 12182/13854/14216) and in-battle roster converts __3→"d"/__4→"e"/__0→"a" (13852-13881). Fires automatically once mirror selection is permitted.

**Change 2 — player-only infinite MP (18-byte INSERT + branch fixups)**:
- Body 1551 `Game.ObjH.Run` (codeStart 34459577, codeLen 27689). Shared buff block `if(mpu>0){--mpu; mp=mMp}` at rel 17761-17797 (mpu is a card/item buff applied to arbitrary objects incl. AI ⇒ cannot repurpose it without changing AI).
- INSERT 18 bytes at rel **17798** (abs 34477375), right after the mpu block, before `st+=2.5`: `60 A4 02` getlex con[292] / `24 00` pushbyte 0 / `0F 09 00 00` ifnge +9 (skip if con<0) / `5E BD 02` findproperty mp[317] / `60 C5 01` getlex mMp[197] / `68 BD 02` initproperty mp[317]. Semantics: `if(con>=0){mp=mMp}` every frame. con>=0 = player; con<0 = AI skips ⇒ AI byte-identical behavior, mpu never driven negative.
- **Branch fixups** (1046 existing S24 branches, NO lookupswitch): shiftSource(B)=B+(B>=17798?18:0); shiftTarget(T)=T+(T>17798?18:0) (strict > so branches targeting the insertion label land on the new block); newDisp=shiftTarget(B+4+oldDisp)-(shiftSource(B)+4). Only 1 displacement actually changed (the single crossing branch); ifngt@17766 stays +28 (lands on inserted block). 
- Length fields: code_size varint **A9 D8 01 → BB D8 01** (27689→27707, stays 3 bytes, at abs 34459574); DoABC tag (type 82, hdr@33623964, long-form len field@33623966) 1363510→1363528; SWF FileLength@4 35001258→35001276. FWS uncompressed ⇒ raw splice valid.

**Opcode reminders confirmed this session**: pushtrue=0x26, pushfalse=0x27 (swapped vs classic); ifnge=0x0F (jumps if <), ifngt=0x0E; getlex=0x60, findproperty=0x5E, initproperty=0x68, setproperty=0x61; branch S24 disp measured from instruction END. con=multiname[292] (`60 A4 02`), mp=[317] (`BD 02`), mMp=[197] (`C5 01`).

**Files changed**:
- `swf_work/findraw/{Dump,Names,TagProbe,Patch,Verify}.java` (read-only probes + raw patcher + branch-boundary verifier)
- `swf_work/{make-modified,verify-apk,hash-check}.ps1`, `swf_work/dump_mod/{body180,body1551}.txt`
- `swf_work/mod.swf` (35001276 bytes), **`HeroFighterX-modified.apk`** (root; same debug key ⇒ installs over unlock/other mods)
- `memory.md` (this entry)

**Verification**:
- Verify.java re-parse of mod.swf: body1551 codeLen 27707, **1047 branches, invalidTargets=0** (every branch target lands on an instruction boundary — gold-standard fixup check); body180 codeLen 3096 unchanged, 132 branches invalidTargets=0, instr158 now `27 pushfalse`. Baseline v6 body1551 also invalidTargets=0 (check is meaningful). Inserted block confirmed at rel 17798-17815 exactly as designed.
- Change1 context `5E C1 2A 26 61 C1 2A` unique in 35 MB (1 hit).
- APK: embedded SWF byte-identical to mod.swf; 314 entries, non-SWF changed/missing/added=0; SHA-256 of classes.dex/resources.arsc/AndroidManifest.xml/libCore.so/libysshared.so all SAME as original; only SWF (+18B) + META-INF differ. zipalign -c -p 4 PASS (4k-page). apksigner: v1/v2/v3 verified, cert SHA-256 **1e08a903…b5953** (identical to unlock ⇒ overlay install).

**Not done/remaining**: Device test on Android 12 (no emulator here). Expect: opens normally (raw-patch family, constant pool unchanged, all length fields + branch targets verified); mirror matches now selectable with computer wearing alternate costume; player MP stays full, AI MP unchanged. If crash: re-examine the +18 insertion (only structural change vs the proven 1-byte unlock) — but branch-boundary verification passed cleanly.

**Final status**: `HeroFighterX-modified.apk` delivered (unlock + mirror-select + player-only infinite MP), pending user device confirmation.

---

## Entry — 2026-11-13 (12): shipped `HeroFighterX-cards.apk` = unlock + all cards owned (127 each); user device-tests ONE change at a time (the combined modified.apk CRASHED)

**Context**: User reported `HeroFighterX-modified.apk` (the 18-byte MP insertion build) **crashes on open**. Directive: test changes one at a time; each new build must keep all heroes unlocked (baseline = `v6.swf` / `HeroFighterX-unlock.apk`, the proven-working build). Prime suspect for the crash: the Change-2 18-byte **insertion** (the only non-size-preserving edit ever made) — the 1-byte selection flip is same-category as the working unlock.

**New request (cards)**: player has ALL cards from the start (no earning/achieving by playing) + can use them without running out. AI unchanged.

**Card system (located in decompiled AS3 + FFDec model)**:
- `Global.cards_num:Array = [1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]` (Data.Global:332) = per-card-type remaining uses (20 types). Consumed **once per match-start** in `MainTimeline.GameSetupRun` (source ~12901 `--Global.cards_num[gamesetup_card]`); `>0` gate at ~12899, use-gate at `CardListRun` ~11868; count==0 grays out in list (~11489). Persisted via SharedObject `heroFighterX` `cards_num`; validator in `LoadGameSaveData` (body 280) resets all to 0 if any value > 999 (source ~9916).
- Multiname `cards_num` = **5488** (varint `F0 2A`); card_use/consumption is via `getproperty[5488]`.

**Patch (single-byte-flip category ONLY — deliberately NO insertion, to avoid re-triggering the crash)**:
- The `cards_num` default array literal lives in body **178** (Global static init, codeStart **34081105**, codeLen 42880). It builds 20 values with pushbyte + dups: positions 0–3 = `24 01` (1), positions 4–19 = `24 00` (0); `56 14` newarray 20 + `61 F0 2A` setproperty cards_num at **34082252**.
- 8 distinct pushbyte **value** bytes flipped to **0x7F (127)**: abs **34082225, 34082229** (were 01) and **34082231, 34082235, 34082239, 34082243, 34082247, 34082251** (were 00) ⇒ `cards_num = [127 × 20]`.
- Size **unchanged** (0 delta); anchor `56 14 61 F0 2A` unique (1 hit); base = **v6.swf** so the unlock byte (34158228=01) is preserved.
- Result: all 20 card types owned from first launch, 127 charges each, consumed 1/match ⇒ 127 matches per card = effectively unlimited for normal play. (Truly-infinite "never decrement" NOT done — the decrement site in GameSetupRun could not be cleanly isolated to a safe 1-byte flip, and a growth-based fix risks the >999 reset; kept out to honor one-safe-change-at-a-time.)

**Files**: `swf_work/{patch-cards,make-cards}.ps1`, `swf_work/findraw/FindBodyAt.java`, `swf_work/dump_cards/body4230.txt`, `swf_work/mod_cards.swf` (35,001,258 B), **`HeroFighterX-cards.apk`** + `.idsig` (root).

**Verification**: FFDec re-parse of mod_cards.swf body178 ⇒ all pushbytes now `[127]`, codeLen 42880 unchanged, invalidTargets=0. Embedded SWF byte-identical to mod_cards.swf; unlock byte=01 AND 8 card bytes=7F present; classes.dex/resources.arsc/AndroidManifest.xml/libCore.so/libysshared.so SHA-256 SAME as original; zipalign -c -p 4 OK; apksigner v1+v2+v3(+v4 via .idsig) verified, cert SHA-256 1e08a903…b5953 (overlay-install over unlock).

**Remaining**: user device-tests `HeroFighterX-cards.apk`. If it RUNS ⇒ confirms the byte-flip pipeline is safe and isolates the modified.apk crash to the MP insertion. Next safe candidates (one per build): mirror-select 1-byte flip; then MP re-attempted as a size-preserving or carefully-isolated change. NOTE: 127/card may be a soft cap if the user genuinely needs unbounded — revisit the decrement then.

---

## Entry — 2026-11-11 (12): Created report.md (full technical record of the unlock build)

**Problem**: User asked for a `report.md` in the workspace root recording everything done to create `HeroFighterX-unlock.apk` — what was changed, what was edited, and why.

**Exact root cause**: Not a bug — documentation request.

**Files changed**:
- Added `report.md` (workspace root) — complete engineering report scoped to the unlock build: starting point & tool inventory; the discovered unlock/level mechanics (`pow_c`, `exp > 0 ⇒ unlocked`, `lv = floor(exp/1000)`); the full build iteration (v1 apktool+abcss → v2 surgical SWF swap → v3 p-code replace → re-signed control → v4 byte-splice → v5null diagnostic) with the crash cause proven for each stage (final: FFDec `-replace` relocates the replaced method body to the block tail, which mobile AIR 51.2 rejects; plain re-serialization is tolerated); the shipped fix = a single raw byte flip at file offset 34,158,228 (`0x00→0x01`, unique context `D3 62 05 24 00 61`, inside method body #280's fresh-save init loop at body offset 706 — note the ABC v46 non-standard opcode block); verification matrix; packaging/signing steps; expected on-device behavior; deliberate scope limit (level-60 task deferred); artifact map.
- `memory.md` (this entry)

**Verification**: Report content cross-checked against memory.md entries 1–11 and the files actually present on disk (offsets, versions, paths). No binary or content files modified in this step. Note: this entry was initially inserted above entry 11 by mistake; corrected — the stray block was removed and re-appended here (only my own content was touched; entries 1–11 are unmodified).

**Not done/remaining**: Per entry 11 (Nov 9), later builds (`HeroFighterX-modified.apk`) already extended the unlock base with mirror-select + player-only infinite MP and await device confirmation; the original task-2 "level 60 start" remains gated on user confirmation. `report.md` intentionally documents only the `HeroFighterX-unlock.apk` creation as requested.

**Final status**: `report.md` delivered next to `HeroFighterX-unlock.apk`; change log current through entry 12.







