package Data
{
   import Game.*;
   import NetworkData.ManList;
   import flash.display.Stage;
   
   public class GamePlay
   {
      
      public static var world:World;
      
      public static var ztage:Stage;
      
      public static var manlist_i:int;
      
      public static var bgm_rank_to_play:int;
      
      private static var temptroop:Bt_troop;
      
      public function GamePlay()
      {
         // method body index: 415 method index: 415
         super();
      }
      
      public static function Init(param1:int, param2:int, param3:Stage) : void
      {
         // method body index: 410 method index: 410
         var _loc4_:Spt = null;
         var _loc5_:ObjH = null;
         var _loc6_:ObjH = null;
         var _loc7_:ManList = null;
         var _loc8_:int = 0;
         var _loc9_:Number = NaN;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         if(G.skip_load)
         {
            return;
         }
         if(Global.playing_mode == C.mode_training)
         {
            Global.playing_lv = Global.last_lv / 1000;
         }
         _loc9_ = Global.playing_lv + Global.lv_adjust;
         if(Global.playing_act == 0)
         {
            _loc9_ -= 0.7;
         }
         else if(Global.playing_act == 1)
         {
            _loc9_ -= 0.6;
         }
         else if(Global.playing_act == 2)
         {
            _loc9_ -= 0.5;
         }
         else if(Global.playing_act == 3)
         {
            _loc9_ -= 0.4;
         }
         else if(Global.playing_act == 4)
         {
            _loc9_ -= 0.3;
         }
         else if(Global.playing_act == 5)
         {
            _loc9_ -= 0.2;
         }
         ztage = param3;
         World.ztage = param3;
         if(world != null)
         {
            world.ReleaseAll();
            world = null;
         }
         _loc8_ = 0;
         while(_loc8_ < Global.manlist.length)
         {
            _loc7_ = Global.manlist[_loc8_] as ManList;
            _loc7_.ResetKey();
            _loc8_++;
         }
         World.player_time = 0;
         World.player_c = 0;
         world = new World(param1,param2);
         world.FillKeys0();
         world.FillKeys();
         Global.ssf = -1;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         world.SetBg(Global.bg[Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][7][0]]);
         var _loc17_:int = world.left;
         var _loc18_:int = world.right;
         G.keyC_hide = true;
         G.keyC_whole = 1;
         if(Global.playing_mode == C.mode_battle)
         {
            Global.gameMode = "battle";
            Global.storyMode = false;
            Global.battleMode = true;
            Global.vsMode = false;
            Global.smart_defense = false;
            Global.smart_defense = true;
            G.keyC_hide = false;
         }
         else if(Global.playing_mode == C.mode_duel || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_tutorial)
         {
            Global.gameMode = "vs";
            Global.storyMode = false;
            Global.vsMode = true;
            Global.battleMode = false;
            if(world.bg.w2 > 1920)
            {
               _loc17_ = (world.bg.w2 - 1920) / 2;
               _loc18_ = _loc17_ + 1920;
            }
         }
         else if(Global.playing_mode == C.mode_vs)
         {
            Global.gameMode = "vs";
            Global.storyMode = false;
            Global.vsMode = true;
            Global.battleMode = false;
            if(world.bg.w2 > 2880)
            {
               _loc17_ = (world.bg.w2 - 2880) / 2;
               _loc18_ = _loc17_ + 2880;
            }
         }
         else if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
         {
            Global.gameMode = "story";
            Global.storyMode = true;
            Global.vsMode = false;
            Global.battleMode = false;
            Global.storyLevel = _loc9_;
         }
         else if(Global.playing_mode == C.mode_story)
         {
            Global.gameMode = "story";
            Global.storyMode = true;
            Global.vsMode = false;
            Global.battleMode = false;
            Global.storyLevel = _loc9_;
         }
         _loc15_ = _loc17_ + 600;
         _loc16_ = _loc18_ - 600;
         if(Global.playing_mode == C.mode_duel || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_tutorial || Global.playing_mode == C.mode_training)
         {
         }
         ObjH.hp_recover = 0;
         ObjH.mp_recover = 0;
         ObjH.st_recover = 0;
         _loc8_ = 0;
         while(_loc8_ < Global.manlist.length)
         {
            _loc7_ = Global.manlist[_loc8_] as ManList;
            _loc7_.herokill = 0;
            _loc7_.soldierkill = 0;
            _loc7_.hpattack = 0;
            _loc7_.exp = 0;
            _loc7_.butpress = 0;
            _loc7_.lost = 0;
            _loc7_.mlo = null;
            _loc7_.charid = "";
            _loc7_.mlos = [];
            _loc7_.commander = -1;
            _loc7_.newly_take_over = false;
            _loc7_.exist = false;
            _loc7_.i = _loc8_;
            _loc7_.shownUp = false;
            _loc8_++;
         }
         world.mliOurBackup = [];
         manlist_i = 0;
         _loc8_ = 0;
         while(_loc8_ < Global.gamesetup_hero.length)
         {
            _loc12_ = Global.gamesetup_hero[_loc8_];
            _loc5_ = world.CreateObjH(_loc12_,0,_loc8_ == 0 ? 0 : -1,_loc8_ == 0 ? 0 : -1,_loc8_ == 0 ? (Global.gamesetup_hero.length == 1 ? _loc15_ : int(_loc15_ + 100)) : int(_loc15_ - 100),Math.random() * (world.bg.botY2 - world.bg.topY2 - 400) * 0.3 + world.bg.topY2 + 200,0,null);
            _loc5_.invC = -40;
            if(Global.playing_mode == C.mode_battle)
            {
               _loc5_.bt_team = 0;
            }
            if(!Global.full_version && Global.pow[_loc12_].lc >= 0)
            {
               if(Global.pow[_loc12_].c > Global.pow[_loc12_].lc * 1000)
               {
                  Global.pow[_loc12_].c = Global.pow[_loc12_].lc * 1000;
               }
            }
            if(Global.pow[_loc12_] == null)
            {
               _loc5_.lv = _loc9_;
            }
            else if(Global.pow[_loc12_].state != "a")
            {
               _loc5_.lv = 1;
            }
            else
            {
               _loc5_.lv = Global.pow[_loc12_].c / 1000;
            }
            _loc7_ = Global.manlist[manlist_i] as ManList;
            _loc7_.exist = true;
            _loc7_.mlo = _loc5_;
            _loc7_.charid = _loc5_.spt.id;
            _loc7_.level = _loc5_.lv;
            _loc7_.team = _loc5_.team;
            _loc7_.id_string = _loc12_;
            _loc5_.ml = _loc7_;
            if(_loc8_ > 0)
            {
               _loc5_.listenAllHuman = true;
               if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training)
               {
                  _loc5_.goAI = ObjH.cmd_KeepClose;
                  _loc5_.commanderObj = (Global.manlist[0] as ManList).mlo;
               }
               if(Global.battleMode)
               {
                  _loc5_.goAI = ObjH.cmd_KeepClose;
                  _loc5_.commanderObj = (Global.manlist[0] as ManList).mlo;
               }
            }
            if(_loc8_ == 0)
            {
               _loc5_.LabelBig = 60;
            }
            _loc7_.cid = 0;
            _loc7_.con = _loc5_.con;
            ++manlist_i;
            if(_loc5_.lv < _loc9_)
            {
               if(Global.act_reached == 0)
               {
                  _loc5_.lv = (_loc9_ * 6 + _loc5_.lv * 4) / 10;
               }
               else if(Global.act_reached == 1)
               {
                  _loc5_.lv = (_loc9_ * 4 + _loc5_.lv * 6) / 10;
               }
               else if(Global.act_reached == 2)
               {
                  _loc5_.lv = (_loc9_ * 2 + _loc5_.lv * 8) / 10;
               }
               if(Global.playing_mode == C.mode_training)
               {
                  _loc5_.lv = (_loc9_ * 2 + _loc5_.lv) / 3;
                  if(_loc5_.lv < _loc9_ - 4)
                  {
                     _loc5_.lv = _loc9_ - 4;
                  }
               }
            }
            else if(_loc5_.lv > _loc9_)
            {
            }
            _loc5_.SetLevel(_loc5_.lv);
            if(Global.player_backup > 0 && _loc8_ >= Global.gamesetup_hero.length - Global.player_backup)
            {
               world.obj.splice(world.obj.indexOf(_loc5_),1);
               world.objZ.splice(world.objZ.indexOf(_loc5_),1);
               _loc5_.inObj = false;
               _loc5_.inObjZ = false;
               _loc5_.listenAllHuman = true;
               world.mliOurBackup.push(manlist_i - 1);
               _loc7_.shownUp = false;
            }
            else
            {
               _loc7_.shownUp = true;
               world.human_num = 1;
               if(_loc8_ > 0)
               {
                  G.keyC_hide = false;
               }
            }
            _loc8_++;
         }
         if(!Global.storyMode && Global.playing_mode != C.mode_tutorial)
         {
            _loc8_ = 0;
            while(_loc8_ < Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5].length)
            {
               _loc12_ = Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5][_loc8_];
               if(Global.gamesetup_hero_assigned_to[_loc12_] != null || _loc12_ == "eason0" && Global.gamesetup_hero_assigned_to["eason"] != null || _loc12_ == "eason" && Global.gamesetup_hero_assigned_to["eason0"] != null)
               {
                  _loc12_ += "__3";
               }
               else if(_loc12_ == "livermore__0" && Global.gamesetup_hero_assigned_to["livermore"] != null)
               {
                  _loc12_ = "livermore__4";
               }
               _loc13_ = _loc12_;
               if(_loc12_.length > 4 && _loc12_.substring(_loc12_.length - 3,_loc12_.length) == "__3")
               {
                  _loc12_ = _loc12_.substring(0,_loc12_.length - 3);
                  _loc14_ = "d";
               }
               else if(_loc12_.length > 4 && _loc12_.substring(_loc12_.length - 3,_loc12_.length) == "__4")
               {
                  _loc12_ = _loc12_.substring(0,_loc12_.length - 3);
                  _loc14_ = "e";
               }
               else if(_loc12_.length > 4 && _loc12_.substring(_loc12_.length - 3,_loc12_.length) == "__0")
               {
                  _loc12_ = _loc12_.substring(0,_loc12_.length - 3);
                  _loc14_ = "a";
               }
               else
               {
                  _loc14_ = null;
               }
               _loc5_ = world.CreateObjH(_loc12_,1,-1,-1,_loc16_,Math.random() * (world.bg.botY2 - world.bg.topY2 - 400) * 0.3 + world.bg.topY2 + 200,1,null);
               _loc5_.invC = -40;
               if(Global.playing_mode == C.mode_battle)
               {
                  if(Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][8] == null)
                  {
                     _loc5_.bt_team = 1;
                  }
                  else
                  {
                     if(Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][8][_loc8_] == null)
                     {
                        trace("GamePlay error, [8][" + _loc8_ + "] not found");
                        throw new Error("ml Something went wrong");
                     }
                     _loc5_.bt_team = Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][8][_loc8_];
                  }
               }
               if(Global.playing_mode == C.mode_tournament)
               {
                  if(Global.playing_act <= 1)
                  {
                     _loc5_.lv = _loc9_;
                  }
                  else if(Global.playing_act == 2)
                  {
                     _loc5_.lv = _loc9_ - 0.4999 + _loc8_ / Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5].length;
                  }
                  else if(Global.playing_act <= 5)
                  {
                     _loc5_.lv = _loc9_ - 0.9999 + _loc8_ / Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5].length * 2;
                  }
                  else if(Global.playing_act >= 6)
                  {
                     _loc5_.lv = _loc9_ - 1.4999 + _loc8_ / Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5].length * 3;
                  }
               }
               else
               {
                  _loc5_.lv = _loc9_;
               }
               if(_loc8_ >= Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5].length - Global.enemy_backup || _loc8_ > 0 && Global.playing_mode == C.mode_tournament)
               {
                  world.obj.splice(world.obj.indexOf(_loc5_),1);
                  world.objZ.splice(world.objZ.indexOf(_loc5_),1);
                  _loc5_.inObj = false;
                  _loc5_.inObjZ = false;
                  world.objComputerBackup.push(_loc5_);
               }
               else
               {
                  _loc11_ = G.GetCharBGMRank(_loc12_,_loc14_);
                  if(_loc11_ > _loc10_)
                  {
                     _loc10_ = _loc11_;
                  }
               }
               if(Global.playing_mode == C.mode_battle)
               {
                  _loc10_ = 0;
               }
               if(_loc14_ != null)
               {
                  _loc5_.SetApp(_loc14_);
               }
               _loc7_ = Global.manlist[manlist_i] as ManList;
               _loc7_.exist = true;
               _loc7_.mlo = _loc5_;
               _loc7_.charid = _loc5_.spt.id;
               _loc7_.level = _loc5_.lv - Global.lv_adjust;
               _loc7_.team = _loc5_.team;
               _loc7_.id_string = _loc13_;
               _loc7_.cid = 0;
               _loc7_.con = _loc5_.con;
               _loc5_.ml = _loc7_;
               _loc7_.shownUp = _loc5_.inObjZ;
               if(Global.playing_mode == C.mode_battle)
               {
                  _loc7_.team = _loc5_.bt_team;
               }
               ++manlist_i;
               _loc5_.SetLevel(_loc5_.lv);
               if(Global.battleMode)
               {
                  _loc5_.commanderObj = _loc5_;
               }
               if(Global.fastskip == 6)
               {
               }
               _loc8_++;
            }
         }
         if(Global.fastskip == 6)
         {
            Global.fastskip = 7;
         }
         bgm_rank_to_play = _loc10_;
         if(Global.battleMode)
         {
            Init_BattleMode();
         }
         G.GameLogLater_Go();
      }
      
      public static function StartBgm() : void
      {
         // method body index: 411 method index: 411
         var _loc1_:String = null;
         if(Global.playing_act == 0)
         {
            if(Global.playing_mode == C.mode_duel)
            {
               if(Global.playing_round <= 1)
               {
                  G.PlayBGM("06.mp3");
               }
               else
               {
                  G.PlayBGM("01.mp3");
               }
            }
            if(Global.playing_mode == C.mode_battle)
            {
               if(Global.playing_round == 0)
               {
                  G.PlayBGM("15.mp3");
               }
               else
               {
                  G.PlayBGM("12.mp3");
               }
            }
            return;
         }
         if(Global.playing_mode == C.mode_mission || Global.playing_mode == C.mode_training || Global.playing_mode == C.mode_story)
         {
            G.PlayBGM("off");
         }
         if(!(G.bgm_soundChannel != null && G.bgm_soundTransform != null && G.bgm_rank == bgm_rank_to_play && G.bgm_soundChannel.position < G.bgm_sound.length * 0.5 && G.bgm_looped == 0))
         {
            if(Global.playing_mode == C.mode_duel || Global.playing_mode == C.mode_battle || Global.playing_mode == C.mode_tutorial || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_vs)
            {
               do
               {
                  _loc1_ = Global.bgms[bgm_rank_to_play][Math.floor(Math.random() * Global.bgms[bgm_rank_to_play].length)];
               }
               while(bgm_rank_to_play < 2 && G.last_bgm[bgm_rank_to_play] == _loc1_);
               G.PlayBGM(_loc1_,bgm_rank_to_play);
            }
         }
      }
      
      public static function Draw() : void
      {
         // method body index: 412 method index: 412
         if(G.skip_load)
         {
            return;
         }
         world.DrawOnStage();
      }
      
      public static function Run() : void
      {
         // method body index: 413 method index: 413
         if(G.skip_load)
         {
            return;
         }
         if(!world.objBgGened)
         {
            if(world.bg == null)
            {
               world.objBgGened = true;
            }
            else
            {
               world.objBgGened = world.bg.GenObjBg(world);
            }
         }
         if(world.KeySynched())
         {
            world.Run();
            if(world.ff && world.playingDrama)
            {
               world.Run();
               if(G.run_on_Mac)
               {
                  world.Run();
                  world.Run();
                  world.Run();
                  world.Run();
                  world.Run();
                  world.Run();
               }
            }
         }
      }
      
      private static function Init_BattleMode() : void
      {
         // method body index: 414 method index: 414
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Bg_team_ai = null;
         var _loc6_:ObjI = null;
         var _loc7_:ObjI = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Number = NaN;
         var _loc11_:ObjH = null;
         var _loc12_:Number = NaN;
         var _loc13_:ManList = null;
         var _loc14_:ManList = null;
         var _loc15_:ManList = null;
         var _loc16_:int = 0;
         var _loc17_:ObjH = null;
         var _loc18_:ObjH = null;
         var _loc19_:ObjH = null;
         var _loc20_:Spt = null;
         var _loc25_:int = 0;
         var _loc26_:String = null;
         var _loc27_:String = null;
         var _loc28_:String = null;
         var _loc30_:Bt_troop = null;
         Global.battleLocalTeam = -1;
         Global.battle3ArmyOrder = 0;
         if(world.bg.id.substr(0,7) == "battle2")
         {
            Global.battleType = 11;
            Global.battleTeamNo = 2;
         }
         else if(world.bg.id.substr(0,7) == "battle3")
         {
            if(Global.enemy_team_ally == 12)
            {
               Global.battleType = 12;
            }
            else
            {
               Global.battleType = 111;
            }
            Global.battleTeamNo = 3;
            if(world.bg.id.substr(0,9) == "battle3sw")
            {
               Global.battle3ArmyOrder = 1;
            }
         }
         else if(world.bg.id.substr(0,7) == "battle4")
         {
            if(Global.enemy_team_ally == 1232)
            {
               Global.battleType = 121;
            }
            else if(Global.enemy_team_ally == 123)
            {
               Global.battleType = 13;
            }
            else if(Global.enemy_team_ally == 1212)
            {
               Global.battleType = 22;
            }
            else
            {
               Global.battleType = 1111;
            }
            Global.battleTeamNo = 4;
         }
         if(world.bg != null)
         {
            MapGadget.InitMiniMapBg(world.bg);
         }
         if(Global.battleType == 11)
         {
            World.bt_team = [0,1,-1,-1];
         }
         else if(Global.battleType == 22)
         {
            World.bt_team = [0,1,0,1];
         }
         else if(Global.battleType == 111)
         {
            World.bt_team = [0,1,2,-1];
         }
         else if(Global.battleType == 1111)
         {
            World.bt_team = [0,1,2,3];
         }
         else if(Global.battleType == 12)
         {
            World.bt_team = [0,1,1,-1];
         }
         else if(Global.battleType == 13)
         {
            World.bt_team = [0,1,1,1];
         }
         else if(Global.battleType == 121)
         {
            World.bt_team = [0,1,2,1];
         }
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            if(_loc1_ < Global.battleTeamNo)
            {
               World.bt_atk_def[_loc1_] = 1;
               if(Global.gamesetup_card == C.card_14 && _loc1_ == 0)
               {
                  World.bt_atk_def[_loc1_] = 1.3;
               }
               World.bt_kill[_loc1_] = 0;
               World.bt_q[_loc1_] = 0;
               _loc2_ = 0;
               while(_loc2_ < 12)
               {
                  World.bt_reg_q[_loc1_][_loc2_] = 0;
                  _loc2_++;
               }
               World.bt_rand_q[_loc1_] = Math.floor((Global.r[Global.rp++ % 5000] as Number) * 20);
               World.bt_money[_loc1_] = 50;
               _loc5_ = world.bg.team_ai[_loc1_] as Bg_team_ai;
               World.bt_at[_loc1_] = world.GetRegionFromPoint((world.bg.keypoint[_loc5_.start_pt] as Bg_keypoint).x,(world.bg.keypoint[_loc5_.start_pt] as Bg_keypoint).z);
               World.bt_tg[_loc1_] = -1;
               World.bt_tg0[_loc1_] = -1;
               World.bt_af[_loc1_] = -1;
               World.bt_tr[_loc1_] = -1;
               World.bt_tr0[_loc1_] = -1;
               World.bt_lose[_loc1_] = false;
               World.bt_half[_loc1_] = false;
               World.bt_exist[_loc1_] = true;
               World.bt_with_human[_loc1_] = false;
               World.bt_troop[_loc1_] = new Array();
               World.bt_ambush_troop[_loc1_] = new Array();
               World.bt_hire_id[_loc1_] = new Array();
               World.bt_hire_price[_loc1_] = new Array();
               World.bt_hired_no[_loc1_] = 0;
               World.bt_hire_h[_loc1_] = new Array();
               World.bt_ambush[_loc1_] = false;
               World.bt_finalblow[_loc1_] = false;
               World.bt_ambush[_loc1_] = false;
            }
            else
            {
               World.bt_exist[_loc1_] = false;
            }
            _loc1_++;
         }
         World.bt_ally_green = 0;
         World.bt_ally_time = 0;
         if(Global.you_can_ally_green)
         {
            World.bt_ally_green = 1;
         }
         if(Global.green_cheat > 0)
         {
            World.bt_ally_green = Global.green_cheat;
         }
         if(World.bt_ally_green > 0)
         {
            World.bt_ally_money = 100;
         }
         _loc1_ = 0;
         while(_loc1_ < world.objZ.length)
         {
            _loc6_ = world.objZ[_loc1_] as ObjI;
            if(_loc6_ != null && _loc6_.ite_type >= C._itemType_flag)
            {
               if(_loc6_.bt_team > -1)
               {
                  _loc6_.team = _loc6_.aTeam = World.bt_team[_loc6_.bt_team];
               }
               if(_loc6_.ite_type == C._itemType_castle)
               {
                  if(_loc6_.bt_team == 0)
                  {
                     if(Global.gamesetup_card == C.card_15)
                     {
                        _loc6_.duraFull = _loc6_.dura0 * 3;
                        _loc6_.dura = _loc6_.dura0 * 3;
                     }
                  }
                  else if(Global.enemy_castle_hp > 1)
                  {
                     _loc6_.duraFull = _loc6_.dura0 * Global.enemy_castle_hp;
                     _loc6_.dura = _loc6_.dura0 * Global.enemy_castle_hp;
                  }
               }
               if(_loc6_.ite_type > C._itemType_flag && _loc6_.ite_type != C._itemType_gate && _loc6_.ite_type != C._itemType_fence)
               {
                  _loc8_ = 99999999;
                  _loc2_ = 0;
                  while(_loc2_ < world.objZ.length)
                  {
                     _loc7_ = world.objZ[_loc2_] as ObjI;
                     if(_loc7_ != null && _loc7_.ite_type == C._itemType_flag && (_loc6_.ite_type != C._itemType_castle || (_loc6_.facing == 0 && _loc7_.x < _loc6_.x || _loc6_.facing == 1 && _loc7_.x > _loc6_.x)))
                     {
                        _loc9_ = Math.abs(_loc7_.x - _loc6_.x) + Math.abs(_loc7_.z - _loc6_.z);
                        if(_loc9_ < _loc8_)
                        {
                           _loc8_ = _loc9_;
                           _loc6_.flagObj = _loc7_;
                        }
                     }
                     _loc2_++;
                  }
                  if(_loc6_.ite_type == C._itemType_castle)
                  {
                     World.bt_castle_obj[_loc6_.bt_team] = _loc6_;
                  }
               }
               if(_loc6_.ite_type == C._itemType_flag)
               {
                  if(_loc6_.bt_team == 0)
                  {
                     _loc6_.SetA(Global.iteHash["flaga"],C._basic,2);
                  }
                  else if(_loc6_.bt_team == 1)
                  {
                     _loc6_.SetA(Global.iteHash["flagb"],C._basic,2);
                  }
                  else if(_loc6_.bt_team == 2)
                  {
                     _loc6_.SetA(Global.iteHash["flagc"],C._basic,2);
                  }
                  else if(_loc6_.bt_team == 3)
                  {
                     _loc6_.SetA(Global.iteHash["flagd"],C._basic,2);
                  }
                  else
                  {
                     _loc6_.SetA(Global.iteHash["flag0"],C._basic,2);
                  }
               }
               if(_loc6_.ite_type == C._itemType_gate || _loc6_.ite_type == C._itemType_fence)
               {
                  _loc6_.attachf = _loc6_.fi;
                  _loc8_ = 99999999;
                  _loc2_ = 0;
                  while(_loc2_ < world.objZ.length)
                  {
                     _loc7_ = world.objZ[_loc2_] as ObjI;
                     if(_loc7_ != null && _loc7_.ite_type >= C._itemType_castle && _loc7_.ite_type <= C._itemType_camp)
                     {
                        _loc9_ = Math.abs(_loc7_.x - _loc6_.x) + Math.abs(_loc7_.z - _loc6_.z);
                        if(_loc9_ < _loc8_)
                        {
                           _loc8_ = _loc9_;
                           _loc6_.attachO = _loc7_;
                        }
                     }
                     _loc2_++;
                  }
                  if(_loc6_.attachO != null)
                  {
                     _loc6_.team = _loc6_.attachO.team;
                     _loc6_.bt_team = _loc6_.attachO.bt_team;
                  }
                  if(_loc6_.bt_team > -1)
                  {
                     _loc6_.fi = _loc6_.attachf + 2 + _loc6_.bt_team * 2 + 1;
                     _loc6_.f = _loc6_.spt.frame[_loc6_.fi] as Frame;
                  }
                  else
                  {
                     _loc6_.fi = _loc6_.attachf + 1;
                     _loc6_.f = _loc6_.spt.frame[_loc6_.fi] as Frame;
                  }
               }
               if(_loc6_.bt_team != 0)
               {
                  if(_loc6_.ite_type == C._itemType_castle || _loc6_.ite_type == C._itemType_mine || _loc6_.ite_type == C._itemType_camp || _loc6_.ite_type == C._itemType_gate || _loc6_.ite_type == C._itemType_fence)
                  {
                     if(Global.playing_act == 0)
                     {
                        _loc10_ = 0.4;
                     }
                     else if(Global.playing_act == 1)
                     {
                        _loc10_ = 0.55;
                     }
                     else if(Global.playing_act == 2)
                     {
                        _loc10_ = 0.65;
                     }
                     else if(Global.playing_act == 3)
                     {
                        _loc10_ = 0.75;
                     }
                     else if(Global.playing_act == 4)
                     {
                        _loc10_ = 0.8;
                     }
                     else if(Global.playing_act == 5)
                     {
                        _loc10_ = 0.9;
                     }
                     else if(Global.playing_act >= 6)
                     {
                        _loc10_ = 1;
                     }
                     _loc6_.duraFull *= _loc10_;
                     _loc6_.dura *= _loc10_;
                     _loc6_.dura0 *= _loc10_;
                  }
               }
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < world.bg.battleteamno)
         {
            _loc11_ = world.CreateObjH("horse",-1,-1,-1,(Global.r[Global.rp++ % 5000] as Number) * (world.bg.w2 - 800) + 400,(Global.r[Global.rp++ % 5000] as Number) * (world.bg.botY2 - world.bg.topY2 - 400) * 0.3 + world.bg.topY2 + 200,Math.floor((Global.r[Global.rp++ % 5000] as Number) * 2),"");
            _loc1_++;
         }
         _loc11_ = null;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < Global.manlist.length)
         {
            _loc13_ = Global.manlist[_loc1_] as ManList;
            _loc13_.herokill = 0;
            _loc13_.soldierkill = 0;
            _loc13_.hpattack = 0;
            _loc13_.exp = 0;
            _loc13_.butpress = 0;
            _loc13_.lost = 0;
            _loc13_.mlos = [];
            _loc1_++;
         }
         var _loc23_:int = 0;
         var _loc24_:Array = [-1,-1,-1,-1];
         _loc1_ = 0;
         while(_loc1_ < Global.manlist.length)
         {
            _loc13_ = Global.manlist[_loc1_] as ManList;
            if(_loc13_.exist)
            {
               _loc13_.mlo.team = _loc13_.mlo.aTeam = World.bt_team[_loc13_.mlo.bt_team];
            }
            if(_loc13_.exist && _loc13_.commander == -1)
            {
               _loc13_ = Global.manlist[_loc1_] as ManList;
               if(_loc13_.exist && _loc13_.team >= 0 && _loc13_.team < 4)
               {
                  if(_loc24_[_loc13_.team] == -1)
                  {
                     _loc24_[_loc13_.team] = _loc23_;
                     _loc23_++;
                  }
               }
            }
            _loc1_++;
         }
         World.bt_soldier_lev = Global.playing_lv + 1;
         var _loc29_:String = null;
         var _loc31_:String = null;
         _loc1_ = 0;
         while(_loc1_ < Global.battleTeamNo)
         {
            _loc28_ = Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][6][_loc1_] as String;
            if(_loc28_ != null)
            {
               _loc31_ = null;
               _loc2_ = 0;
               while(_loc2_ < _loc28_.length)
               {
                  _loc26_ = _loc28_.charAt(_loc2_);
                  if(_loc26_ == "$")
                  {
                     World.bt_money[_loc1_] += 50;
                  }
                  else if(_loc26_ == "*")
                  {
                     World.bt_finalblow[_loc1_] = true;
                  }
                  else if(_loc26_.charCodeAt() >= 48 && _loc26_.charCodeAt() <= 57)
                  {
                     if(_loc31_ == ":")
                     {
                        World.bt_ambush[_loc1_] = true;
                        if((World.bt_ambush_troop[_loc1_] as Array).length == 0)
                        {
                           (World.bt_ambush_troop[_loc1_] as Array).push(_loc26_.charCodeAt() - 48);
                        }
                        else if((World.bt_ambush_troop[_loc1_] as Array)[(World.bt_ambush_troop[_loc1_] as Array).length - 1] is int)
                        {
                           (World.bt_ambush_troop[_loc1_] as Array)[(World.bt_ambush_troop[_loc1_] as Array).length - 1] = (World.bt_ambush_troop[_loc1_] as Array)[(World.bt_ambush_troop[_loc1_] as Array).length - 1] * 10 + _loc26_.charCodeAt() - 48;
                        }
                        else
                        {
                           (World.bt_ambush_troop[_loc1_] as Array).push(_loc26_.charCodeAt() - 48);
                        }
                     }
                  }
                  else if(_loc26_ == "H" || _loc26_ == "h")
                  {
                     _loc29_ = "h";
                  }
                  else if(_loc26_ == "M" || _loc26_ == "m")
                  {
                     _loc29_ = "m";
                  }
                  else if(_loc26_ == "T" || _loc26_ == "t")
                  {
                     _loc29_ = "t";
                  }
                  else if(_loc26_ == ":")
                  {
                     _loc31_ = ":";
                  }
                  else if(_loc26_.charCodeAt() >= 97 && _loc26_.charCodeAt() <= 122 || _loc26_ == "@" || _loc26_ == "^" || _loc26_ == "!")
                  {
                     _loc27_ = _loc26_ == "v" ? "z_villager01" : (_loc26_ == "d" ? "z_dagger01" : (_loc26_ == "b" ? "z_bandit01" : (_loc26_ == "c" ? "z_cavalry01" : (_loc26_ == "i" ? "z_infantry01" : (_loc26_ == "a" ? "z_archer01" : (_loc26_ == "w" ? "z_wrestler" : (_loc26_ == "s" ? "z_sorcerer01" : (_loc26_ == "k" ? "z_sickle01" : (_loc26_ == "z" ? "z_swordsman01" : (_loc26_ == "!" ? "z_iceman" : (_loc26_ == "@" ? "z_skull" : (_loc26_ == "x" ? "z_axeman" : (_loc26_ == "^" ? "z_woman01" : "z_villager01")))))))))))));
                     _loc25_ = _loc26_ == "v" ? 40 : (_loc26_ == "d" ? 40 : (_loc26_ == "b" ? 40 : (_loc26_ == "c" ? 50 : (_loc26_ == "i" ? 50 : (_loc26_ == "a" ? 50 : (_loc26_ == "w" ? 150 : (_loc26_ == "s" ? 300 : (_loc26_ == "k" ? 70 : (_loc26_ == "z" ? 150 : (_loc26_ == "!" ? 100 : (_loc26_ == "@" ? 100 : (_loc26_ == "x" ? 150 : (_loc26_ == "^" ? 100 : 321)))))))))))));
                     if(_loc29_ == "h")
                     {
                        _loc25_ += 50;
                     }
                     if(_loc29_ == "t")
                     {
                        _loc25_ += 150;
                     }
                     if(_loc29_ == "m")
                     {
                        _loc25_ += 150;
                     }
                     _loc30_ = new Bt_troop(_loc27_);
                     _loc30_.troop_type = C._troopType_soldier;
                     _loc30_.h = _loc29_;
                     if(_loc31_ != null)
                     {
                        (World.bt_ambush_troop[_loc1_] as Array).push(_loc30_);
                     }
                     else
                     {
                        World.bt_hire_id[_loc1_].push(_loc27_);
                        World.bt_hire_price[_loc1_].push(_loc25_);
                        World.bt_hire_h[_loc1_].push(_loc29_);
                        _loc30_.id = (World.bt_troop[_loc1_] as Array).length;
                        (World.bt_troop[_loc1_] as Array).push(_loc30_);
                     }
                     _loc30_.refill_price = _loc25_;
                     _loc29_ = null;
                  }
                  _loc2_++;
               }
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < Global.manlist.length)
         {
            _loc13_ = Global.manlist[_loc1_] as ManList;
            _loc13_.rpCheck = [];
            if(_loc13_.exist && _loc13_.commander == -1)
            {
               _loc20_ = _loc13_.mlo.spt;
               _loc13_.number = 1;
               _loc13_.reserved = 0;
               _loc13_.reserved_remain = _loc13_.reserved;
               _loc2_ = 0;
               _loc17_ = _loc13_.mlo;
               _loc17_.invC = -120;
               temptroop = new Bt_troop(_loc13_.mlo.spt.id);
               temptroop.num = 1;
               temptroop.troop_type = C._troopType_hero;
               temptroop.displayName = _loc17_.displayName;
               temptroop.id = (World.bt_troop[_loc13_.team] as Array).length;
               if(_loc17_.team == 0)
               {
                  _loc17_.half_i = _loc1_ < Global.gamesetup_hero.length / 2 - 0.1 ? 2 : 1;
               }
               else
               {
                  _loc17_.half_i = _loc1_ % 2 + 1;
               }
               temptroop.obj_list.push(_loc17_);
               temptroop.refill_price = 100;
               if(temptroop.spt.teamApp)
               {
                  temptroop.refill_price = 10;
                  _loc17_.SetApp(String.fromCharCode(97 + _loc17_.bt_team));
               }
               temptroop.con = _loc13_.con;
               temptroop.cid = _loc13_.cid;
               if(_loc13_.team > 0)
               {
                  temptroop.reserved = 2;
               }
               else
               {
                  temptroop.reserved = 2;
               }
               if(Global.gamesetup_card == C.card_13 && _loc13_.con >= 0)
               {
                  temptroop.reserved = 23;
               }
               (World.bt_troop[_loc13_.team] as Array).push(temptroop);
               _loc17_.bt_troop = temptroop;
               _loc5_ = world.bg.team_ai[_loc13_.team] as Bg_team_ai;
               _loc17_.x = _loc17_.ix = (world.bg.keypoint[_loc5_.start_pt] as Bg_keypoint).x;
               _loc17_.z = _loc17_.iz = (world.bg.keypoint[_loc5_.start_pt] as Bg_keypoint).z;
               if(_loc13_.con < 0)
               {
                  _loc17_.commanderObj = _loc17_;
               }
               else
               {
                  _loc17_.commanderObj = _loc17_;
                  World.bt_with_human[_loc13_.team] = true;
               }
               if(_loc13_.con >= 0 && _loc13_.cid == Global.cid)
               {
                  Global.battleLocalTeam = _loc13_.team;
               }
               if(_loc17_.x < world.bg.w2 / 2)
               {
                  _loc17_.facing = 0;
                  _loc17_.x += 700;
               }
               else
               {
                  _loc17_.facing = 1;
                  _loc17_.x -= 700;
               }
               _loc4_ = 0;
               while(_loc4_ < _loc1_)
               {
                  _loc14_ = Global.manlist[_loc4_] as ManList;
                  if(_loc14_.exist && _loc14_.commander == -1 && _loc14_.mlo != null && _loc14_.team == _loc13_.team && _loc14_.con >= 0)
                  {
                     _loc17_.commanderObj = _loc14_.mlo;
                     break;
                  }
                  _loc4_++;
               }
               _loc13_.mlo = _loc17_;
               _loc13_.charid = _loc17_.spt.id;
               _loc17_.ml = _loc13_;
               if(_loc13_.commander == -1 && _loc13_.con == -1)
               {
                  _loc17_.listenAllHuman = true;
               }
               if(_loc1_ == 0)
               {
                  _loc18_ = world.CreateObjH(_loc20_.id == "sinan" || _loc20_.id == "azrael" ? "horse_monster" : (_loc20_.id == "livermore" ? "horse_triceratops" : "horse"),-1,-1,-1,_loc17_.x,_loc17_.z,_loc17_.facing,"");
                  _loc17_.rid = _loc18_;
                  _loc18_.rod = _loc17_;
                  _loc18_.str = _loc17_.str;
                  _loc18_.team = _loc17_.team;
                  _loc18_.aTeam = _loc17_.team;
                  _loc18_.invC = -120;
                  _loc17_.SetA(C._rid,C._basic,C._stand);
                  _loc18_ = null;
               }
               else if(_loc20_.hasHorse)
               {
                  _loc18_ = world.CreateObjH("horse",-1,-1,-1,_loc17_.x,_loc17_.z,_loc17_.facing,"");
                  _loc18_.SetApp("a");
                  _loc17_.rid = _loc18_;
                  _loc18_.rod = _loc17_;
                  _loc18_.str = _loc17_.str;
                  _loc18_.team = _loc17_.team;
                  _loc18_.aTeam = _loc17_.team;
                  _loc18_.invC = -120;
                  _loc17_.SetA(C._rid,C._basic,C._stand);
                  if(_loc20_.isSoldier)
                  {
                     _loc17_.ownHorse = _loc18_;
                     _loc18_.horseOwner = _loc17_;
                     _loc18_.quiet = true;
                     _loc18_.disableDust = true;
                  }
               }
            }
            _loc1_++;
         }
      }
   }
}

