

---

## Entry - 2026-11-14 (3): v11 PLAYER-ONLY UNLIMITED STAMINA - human player stamina refilled to max every frame (`HeroFighterX-combo-stamina.apk`)

**Problem**: User request (mod: unlimited stamina). User chose PLAYER-ONLY (enemies/AI keep normal stamina), instructed to back up v10 first.

**Mechanics analysis (corrections to earlier notes)**:
- Stamina = ObjH field `st` (Number), max = `mSt`. Costs are private static consts `stJumpDeducted=100`, `stDashDeducted=150`, `stRollDeducted=150` (cinit at ObjH.pcode lines 241-249), multiplied by per-character `spt.st_rate`. 15 drain sites use these consts (CheckJump/CheckDash/CheckRoll/CheckRollAfterLand/CheckDashAfterLand/CheckSomerSault/A_somersault/CheckBreakFall/A_lie), 2 run-drain sites in `A_run` (`st -= 2.5*st_rate+2.5`, or `/STQ` while holding item).
- IMPORTANT correction: regen is NOT only in A_lie. `Run()` has a universal per-frame regen at AS3 line 8644: `st += 2.5 + st_s*st_s/800; ++st_s; if(st > mSt) st = mSt;` (pcode lines ~39730-39758; `st_s` is the regen accelerator, reset to 0 by every drain). Gates: `st < cost*st_rate` blocks dash/jump/roll; run forcibly stops at `st == 0`.
- `con >= 0` <=> human-controlled instance (AI = -1). Per-frame player-only block found in `Run()` at AS3 8447-8452:
  `if(con >= 0) { this.gox = ix; this.goz = iz; this.gor = bt_region; }` (network/command sync point, inside `else` of `if(world.inputIgnored)`, i.e. every normal gameplay frame).

**Patch design (player-only via hijack, NOT global)**:
- Swap the player-only per-frame write `this.goz = iz` with `this.st = this.mSt` -> player stamina refilled to max EVERY frame: run never stops (st==0 never true), dash/jump/roll gates always pass, stamina bar stays full. Enemies keep normal behavior.
- `goz` safety analysis: goz is read ONLY in AI decision funcs (AiApproach/AiReturn/godz at AS3 10413-10651, 12367-12532) and vsMode respawn position (7199/7583, only when `goAI == cmd_Stay || cmd_GoThere`, which never applies to the human player; vsMode player respawn uses the rebornNearHero branch). For the player instance goz is write-only; leaving it at spawn value has no observable effect. The player's gox/gor writes remain intact (used by respawn 7198 and World bt_reg_q 3710).
- Byte-perfect same-length swap (7 bytes): `[D0 60 mn(iz) 68 mn(goz)]` -> `[D0 60 mn(mSt) 68 mn(st)]`. Encodings harvested from the game's own `st = mSt` regen cap (ObjH.pcode 39756-39758): getlex mSt = `60 C6 01` (mn 454), initproperty st = `68 E7 03` (mn 999); original getlex iz = `60 93 03` (mn 403), initproperty goz = `68 A5 0F` (mn 1957). All public QName(PackageNamespace("")) multinames.
- Disambiguation: an identical `gox/goz/gor` block exists in an AI function (pcode 47560-47569) but WITHOUT the `getlex con; pushbyte 0; ifnge +21` guard in front - the 18-byte context `0F 15 00 00 | D0 60 91 03 68 A4 0F | D0 60 93 03 68 A5 0F` (ifnge+gox-write+goz-write) is unique in the whole 35 MB SWF (1 hit). Note: opcode ifnge = 0x0F (not 0x1C - the ifn* family sits at 0x0C-0x0F, jump at 0x10).
- StProbe.java confirmed: unique hit, body 1551 (Run, codeLen 27689), codeStart 34459577 (fullUnique), ifnge operand = 21, goz-write triple abs = 34475301.

**Patch (v11 = v10 + same-length 7-byte swap; 4 bytes actually differ)**:
- abs 34475301-34475307: `D0 60 93 03 68 A5 0F` -> `D0 60 C6 01 68 E7 03` (this.goz = iz  ->  this.st = mSt).
- Backup created BEFORE patching per user instruction: `swf_work/v10-backup.swf` (SHA256 C22030A4AC18AD0299465FB2A76DF702FEB8A778568C2DCCCF10A61FE7EDA9D7, byte-identical to v10.swf).
- PS gotcha (cost 30 min): PowerShell array literal `@($gz+2, $gz+3)` mis-parses commas (binds as $gz + (2,$gz)) -> op_Addition on Object[] error. Use explicit parens `@(($gz+2), ...)`.

**Files changed**:
- `swf_work/v10-backup.swf` (backup), `swf_work/findraw/StProbe.java` (instruction-sequence probe + multiname harvest)
- `swf_work/patch-mod3.ps1` -> `swf_work/v11.swf` (v10 + 7-byte swap; verifies 18-byte context unique, offset exact, diff = exactly 4 bytes at 34475303/304/306/307)
- `swf_work/make-combo-stamina-apk.ps1` -> **`HeroFighterX-combo-stamina.apk`** (root): SWF entry swapped to v11.swf, META-INF stripped, uber-apk-signer zipalign+sign v1/v2/v3
- `memory.md` (this entry)

**Verification**:
- patch script: context unique (1 hit), offset exact (34475301), whole-file diff v10->v11 = exactly 4 bytes (34475303, 34475304, 34475306, 34475307).
- ffdec re-export `-selectclass Game.ObjH` v10 vs v11: 13,410 lines, EXACTLY 1 diff: Run() line 8633 `this.goz = iz;` -> `this.st = mSt;`. All previous mods untouched.
- APK: SWF entry byte-verified == v11.swf; classes.dex / resources.arsc / libCore.so byte-identical to original; uber VERIFY: zipalign + signature [v1,v2,v3]; cert SHA256 `1e08a903...b5953` identical (installs OVER, save preserved). Final SHA256 `b4b727efd5a72f4d3673049dd486ebef0cf5f37701152b446ac3e96104ca1997`.

**Data-clear mystery (user reported needing to clear data for combo-select)**: user answered "Enemy heroes still blocked" before clearing. Analysis still says the flag is runtime-computed (save-independent). Most likely cause: game process not fully restarted after update (game open in Recents during install). Advice given: after installing, fully close the game from Recents, then launch; test next update WITHOUT clearing data and report.

**Not done/remaining**: Device test by user (expected: player stamina bar always full, endless run/dash/jump/roll; enemies still tire normally). Next mod: MP - override ALL mp rules, player unlimited MP in all matches/modes (user confirmed scope).

**Final status**: `HeroFighterX-combo-stamina.apk` delivered - awaiting user device test.
