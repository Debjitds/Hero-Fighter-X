# report.md — Complete Technical Record: How `HeroFighterX-unlock.apk` Was Created

**Report date:** November 11, 2026
**Work performed:** November 3–4, 2026
**Workspace:** `d:\2026 Projects\Game`
**Deliverable:** `HeroFighterX-unlock.apk` (workspace root)
**Requirement implemented (as re-scoped by the owner):** *"Unlock all heroes from the beginning"* — and **only** that. The second requirement (every hero starting at level 60, player side only) is deliberately **not** included yet; it waits for confirmation that this build runs. The full change history is also kept in `memory.md` (chronological entries; the unlock build is covered through entry 10).

---

## 1. Starting point

| Item | Detail |
|---|---|
| Input file | `HeroFighterX_FullVer-armv8.apk` (58,084,189 bytes) |
| Package name | `air.com.martialstudio.herofighterx1` |
| Game | "Hero Fighter X" v1.091 by Martial Studio, **Adobe AIR 51.2 app** |
| Target device | Android 12 (arm64-v8a) |
| Method guide | GitHub skill repo `SimoneAvogadro/android-reverse-engineering-skill`, cloned to `.android-reverse-engineering-skill\` (its workflow: fingerprint → decompile → analyze manifest → trace logic; adapted for Windows/PowerShell) |

### Tools installed (all inside/next to the workspace, nothing else changed on the PC)
| Tool | Version | Purpose | Location |
|---|---|---|---|
| Java | 1.8.0_503 (pre-existing, JRE only — **no javac**) | run all JARs | system |
| apktool | 2.12.1 (last Java-8-compatible line) | initial APK decompile / resource inspection | `tools\apktool\apktool.jar` (+ `.bat` wrapper) |
| JPEXS FFDec | 26.4.0 (winget `JPEXS.FFDec`) | SWF decompilation, p-code export/replace, read-only Java API (`ffdec_lib.jar`) | `C:\Program Files (x86)\FFDec\` |
| uber-apk-signer | 1.3.0 (patrickfav) | zipalign + v1/v2/v3 re-signing with its embedded debug key | `tools\uber-apk-signer.jar` |
| Eclipse Batch Compiler (ecj) | 3.24.0 | compile our helper Java tools (because only a JRE exists on this PC) | `tools\ecj.jar` |
| adb | via winget `Google.PlatformTools` | prepared for logcat diagnostics (never needed in the end) | WinGet packages folder |

---

## 2. Analysis phase — how the game actually works

### 2.1 Decompile with apktool
```
java -jar tools\apktool\apktool.jar d HeroFighterX_FullVer-armv8.apk -o HeroFighterX-decompiled -f
```
Output: `smali/`, `res/`, decoded `AndroidManifest.xml`, `assets/`, `lib/`.

**Key finding (per the skill's "Phase 0 fingerprint" rule):** the Java/smali layer is *only* the Adobe AIR runtime wrapper + ad SDKs (Chartboost, AdColony, Google Ads, MilkMan). Decompiling the Java is useless for gameplay logic. The entire game lives in one file:

```
assets\HeroFighterX_FullVer.swf   — 35,001,258 bytes, uncompressed ("FWS"), unencrypted
```

### 2.2 SWF decompilation
FFDec exported **873 ActionScript 3 classes** (`-export script`). Game code concentrated in:
- `Data.Global` (11,953 source lines) — hero roster + save/load logic
- `HeroFighterX_fla.MainTimeline` — UI/gameflow
- `Game.World`, `Storys.*` — battle/story

### 2.3 The unlock/level mechanism (all confirmed by reading decompiled code)
`Data.Global.pow` is the hero table. One entry per hero, e.g.:
```
pow["lucas"] = { "i":1, "hp0":500, "str0":500, "lv":1, "exp":0, "state":"a", "c":1000, "lc":1, ... }
pow["drew"]  = { "i":2, ..., "state":"l", "c":0, ... }        // "l" = locked
```
Persistence: Flash `SharedObject` named `heroFighterX` (file `heroFighterX.sol` on the phone) with two arrays:
- `pow_c[i]` — cumulative **exp** per hero (indexed by `i-1`)
- `pow_lc[i]` — per-hero **level cap**

Startup function `Global.LoadGameSaveData(so)`:
1. **Fresh-save branch** (only when `so.data["pow_c"]` doesn't exist — i.e. first launch after install): initializes `pow_c[0] = 1000` and loops `pow_c[1..99] = 0`.
2. **Merge loop** (always): for each hero — **if saved `c > 0` → `state = "a"` (unlocked), `lv = floor(c / 1000)`; else → `state = "l"` (locked)**.

So the game's *own* rules mean:
> **exp > 0 ⇒ unlocked. level 60 ⇔ exp = 60000.**

Other confirmed facts:
- This APK is the paid build: `Global.full_version = true` → premium/level-cap UI clamps are inert.
- **AI enemies do not use `pow` at all** — their strength comes from stage scripts (`GetStageLevel` → `playing_lv`). Changing `pow` can never buff the AI. (Important for requirement #2: player-only.)
- Battle exp gain also recomputes `lv = floor(c/1000)` (in `MainTimeline`), so exp/level must stay consistent.
- The game's constant pool **already contains the integer 60000** (index 330 of the int list), plus 1000 (#209), 50000 (#224), 60 (#71).

### 2.4 The two edit points inside `LoadGameSaveData` (fresh-save init)
```
site 1:  pow_c[0] = 1000        // hero slot 0 (lucas) — leave alone, already unlocked lvl 1
site 2:  for i in 1..99: pow_c[i] = 0    // ← THE unlock switch: 0 = locked, >0 = unlocked
```

---

## 3. Iteration history — every build, what changed, and the outcome

This is the honest debugging trail; each step is also logged in `memory.md`.

### v1 — `HeroFighterX-mod.apk` ❌ crashed on launch
- **Method:** edited decompiled `Data.Global` source: patched `CountHeroNo()` to force *every* hero to `c=60000, lv=60, state="a"` at startup; FFDec recompiled **the entire class from ActionScript source** (`-importScript`, abcss compiler); then rebuilt the APK with `apktool b`; signed.
- **Two mistakes:** (a) apktool's rebuild renumbered resources (`resources.arsc` 185,348 → 196,180 bytes) while the AIR loader looks up original IDs; (b) full-class source recompile of a 12k-line class is inherently risky bytecode-wise.

### v2 — `HeroFighterX-mod-v2.apk` ❌ crashed
- **Fix attempt for (a):** stopped rebuilding with apktool entirely. New method (used for all later builds): copy the **original APK**, delete only the `assets/HeroFighterX_FullVer.swf` zip entry, add the patched SWF back, strip old `META-INF` signature files, zipalign + sign with uber-apk-signer (v1+v2+v3, embedded debug key). Verified `classes.dex`, `resources.arsc`, `libCore.so` byte-identical (MD5) to the original.
- Still crashed ⇒ suspicion moved to **FFDec's recompiled class** (v1 logic re-applied via the same full-class recompile).

### v3 — `HeroFighterX-mod-v3.apk` ❌ crashed
- **New method — "minimal p-code patch":** instead of recompiling from source, exported the class's **p-code** (disassembled bytecode), edited exactly **2 instructions** in `LoadGameSaveData`'s fresh branch (`pushshort 1000` → `pushint 60000`, `pushbyte 0` → `pushint 60000`), and used FFDec's `-replace` to reassemble only that method body.
- Finding the right slot took its own tooling (`FindBody.java` — a Java probe compiled with ecj against FFDec's library): GUI-style method-body IDs aren't in CLI exports; trait-order guessing hit the wrong slot first. The probe walks FFDec's parsed traits (`ScriptInfo.traits`, `ClassInfo.static_traits`, `InstanceInfo.instance_traits`) and resolves names → **`LoadGameSaveData` = method body index 280**.
- Verification at the time looked perfect (re-export showed exactly 2 semantic diffs). Still crashed.

### Differential diagnosis (no phone needed) ❌→✅
1. **Control build** `HeroFighterX-control.apk` = untouched original contents, only re-signed with our debug key. → **Owner tested: RUNS.** ⇒ Signing/alignment/packaging 100% exonerated.
2. **Byte diff of the ABC blocks** (`diff-abc.ps1`): FFDec's `-replace` output differs from the original ABC in **58% of its bytes** — it re-serializes the whole block.
3. **v4** = pristine SWF bytes with *only* FFDec's rewritten bytecode block spliced in (`splice-abc.ps1`; needed the correct SWF tag format: header = `(type<<6)|len`, long-tag sentinel `0x3F` + u32; DoABC2 = tag 82 at file offset 0x02010F9C). → **Still crashed.**
4. **v5null** `HeroFighterX-diag-v5null.apk` = the *same* splice pipeline but with **zero value edits** (pure round-trip). → **Owner tested: RUNS.**

### Final root cause of the whole crash saga
Comparing v4 vs v5null byte-by-byte (`diff-45.ps1`) revealed that FFDec's `-replace` does **not** write the reassembled method back in place — it emits the replaced body at the **tail** of the block and repoints the table. Desktop FLDec/GUI tooling tolerates that; **mobile AIR 51.2's loader does not** (instant death), whereas FFDec's *plain* re-serialization (v5null) is tolerated. ⇒ **Any edit made through FFDec's file-writing pipeline is unusable for this game. Only in-place raw byte editing is safe.**

---

## 4. THE FINAL PATCH — how `HeroFighterX-unlock.apk` was made

Per the re-scoped goal (unlock only), the patch is the physically smallest one possible.

### 4.1 What was changed — exactly one byte
| | |
|---|---|
| File | `assets/HeroFighterX_FullVer.swf` inside the APK |
| Byte offset | **34,158,228** (0x20925D4) |
| Change | `0x00` → `0x01` |
| Size delta | **0** (nothing moves anywhere) |
| Game meaning | fresh-save init loop `pow_c[i] = 0` becomes `pow_c[i] = 1` ⇒ every hero slot starts with exp 1 ⇒ merge rule `exp > 0` unlocks **all heroes** on first launch |

### 4.2 How the offset was found (reproducible steps)
1. **Locate the method body in the raw file.** The AVM2 `method_body` record for body #280 has a unique 8-byte header: `98 02` (method index 280, varint) `08` (maxstack) `0B` (11 locals) `03 04` (scope depths) `97 19` (code length 3223, varint). Found at file offset **34,157,513** — exactly one match. The code array is the 3223 bytes right after it. Confirmed `codeBytes == fileRegion` (true), so the file bytes are the real instruction stream.
2. **Map instructions to byte offsets.** `Locate.java` (compiled with `ecj` because the PC has no javac) loads the SWF through FFDec's library **read-only** and dumps all 1,290 instructions of body #280 with their byte `address`, name and operands to `swf_work\instrs280.txt`.
3. **Identify the target instruction.** In the dump: instruction **#285 = `pushbyte 0` at code offset 706**, whose neighbors are exactly the source pattern `getlocal3 / getlocal 5 / pushbyte 0 / setproperty` (the fresh-init loop). Site-1 (`pushshort 1000` at offset 688) sits 18 instructions earlier — matching the source order.
4. **Critical discovery — non-standard opcode numbering.** This ABC (version 46.0, modern AIR) uses a **newer opcode block**: getlocal_3 = `0xD3` (not classic `0xA3`), getlocal = `0x62`, pushbyte = `0x24`, setproperty = `0x61`. Verified directly from the file window: `... D3 62 05 | 24 00 | 61 ...`. (Earlier classical-ISO pattern searches returned zero hits for exactly this reason.)
5. **Uniqueness guard.** The 6-byte context `D3 62 05 24 00 61` was searched across the whole 35 MB file: **1 hit**. Only the operand byte of that instruction was flipped.
6. **Tooling:** `swf_work\patch-unlock.ps1` performs context checks before/after the byte, aborts on any mismatch, writes `v6.swf`, then diffs it against the pristine file and reports: **exactly 1 differing byte at 34,158,228.**

### 4.3 Post-patch verification (all passed)
| Check | Result |
|---|---|
| Whole-file byte diff original ↔ `v6.swf` | 1 byte (the operand) |
| FFDec re-parses `v6.swf` (well-formedness) | OK, loads cleanly |
| p-code re-export diff of `Data.Global` (44,189 lines) | **exactly 1 semantic line**: `pushbyte 0` → `pushbyte 1`; zero label/offset churn (size unchanged ⇒ nothing relocated) |
| APK internals vs original: `classes.dex`, `resources.arsc`, `lib/arm64-v8a/libCore.so` | MD5-identical (untouched) |
| zipalign + signature | verified v1+v2+v3, debug cert `CN=Android Debug`, SHA256 `1e08a903…b5953` |

### 4.4 Packaging (same safe pipeline as the working control)
1. Copy `HeroFighterX_FullVer-armv8.apk` → `HeroFighterX-unlock.apk`
2. Open zip in update mode (PowerShell/.NET), delete entry `assets/HeroFighterX_FullVer.swf`, recreate it with `v6.swf` (deflate, as originally), delete old `META-INF/CERT.SF|CERT.RSA|MANIFEST.MF`
3. `java -jar tools\uber-apk-signer.jar -a HeroFighterX-unlock.apk --overwrite` (built-in zipalign 33.0.2 page-aligns the uncompressed `.so` files; signs v1+v2+v3)
4. Scripts kept: `swf_work\patch-unlock.ps1`, `swf_work\make-unlock.ps1`

---

## 5. Expected behavior on the phone

- Install **over** any previous mod build (same debug key — no uninstall needed). **Then clear app data** (Settings → Apps → Hero Fighter X → Storage → Clear data) so the fresh-save path actually runs; the patch only affects first-initialization values.
- On next first launch: **every hero selectable** (no "???"), all starting at **level 0 with 1 exp** (Lucas as before: level 1). They level normally through battle exp (`lv = floor(exp/1000)`).
- AI opponents: completely untouched (stage-script driven).
- Story stages, gems, ads, everything else: unchanged — the file differs from the original by one byte.
- Because the signature differs from the Play Store build, official updates can't install over the mod (uninstall mod → reinstall from Play Store restores that).

## 6. Known caveat / deliberate scope limits

- **Level 60 was intentionally NOT included** (owner's step-by-step instruction). When confirmed, task 2 uses the same raw-edit route: replace the two init pushes with a *size-preserving* push of the pool constant 60000 (int index 330; the new-table pushint opcode must first be sampled from an existing instruction in `instrs280.txt` to confirm operand width) — no FFDec file-writing, ever.
- Heroes at level 0 are a brand-new state the game rarely shows; if that misbehaves it's not the unlock path breaking (the code is byte-identical elsewhere) — it's the missing task 2.
- FFDec `-replace` / `-importScript` / `apktool b` are all **banned for this file** going forward (each demonstrated to break mobile AIR here — details in §3 and `memory.md`).

## 7. Artifact map (everything still on disk)

| Path | What |
|---|---|
| `HeroFighterX-unlock.apk` | **the deliverable** |
| `HeroFighterX_FullVer-armv8.apk` | pristine input (never modified) |
| `HeroFighterX-decompiled\` | apktool working copy (historical; do **not** rebuild with apktool) |
| `swf_work\v6.swf` | the 1-byte-patched SWF inside the deliverable |
| `swf_work\HeroFighterX_FullVer.orig.swf` | SWF extracted from the pristine APK (patch base) |
| `swf_work\as3\`, `swf_work\pcode3\`, `swf_work\instrs280.txt` | decompiled sources, p-code dump, body-280 instruction map |
| `swf_work\patch-unlock.ps1`, `make-unlock.ps1`, `check-align.ps1`, `diff-*.ps1`, `splice-abc.ps1` | verification + pipeline scripts |
| `swf_work\findraw\*.java` | FindBody / Locate / MapSites / RawPatch probes (compiled via `tools\ecj.jar`) |
| `swf_work\*.swf` (v2–v5null) | failed/diagnostic builds kept as evidence |
| `tools\` | apktool, uber-apk-signer, ecj |
| `memory.md` | append-only change log (this build: entries 1–10; later work follows in later entries) |

## 8. One-paragraph summary

The game is an Adobe AIR app whose whole logic lives in one SWF. Heroes unlock purely by having more than 0 stored experience, and levels are `exp/1000`. The safe way to ship "unlock all" is therefore a **single byte** — changing the fresh-save default from 0 to 1 — edited **directly in the original file's bytes** at offset 34,158,228 after proving, through four crashing builds and a control experiment, that every available tool's file-*writing* path (apktool rebuild, FFDec source recompile, FFDec p-code replace) produces bytecode layouts that desktop tools accept but mobile AIR 51.2 rejects on launch. The result differs from the developer's original file by exactly one byte inside one asset, verified by whole-file diff, bytecode re-export, and signature/alignment checks.
