

---

## Entry - 2026-11-14 (4): v12 UNLIMITED MP (mod 2) - player-only full MP every frame + special-budget rule override (`HeroFighterX-combo-mp.apk`)

**Problem**: User request (final mod): override ALL MP rules - human player gets unlimited MP in ALL matches/modes. User confirmed stamina mod (v11/combo-stamina.apk) works on device (again needed data clear - see entry 3 note; user said "never mind").

**Mechanics analysis**:
- MP = ObjH field `mp` (Number), max `mMp` (= spt.mMp per character, min 500 enforced at troop spawn World 9743/10013 and StoryObjReborn 3021-3024; storyO.mmp can override, e.g. 3000).
- Special-move gate (ObjH Run ~AS3 9200): special allowed only if `!(atgr.mp > mp || hp-cost-blocked || atgr.mp > mMp2)`. Cost applied at 9221/9241 `mp -= atgr.mp` (+ player-only HP cost 9226 - HP rule, NOT touched).
- `mMp2` (Obj.as L290, default 99999) = per-stage special-budget cap; only ever lowered by StoryObjReborn AS3 3035 `if(storyO.mp > 0) this.mMp2 = storyO.mp;` (pcode body 1424: getlocal0; getlex storyO; getproperty mp; setproperty mMp2). Read in gates 9200 (player) and 12172/12191 (AI).
- Regen/drain rules for player (player_mp_stop, player_mp_stop_and_gain_by_attack, player_mp_stop_if_no_hit_for_7s, player_mp_lose_if_no_hit_for_7s, mpBurn, no-regen stages) only matter when mp < mMp - all mooted by refilling mp to mMp every frame.

**Patch design (v12 = v11 + 2 same-length in-place swaps)**:
- Patch A (player-only, 7 bytes @ abs 34475294): inside the SAME `if(con >= 0)` per-frame block of Run() used for v11 stamina (pcode body 1551, ifnge+21 con-guard context, codeStart 34459577): `this.gox = ix` [D0 60 91 03 68 A4 0F] -> `this.mp = mMp` [D0 60 C5 01 68 BD 02]. Encodings harvested from the game's own `mp = mMp` site (ObjH.pcode 39725-39727: findproperty mp = 5E BD 02 mn701, getlex mMp = 60 C5 01 mn453, initproperty mp = 68 BD 02). gox safety = same analysis as goz (entry 3): read only by AI funcs + vsMode respawn under goAI==Stay/GoThere (never player). Block order after both mods: gox->mp, goz->st, gor unchanged.
- Patch B (rule override, 6 bytes @ abs 34423259): StoryObjReborn `mMp2 = storyO.mp` [getlex storyO 60 9E 03 mn926; getproperty mp 66 BD 02] -> `pushshort 30000; nop; nop` [25 B0 EA 01 02 02] => `mMp2 = 30000` always => budget cap can never block a special. Global but it only REMOVES a stage rule (like hero-select flag flip).
- CRITICAL lesson: FFDec decodes pushshort operands sign-extended from 16 bits (pushshort 99999 displayed as -31073 = 99999 - 65536*2... 99999 mod 65536 = 34463 -> s16 = -31073). A negative mMp2 would have blocked ALL specials. Rule: pushshort values must be < 32768. 30000 chosen (positive under every decoding; 10x above any possible special cost since specials can never cost more than mMp which tops out in the low thousands).
- Probe: `findraw/MpProbe.java` (locates con-guard block in v11, harvests mp/mMp/mMp2 encodings, finds setproperty-mMp2 site in body 1424 via multiname scan; ffdec defNames look like "getlexmultinameIndex(U30)"; instruction lists can contain nulls - guard). Gotcha: first version had off-by-one in gor checks (i+9/i+10 instead of i+10/i+11) and isLocal(i+7) instead of i+6 -> 0 hits; instruction `ifnge` def = "ifngeoffset(S24)" (opcode 0x0F).

**Patch (v12 = v11 + 9 differing bytes total)**:
- abs 34475294-34475300: `D0 60 91 03 68 A4 0F` -> `D0 60 C5 01 68 BD 02` (4 bytes differ: 34475296/297/299/300).
- abs 34423259-34423264: `60 9E 03 66 BD 02` -> `25 B0 EA 01 02 02` (5 bytes differ: 34423259..63).

**Files changed**:
- `swf_work/findraw/MpProbe.java` (block locator + multiname harvest + mMp2 site finder)
- `swf_work/patch-mod2.ps1` -> `swf_work/v12.swf` (verifies both contexts unique [1 hit each], exact offsets, diff = exactly 9 bytes at the 9 expected offsets)
- `swf_work/make-combo-mp-apk.ps1` -> **`HeroFighterX-combo-mp.apk`** (root): SWF entry swapped to v12.swf, META-INF stripped, uber-apk-signer zipalign+sign v1/v2/v3
- `memory.md` (this entry)

**Verification**:
- patch script: both patterns unique, offsets exact (34475294 / 34423259), whole-file diff v11->v12 = exactly 9 bytes at the 9 expected offsets.
- ffdec re-export `-selectclass Game.ObjH` v11 vs v12: 13,410 lines, EXACTLY 2 diffs: L3091 `this.mMp2 = storyO.mp;` -> `this.mMp2 = 30000;` and L8632 `this.gox = ix;` -> `this.mp = mMp;`. All previous mods untouched (v11 lines intact).
- APK: SWF entry byte-verified == v12.swf; classes.dex / resources.arsc / libCore.so byte-identical to original; uber VERIFY: zipalign + signature [v1,v2,v3]; cert SHA256 `1e08a903...b5953` identical (installs OVER, save preserved). Final SHA256 `a08233b655d169432266747b00b6ae02558340442b45ca4e43ffcacd69ebfc81`.

**Not done/remaining**: Device test by user (expected: player MP bar always full, all special moves always available in every mode incl. stages that used to restrict/stop MP; AI unaffected). All 3 requested mods now delivered: hero unlock/cards/training/hero-select + player-only unlimited stamina + override-all-rules unlimited MP.

**Final status**: `HeroFighterX-combo-mp.apk` delivered - awaiting user device test.
