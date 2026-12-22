

---

## Entry — 2026-11-14: v9 TRAINING MOD — training unlocked from start in every act + 4h cooldown removed (`HeroFighterX-combo-training.apk`)

**Problem**: User request (after combo.apk confirmed working on device): unlock TRAINING mode from the beginning in every act, and remove its 4-hour cooldown so it is playable unlimited times. STANDING RULE (user-demanded): the new build must work with the user's EXISTING save (not just fresh-init paths), and must keep ALL previous mods — built on top of v8 combo SWF, `HeroFighterX-combo.apk` untouched.

**Exact root cause / analysis**:
- Training = mode 7 (`C.mode_training`), one stage per act in `Global.stage_setting[act][7]`. Unlock state = `Global.stages[act][7]` (0=locked, 1=unlocked), persisted in SharedObject via `SaveStages`.
- Per-act requirement flag = `stage_setting[act][7][0][2]`: acts 1-6 already `-1`, act 0 = `s_mission` (requires mission round 3). DECOMPILED stage_setting normalized diff v8->v9 confirmed the ONLY change in the entire 41,717-char literal is act-0 entry `[1,1,s_mission,3,...]` -> `[1,1,-1,-1,...]`; the 32 differing decompiled lines were pure reflow of that one change. Acts 7-8 have no training stage at all (left alone).
- Auto-unlock hook (MainTimeline ~7813, runs at EVERY map load for all acts `i <= act_reached`, once per session per act): `if stages[i][j]==0 && stage_setting[i][j] != null && length>0 && [0][2]==-1 -> stages[i][j]=1; SaveStages` => patching the DATA makes the game's own auto-unlock grant training on EXISTING saves the first time each act's map loads. No save-merge patch needed.
- Cooldown: after winning a training round, MainTimeline win handler does `Global.training_date = new Date(); training_date.seconds += 14400;` (+ `CoreMobile.futureTimeSeconds(14400)` local notification). Availability checks compare `Math.floor((training_date - now)/1000) <= 0` (available) / `> 0` (cooling) at MainTimeline 7763/7962/8647/9165/15848/15949. Flipping `add`->`subtract` makes `seconds -= 14400` => date always lands in the PAST => every `<=0` check passes (available) and every `>0` check fails (no active cooldown), forever, on any save.
- Cosmetics intentionally left: `trainingwillunlock` alert + the 4h local notification still fire after training (harmless). Act progression (`act_reached`) untouched — training appears per-act as acts are reached.

**Patch (v9 = v8 + 4 bytes, all size-preserving; v8 combo offsets untouched: 34158228, 34161237, 34161340)**:
- Site T (unlock): abs 34084970 (Global cinit body 178, codeStart 34081105, training-entry instr addr 3865): `getlex s_mission` `60 84 2B` -> `pushbyte -1, nop` `24 FF 02`. Context pattern (incl. enemy pushstrings z_woman01=8235 / z_bandit01=8225 / z_swordsman01=8220 / z_sorcerer01=8219 / z_villager01=8236, village2=8089, newarray 0x56 counts 5/0/1/8) unique in 35 MB (1 hit).
- Site C (cooldown): abs 34720673 (MainTimeline win handler; `pushshort 14400` = `25 C0 70` @34720670): `add` 0xA0 -> `subtract` 0xA3. Pattern `25 C0 70 A0` unique in file (1 hit), confirmed by following `setproperty seconds` (`61 C0 3D`).
- Opcode notes: newarray = 0x56 (NOT 0x75/0x55); pushbyte/pushshort/pushstring/getlex/dup/nop/add/subtract = standard AVM2 (0x24/0x25/0x2C/0x60/0x2A/0x02/0xA0/0xA3).

**Files changed**:
- `swf_work/findraw/TrainScan.java` + `TrainDump.java` — raw-byte pattern scanner + instruction dumper with file-offset mapping (codeBytes full-match), used to locate both sites.
- `swf_work/patch-training.ps1` -> `swf_work/v9.swf` (v8 + 4 bytes; verifies context windows, uniqueness of both patterns in 35 MB, exact expected offsets, final diff = exactly 4 bytes at 34084970/71/72 + 34720673).
- `swf_work/make-combo-training-apk.ps1` -> **`HeroFighterX-combo-training.apk`** (root): original APK, SWF entry swapped to v9.swf, old META-INF stripped, uber-apk-signer zipalign+sign v1/v2/v3.
- `memory.md` (this entry).

**Verification**:
- patch script: patterns unique (1 hit each), offsets exact, whole-file diff v8->v9 = exactly 4 bytes.
- ffdec re-export `-selectclass Data.Global,HeroFighterX_fla.MainTimeline` v8 vs v9: MainTimeline = exactly 1 diff (`training_date.seconds += 14400` -> subtract flip; ffdec renders as `/= 14400` — semantically correct). Data.Global: stage_setting literal normalized (whitespace-stripped) — ONLY change `s_mission`->`-1` at act-0 training entry; suffix after the change bit-identical. No other semantic change anywhere.
- APK: SWF entry byte-verified == v9.swf (35,001,258); `classes.dex`, `resources.arsc`, `lib/arm64-v8a/libCore.so` byte-identical to original; uber VERIFY: zipalign verified + signature [v1,v2,v3]; cert SHA256 `1e08a903...b5953` identical to unlock/card/combo builds (installs OVER without uninstall; save preserved). Final SHA256 `235034233e9795291ec4f47d6c9ffb8d5fa4630b981d1aea9913084a8646ec80`.

**Not done/remaining**: Device test by user. Expected: training icon available in every act already reached (on the existing save — granted automatically when each act's map loads after update), playable unlimited times with no 4h wait. Heroes unlocked + cards unlimited unchanged. Cosmetic: 4h local notification + unlock alert may still appear after training.

**Final status**: `HeroFighterX-combo-training.apk` delivered — awaiting user device test.
