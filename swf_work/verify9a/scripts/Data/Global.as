package Data
{
   import Game.C;
   import Game.Obj;
   import Game.World;
   import NetworkData.*;
   import Storys.*;
   import _Android.*;
   import _common.*;
   import flash.display.*;
   import flash.events.*;
   import flash.filesystem.File;
   import flash.filesystem.FileMode;
   import flash.filesystem.FileStream;
   import flash.filters.BlurFilter;
   import flash.filters.DropShadowFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.*;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import mx.core.ByteArrayAsset;
   
   public class Global
   {
      
      public static var so:SharedObject;
      
      public static var update_u:int;
      
      public static var ztage:Stage;
      
      public static var time1:int;
      
      public static var time2:int;
      
      public static var cardtime1:int;
      
      public static var cardtime2:int;
      
      public static var i:int;
      
      public static var ac_trial_c1:int;
      
      public static var ac_trial_c2:int;
      
      public static var ac_trial_c3:int;
      
      public static var tempManList:ManList;
      
      public static var textW:Number;
      
      public static var textH:Number;
      
      public static var c:Object;
      
      public static var p:Object;
      
      public static var pic:BitmapData;
      
      private static var txtXml:XML;
      
      public static var tgdlp:int;
      
      public static var tgdlpi:int;
      
      public static var tgdlpj:int;
      
      public static var randomu:uint;
      
      private static var PNGelapsedTime:int;
      
      private static var PNGreloadTimeLimit:int;
      
      internal static var gL:int;
      
      internal static var gJ:int;
      
      internal static var gX:int;
      
      internal static var gY:int;
      
      private static var tO:Obj;
      
      private static var tObs:Bg_obs;
      
      private static var tAinfo:AttackingInfo;
      
      private static var tempi:int;
      
      // method body index: 178 method index: 178
      public static var isCN:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var temphack:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var this_ver:int = // method body index: 178 method index: 178
      1080;
      
      public static var get_ver:int = // method body index: 178 method index: 178
      1080;
      
      public static var version_string:String = // method body index: 178 method index: 178
      "v1.09";
      
      public static var android_version:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var dir_s:Number = // method body index: 178 method index: 178
      1;
      
      public static var dir_x:Number = // method body index: 178 method index: 178
      0;
      
      public static var dir_y:Number = // method body index: 178 method index: 178
      0;
      
      public static var buttons_s:Number = // method body index: 178 method index: 178
      1;
      
      public static var buttons_x:Number = // method body index: 178 method index: 178
      0;
      
      public static var buttons_y:Number = // method body index: 178 method index: 178
      0;
      
      public static var command_x:Number = // method body index: 178 method index: 178
      0;
      
      public static var command_y:Number = // method body index: 178 method index: 178
      0;
      
      public static var mode_to_choose:int = // method body index: 178 method index: 178
      -1;
      
      public static var stage_to_choose:int = // method body index: 178 method index: 178
      -1;
      
      public static var intro_done:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var tutorial_done:int = // method body index: 178 method index: 178
      0;
      
      public static var referrals:Array = // method body index: 178 method index: 178
      [];
      
      public static var referral_num:int = // method body index: 178 method index: 178
      0;
      
      public static var referral_list_updated:Boolean = // method body index: 178 method index: 178
      false;
      
      public static const beat_period:int = // method body index: 178 method index: 178
      1800;
      
      public static var next_beat_time:Date = // method body index: 178 method index: 178
      new Date(1980,0,1,0,0,0);
      
      public static var need_hard_beat:int = // method body index: 178 method index: 178
      0;
      
      public static var heart_beat_failed_reason:String = // method body index: 178 method index: 178
      "";
      
      public static var op_failed_reason:String = // method body index: 178 method index: 178
      "";
      
      public static var by_code_submitting:String = // method body index: 178 method index: 178
      "";
      
      public static var by_code_failed_reason:String = // method body index: 178 method index: 178
      "";
      
      public static var player_id:String = // method body index: 178 method index: 178
      "";
      
      public static var player_name:String = // method body index: 178 method index: 178
      "";
      
      public static var by_code:String = // method body index: 178 method index: 178
      "";
      
      public static const lc_start:int = // method body index: 178 method index: 178
      5;
      
      public static var act_reached:int = // method body index: 178 method index: 178
      0;
      
      public static var invite_code:String = // method body index: 178 method index: 178
      "";
      
      public static var op_key:int = // method body index: 178 method index: 178
      0;
      
      public static var saved_hold:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var server_op_state:String = // method body index: 178 method index: 178
      "";
      
      public static var toload:int = // method body index: 178 method index: 178
      0;
      
      public static var total_min:Number = // method body index: 178 method index: 178
      0;
      
      public static var total_day:int = // method body index: 178 method index: 178
      0;
      
      public static var total_training:int = // method body index: 178 method index: 178
      0;
      
      public static var total_win:int = // method body index: 178 method index: 178
      0;
      
      public static var total_lose:int = // method body index: 178 method index: 178
      0;
      
      public static var full_version:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var name_changed:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var all_referral_u:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var gained_3_star_by_entercode:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var stage_lv:Array = // method body index: 178 method index: 178
      [];
      
      public static var lv_adjust:Number = // method body index: 178 method index: 178
      0;
      
      public static var lv_last_adjust:Number = // method body index: 178 method index: 178
      0;
      
      public static var last_lv:int = // method body index: 178 method index: 178
      1000;
      
      public static var crazy:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var dv:String = // method body index: 178 method index: 178
      "";
      
      public static var test_fast_finish_stage:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var last_play_date:Date = // method body index: 178 method index: 178
      null;
      
      public static var training_date:Date = // method body index: 178 method index: 178
      null;
      
      public static var next_ad_date:Date = // method body index: 178 method index: 178
      null;
      
      public static var isAdmin:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var energy_date:Date = // method body index: 178 method index: 178
      null;
      
      public static var energy:int = // method body index: 178 method index: 178
      4;
      
      public static var gem:int = // method body index: 178 method index: 178
      300;
      
      public static var ham:int = // method body index: 178 method index: 178
      300 + 9777;
      
      public static var now_date:Date = // method body index: 178 method index: 178
      null;
      
      public static var hero_no:int = // method body index: 178 method index: 178
      -1;
      
      public static const hp_mult:Number = // method body index: 178 method index: 178
      1.2;
      
      public static var summary:Array = // method body index: 178 method index: 178
      [];
      
      public static var fastskip:int = // method body index: 178 method index: 178
      1;
      
      public static var add_hero_when_clear:int = // method body index: 178 method index: 178
      -1;
      
      public static var hire_only:int = // method body index: 178 method index: 178
      -1;
      
      public static var enemy_castle_hp:Number = // method body index: 178 method index: 178
      1;
      
      public static var enemy_die_join_remain:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var not_allow_choose_enemy:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var event_ambush:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var event_final_blow:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var event_enemy_earn_when_someone_out:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var enemy_up_ad:int = // method body index: 178 method index: 178
      0;
      
      public static var enemy_up_money:int = // method body index: 178 method index: 178
      0;
      
      public static var enemy_soldier_hp_x:Number = // method body index: 178 method index: 178
      1;
      
      public static var enemy_soldier_hp_500:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var enemy_backup:int = // method body index: 178 method index: 178
      -1;
      
      public static var player_backup:int = // method body index: 178 method index: 178
      -1;
      
      public static var enemy_team_ally:int = // method body index: 178 method index: 178
      -1;
      
      public static var enemy_hp_x:Number = // method body index: 178 method index: 178
      1;
      
      public static var enemy_attack_x:Number = // method body index: 178 method index: 178
      1;
      
      public static var enemy_start_money:int = // method body index: 178 method index: 178
      -1;
      
      public static var enemy_drain_blood:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var enemy_unlimited_mp:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var you_can_ally_green:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var have_2_troop_only:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var green_cheat:int = // method body index: 178 method index: 178
      0;
      
      public static var enemy_cavalry_only:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var enemy_regen_hp:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var has_drain_effect:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var bt_tl:int = // method body index: 178 method index: 178
      59400;
      
      public static var bt_tl0:int = // method body index: 178 method index: 178
      59400;
      
      public static var time_limit:int = // method body index: 178 method index: 178
      -1;
      
      public static var time_count:int = // method body index: 178 method index: 178
      -1;
      
      public static var get_potion_every_defeat:int = // method body index: 178 method index: 178
      -1;
      
      public static var player_hp_lose_if_no_hit_for_7s:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_mp_stop:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_mp_stop_and_gain_by_attack:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_mp_stop_if_no_hit_for_7s:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_mp_lose_if_no_hit_for_7s:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_mp_lose_when_hit:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_no_jump:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_no_guard:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var enemy_will_ally_at_middle:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var player_fix_money:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var fix_money_amount:int = // method body index: 178 method index: 178
      0;
      
      public static var player_soldier_hp_x:Number = // method body index: 178 method index: 178
      1;
      
      public static var smart_defense:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var recent_bg:Array = // method body index: 178 method index: 178
      [];
      
      public static var recent_enemy:Array = // method body index: 178 method index: 178
      [];
      
      public static var story_gen_char:Array = // method body index: 178 method index: 178
      [];
      
      public static const exte:String = // method body index: 178 method index: 178
      ".spt";
      
      public static var card_allow_at_mode:Array = // method body index: 178 method index: 178
      [[true,true,true,true,true,true,true,true],[true,true,true,true,true,true,true,true],[true,true,true,true,true,true,true,true],[true,true,true,true,true,true,true,true],[false,false,true,true,false,false,true,true],[false,false,true,true,true,false,true,true],[true,false,true,true,true,true,true,true],[true,false,true,true,true,true,true,true],[true,false,true,true,true,true,true,true],[true,false,true,true,true,true,true,true],[true,false,true,true,true,true,true,true],[true,true,true,true,true,true,true,true],[true,true,true,true,true,true,true,true],[false,false,false,false,true,false,false,false],[false,false,false,false,true,false,false,false],[false,false,false,false,true,false,false,false],[true,true,true,true,true,true,true,true],[false,false,false,false,true,false,false,false],[false,false,false,false,true,false,false,false],[false,false,false,false,true,false,false,false]];
      
      public static var cards_num:Array = // method body index: 178 method index: 178
      [1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0];
      
      public static var card_random_num:Array = // method body index: 178 method index: 178
      [7,5,7,5,3,3,1,4,1,7,3,3,1,1,2,2,1,1,1,1];
      
      public static var get_card_sequence:Array = // method body index: 178 method index: 178
      null;
      
      public static var get_hero_sequence:Array = // method body index: 178 method index: 178
      ["lucas","drew","shawn","jenny","titto","taylor","legge","gordon","yaga","iczzy","livermore"];
      
      public static var get_hero_sequence_by_ref:Array = // method body index: 178 method index: 178
      ["eason0","vivian","giggs","sinan","jason","saws","leo","heater","raye","eason","azrael"];
      
      public static var get_hero_5star:Array = // method body index: 178 method index: 178
      ["yaga","livermore","iczzy","heater","raye","eason"];
      
      public static var get_hero_5star_3:Array = // method body index: 178 method index: 178
      ["iczzy","heater","raye"];
      
      public static var stage_start_check:Array = // method body index: 178 method index: 178
      [];
      
      public static var stages:Array = // method body index: 178 method index: 178
      [[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0
      ,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]];
      
      public static var act_max:int = // method body index: 178 method index: 178
      6;
      
      public static var playing_act:int = // method body index: 178 method index: 178
      -1;
      
      public static var playing_mode:int = // method body index: 178 method index: 178
      -1;
      
      public static var playing_round:int = // method body index: 178 method index: 178
      -1;
      
      public static var playing_bg:String = // method body index: 178 method index: 178
      "";
      
      public static var playing_lv:Number = // method body index: 178 method index: 178
      -1;
      
      public static var playing_hero_no:int = // method body index: 178 method index: 178
      -1;
      
      public static var playing_enemy_no:int = // method body index: 178 method index: 178
      -1;
      
      public static var playing_enemy:Array = // method body index: 178 method index: 178
      [];
      
      public static var enemy_hero:Array = // method body index: 178 method index: 178
      [];
      
      public static var gamesetup_hero:Array = // method body index: 178 method index: 178
      [];
      
      public static var gamesetup_hero_assigned_to:Array = // method body index: 178 method index: 178
      [];
      
      public static var gamesetup_card:int = // method body index: 178 method index: 178
      -1;
      
      public static var card_counter:int = // method body index: 178 method index: 178
      0;
      
      public static var card_timer:int = // method body index: 178 method index: 178
      0;
      
      public static var card_show_inuse:Boolean = // method body index: 178 method index: 178
      false;
      
      public static const s_tutorial:int = // method body index: 178 method index: 178
      0;
      
      public static const s_duel:int = // method body index: 178 method index: 178
      1;
      
      public static const s_mission:int = // method body index: 178 method index: 178
      2;
      
      public static const s_story:int = // method body index: 178 method index: 178
      3;
      
      public static const s_battle:int = // method body index: 178 method index: 178
      4;
      
      public static const s_tournament:int = // method body index: 178 method index: 178
      5;
      
      public static const s_vs:int = // method body index: 178 method index: 178
      6;
      
      public static const s_training:int = // method body index: 178 method index: 178
      7;
      
      public static const no_rule:int = // method body index: 178 method index: 178
      0;
      
      public static const r_tutorial_1:int = // method body index: 178 method index: 178
      -10;
      
      public static const r_tutorial_2:int = // method body index: 178 method index: 178
      -20;
      
      public static const r_tutorial_3:int = // method body index: 178 method index: 178
      -30;
      
      public static const r_tutorial_4:int = // method body index: 178 method index: 178
      -40;
      
      public static const r_tutorial_5:int = // method body index: 178 method index: 178
      -50;
      
      public static const r_tutorial_6:int = // method body index: 178 method index: 178
      -60;
      
      public static const r_no_repeat_hero:int = // method body index: 178 method index: 178
      1000;
      
      public static const r_no_repeat_hero_2:int = // method body index: 178 method index: 178
      2000;
      
      public static const r_no_repeat_hero_3:int = // method body index: 178 method index: 178
      3000;
      
      public static const r_no_repeat_hero_4:int = // method body index: 178 method index: 178
      4000;
      
      public static const r_no_repeat_hero_5:int = // method body index: 178 method index: 178
      5000;
      
      public static const r_no_repeat_hero_6:int = // method body index: 178 method index: 178
      6000;
      
      public static const r_no_repeat_hero_7:int = // method body index: 178 method index: 178
      7000;
      
      public static const r_no_repeat_hero_8:int = // method body index: 178 method index: 178
      8000;
      
      public static const r_no_repeat_hero_all:int = // method body index: 178 method index: 178
      9000;
      
      public static const r_player_1_backup:int = // method body index: 178 method index: 178
      10000;
      
      public static const r_player_2_backup:int = // method body index: 178 method index: 178
      20000;
      
      public static const r_player_3_backup:int = // method body index: 178 method index: 178
      30000;
      
      public static const r_player_4_backup:int = // method body index: 178 method index: 178
      40000;
      
      public static const r_player_5_backup:int = // method body index: 178 method index: 178
      50000;
      
      public static const r_enemy_1_backup:int = // method body index: 178 method index: 178
      100000;
      
      public static const r_enemy_2_backup:int = // method body index: 178 method index: 178
      200000;
      
      public static const r_enemy_3_backup:int = // method body index: 178 method index: 178
      300000;
      
      public static const r_enemy_4_backup:int = // method body index: 178 method index: 178
      400000;
      
      public static const r_enemy_5_backup:int = // method body index: 178 method index: 178
      500000;
      
      public static const r_enemy_team13_team24_ally:int = // method body index: 178 method index: 178
      700000;
      
      public static const r_enemy_team1_team2_ally:int = // method body index: 178 method index: 178
      800000;
      
      public static const r_enemy_team1_team2_team3_ally:int = // method body index: 178 method index: 178
      900000;
      
      public static const r_add_3star_hero_when_clear:int = // method body index: 178 method index: 178
      3000000;
      
      public static const r_add_4star_hero_when_clear:int = // method body index: 178 method index: 178
      4000000;
      
      public static const r_add_5star_hero_when_clear:int = // method body index: 178 method index: 178
      5000000;
      
      public static const r_add_6star_hero_when_clear:int = // method body index: 178 method index: 178
      6000000;
      
      public static const r_enemy_1_5x_hp:int = // method body index: 178 method index: 178
      100;
      
      public static const r_enemy_2x_hp:int = // method body index: 178 method index: 178
      200;
      
      public static const r_enemy_2_5x_hp:int = // method body index: 178 method index: 178
      300;
      
      public static const r_enemy_3x_hp:int = // method body index: 178 method index: 178
      400;
      
      public static const r_enemy_4x_hp:int = // method body index: 178 method index: 178
      500;
      
      public static const r_enemy_5x_hp:int = // method body index: 178 method index: 178
      600;
      
      public static const r_enemy_high_income:int = // method body index: 178 method index: 178
      1;
      
      public static const r_hire_infantry_only:int = // method body index: 178 method index: 178
      2;
      
      public static const r_enemy_soldier_500_hp:int = // method body index: 178 method index: 178
      3;
      
      public static const r_all_money_200:int = // method body index: 178 method index: 178
      4;
      
      public static const r_hire_archer_only:int = // method body index: 178 method index: 178
      5;
      
      public static const r_hire_villager_and_woman_only:int = // method body index: 178 method index: 178
      6;
      
      public static const r_enemy_money_200:int = // method body index: 178 method index: 178
      7;
      
      public static const r_no_jump:int = // method body index: 178 method index: 178
      8;
      
      public static const r_enemy_unlimited_mp:int = // method body index: 178 method index: 178
      9;
      
      public static const r_enemy_drain_blood:int = // method body index: 178 method index: 178
      10;
      
      public static const r_get_mp_by_attack:int = // method body index: 178 method index: 178
      11;
      
      public static const r_hire_bandit_only:int = // method body index: 178 method index: 178
      12;
      
      public static const r_enemy_soldier_2x_hp:int = // method body index: 178 method index: 178
      13;
      
      public static const r_enemy_ambush:int = // method body index: 178 method index: 178
      14;
      
      public static const r_enemy_hire_cavalry_only:int = // method body index: 178 method index: 178
      15;
      
      public static const r_enemy_ally_at_middle:int = // method body index: 178 method index: 178
      16;
      
      public static const r_you_fix_money_1000:int = // method body index: 178 method index: 178
      17;
      
      public static const r_no_guard:int = // method body index: 178 method index: 178
      18;
      
      public static const r_enemy_hp_regenerates:int = // method body index: 178 method index: 178
      19;
      
      public static const r_enemy_final_blow:int = // method body index: 178 method index: 178
      20;
      
      public static const r_you_can_ally_green:int = // method body index: 178 method index: 178
      23;
      
      public static const r_you_can_ally_green_2_troop:int = // method body index: 178 method index: 178
      24;
      
      public static const r_you_can_ally_green_cheat2:int = // method body index: 178 method index: 178
      25;
      
      public static const r_enemy_up_ad_3:int = // method body index: 178 method index: 178
      26;
      
      public static const r_player_mp_stop_if_no_hit_for_7s:int = // method body index: 178 method index: 178
      27;
      
      public static const r_your_mp_dont_regenerates:int = // method body index: 178 method index: 178
      28;
      
      public static const r_enemy_15x_attack:int = // method body index: 178 method index: 178
      29;
      
      public static const r_lose_mp_when_being_hit:int = // method body index: 178 method index: 178
      30;
      
      public static const r_get_mp_by_attack_and_enemy_15x_attack:int = // method body index: 178 method index: 178
      32;
      
      public static const r_you_fix_money_500:int = // method body index: 178 method index: 178
      33;
      
      public static const r_enemy_up_money_5:int = // method body index: 178 method index: 178
      34;
      
      public static const r_enemy_die_join_remain:int = // method body index: 178 method index: 178
      35;
      
      public static const r_hire_cavalry_only:int = // method body index: 178 method index: 178
      36;
      
      public static const r_enemy_up_money_3:int = // method body index: 178 method index: 178
      37;
      
      public static const r_player_hp_lose_if_no_hit_for_7s:int = // method body index: 178 method index: 178
      38;
      
      public static const r_no_jump_attack_to_get_mp:int = // method body index: 178 method index: 178
      39;
      
      public static const r_enemy_15x_attack_and_drain_blood:int = // method body index: 178 method index: 178
      40;
      
      public static const r_enemy_15x_attack_and_unlimited_mp:int = // method body index: 178 method index: 178
      41;
      
      public static const r_enemy_15x_attack_and_unlimited_mp_you_lose_mp_when_no_hit_7s:int = // method body index: 178 method index: 178
      42;
      
      public static const r_enemy_15x_attack_and_unlimited_mp_and_drain_blood:int = // method body index: 178 method index: 178
      43;
      
      public static const r_enemy_castle_hp_x_3:int = // method body index: 178 method index: 178
      44;
      
      public static const r_enemy_castle_hp_x_2:int = // method body index: 178 method index: 178
      45;
      
      public static const r_you_can_ally_green_cheat:int = // method body index: 178 method index: 178
      46;
      
      public static const r_you_can_ally_green_cheat3:int = // method body index: 178 method index: 178
      47;
      
      public static const r_enemy_earn_when_someone_out:int = // method body index: 178 method index: 178
      50;
      
      public static const r_time_limit_1_min:int = // method body index: 178 method index: 178
      61;
      
      public static const r_time_limit_2_min:int = // method body index: 178 method index: 178
      62;
      
      public static const r_time_limit_3_min:int = // method body index: 178 method index: 178
      63;
      
      public static const r_time_limit_4_min:int = // method body index: 178 method index: 178
      64;
      
      public static const r_time_limit_5_min:int = // method body index: 178 method index: 178
      65;
      
      public static const r_time_limit_7_min:int = // method body index: 178 method index: 178
      66;
      
      public static const r_time_limit_10_min:int = // method body index: 178 method index: 178
      67;
      
      public static const r_time_limit_12_min:int = // method body index: 178 method index: 178
      68;
      
      public static const r_time_limit_15_min:int = // method body index: 178 method index: 178
      69;
      
      public static const r_time_limit_20_min:int = // method body index: 178 method index: 178
      70;
      
      public static const r_time_limit_40_min:int = // method body index: 178 method index: 178
      71;
      
      public static const r_get_potion_every_1_defeat:int = // method body index: 178 method index: 178
      80;
      
      public static const r_get_potion_every_2_defeat:int = // method body index: 178 method index: 178
      81;
      
      public static const r_get_potion_every_3_defeat:int = // method body index: 178 method index: 178
      82;
      
      public static const r_get_potion_every_3_defeat_and_you_lose_mp_when_no_hit_7s:int = // method body index: 178 method index: 178
      83;
      
      public static var stage_setting:Array = // method body index: 178 method index: 178
      [[[[1,1,-1,-1,r_tutorial_1,["lucas"],[],["forest_mud"]],[1,1,-1,-1,r_tutorial_2,["lucas"],[],["story03a_ex"]],[1,4,-1,-1,r_tutorial_3,["lucas"],[],["rock_dry"]],[1,4,-1,-1,r_tutorial_4,["lucas"],[],["trees_grass"]],[1,4,-1,-1,r_tutorial_6,["lucas"],[],["battle2"]],[1,4,-1,-1,r_tutorial_5,["lucas","shawn","drew"],[],["hill_dry"]]],[[1,1,-1,-1,r_enemy_soldier_500_hp + r_add_3star_hero_when_clear,["z_axeman"],[],["forest_mud"]],[1,2,-1,-1,r_enemy_soldier_500_hp,["z_sorcerer01"],[],["story04a_ex"]],[1,3,-1,-1,no_rule + r_add_3star_hero_when_clear,["eason0"],[],["desert_ex"]]],[[3,4,s_duel,3,r_player_1_backup,["z_sorcerer01","z_swordsman01"],[";Hbd:$idHbi:zxi:#11Hb"],["story07d_ex"]],[3,5,-1,-1,r_player_1_backup,["z_axeman","jason","z_axeman"],[";Hbd:$ibdHbi:bwxk:#111Hb"],["story04b_ex"]],[3,6,-1,-1,r_player_1_backup,["z_wrestler","titto","z_wrestler"],[";Hbbd:$sbbbHk:xkwz:#111hc"],["story06c_ex"]]],[[1,7,-2,-2,no_rule,["giggs","z_bandit01","z_dagger01"],[],["story01"]]],[[3,3,s_mission,3,r_time_limit_10_min
      ,["z_axeman","taylor","z_wrestler"],["$$iiaaHc","$bbbb"],["battle2s"]],[3,9,-1,-1,[r_enemy_final_blow,r_time_limit_15_min],["jenny","z_sorcerer01","legge","z_swordsman01"],["$$iiaaHcHc","$bb:95bb:95bb","*ia:220iaHc:205iaHc"],["battle3mg"],[1,1,2,2]],[3,9,-1,-1,[r_enemy_ambush,r_time_limit_15_min,r_enemy_team13_team24_ally],["z_wrestler","z_sorcerer01","z_axeman","leo","z_swordsman01"],["$$iiaaHcHc","$iii:190bdHc","$iaaa:210ab","$iiaHc:295iaHc"],["battle4"],[1,1,2,3,3]]],[],[],[[1,1,s_mission,3,no_rule,["z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"],[],["village2"]]]],[[],[[1,7,-1,-1,r_add_3star_hero_when_clear,["jenny"],[],["room1"]],[1,7,s_vs,1,no_rule,["livermore__0"],[],["village"]],[1,8,s_battle,1,no_rule,["taylor"],[],["hill_dry"]],[1,8,s_tournament,1,no_rule,["gordon"],[],["story06d_ex"]],[1,8,s_vs,4,r_add_4star_hero_when_clear,["legge"],[],["rock_dry"]],[1,8,s_battle,3,no_rule,["leo"],[],["story07b_ex"]]],[[3,8,s_duel,1,r_player_2_backup,["sinan","vivian"]
      ,["$z$i|;bbbhbHb:xxbbhb:#2wxb"],["prison2_ex"]],[3,8,s_duel,3,r_player_2_backup,["jenny"],["_$i$i$a$a|;iiiiaaaa^:iiiiiHchhcz:iiaahzhzhc:#.1zhcHchchci"],["forest_night_ex"]],[3,8,s_duel,4,r_player_2_backup,["livermore__0"],["_$i$i$i$a$a|;bbbhbhbbbbd:kkkbbbbbb:Hbhkhkkdddd:#.1hkhkkkbbb"],["forest_mud"]],[3,8,s_duel,6,r_player_2_backup,["gordon","jason"],["_$i$i|;iiiii:aaaaaa:Hchchchc:hchchxhx:#.2hxxx"],["village2"]]],[[1,10,-2,-2,no_rule,["titto","giggs","z_archer01","z_infantry01"],[],["story02b"]]],[[3,4,s_vs,2,r_enemy_ambush,["z_swordsman01","taylor","vivian","z_sorcerer01"],["$iiaaHc","iiaHc:55ia:78iiHc:92iiHc:92iiHc"],["battle2l2"]],[3,9,s_vs,3,r_enemy_final_blow,["gordon","z_sorcerer01","leo","z_swordsman01","eason0"],["$iiaHbHb","$bbkHk:95bkHk","*iaaHc:205aaHc"],["battle3m"],[1,1,2,2,2]],[3,9,s_vs,5,r_enemy_ambush,["jason","taylor"],["$iiaaHc","$bbbHb:60aad:88bbk:88bbk"],["battle2m2"],[1,1]],[3,9,s_vs,6,[r_enemy_earn_when_someone_out,r_enemy_team13_team24_ally],["giggs","livermore__0"
      ,"z_sorcerer01","z_wrestler","yaga","taylor","z_axeman"],["$$iiaHcHc","bbdHb","iii","$$*iiaHc:295iaHc"],["battle4g5"],[1,1,1,2,3,3,3]]],[[4,9,s_battle,2,r_get_potion_every_1_defeat + r_add_4star_hero_when_clear,["titto","giggs","vivian","jenny","livermore__0","eason0","taylor"],[],["story06a_ex"]]],[[3,10,s_mission,1,r_enemy_1_backup + r_enemy_soldier_500_hp + r_add_4star_hero_when_clear,["titto","z_wrestler","jason","z_wrestler"],[],["story07d_ex"]],[3,10,s_duel,2,r_enemy_1_backup,["eason0","legge","vivian","taylor"],[],["forest_mud"]],[3,10,s_mission,2,r_player_1_backup + r_enemy_2_backup,["livermore__0","giggs","titto","sinan"],[],["story06d2_ex"]],[3,10,s_mission,3,r_enemy_1_backup,["gordon","taylor","jason","legge"],[],["prison_ex"]],[3,10,s_duel,5,r_enemy_1_backup,["gordon","leo","z_sorcerer01","taylor"],[],["desertnight_ex"]],[3,10,s_mission,4,r_enemy_1_backup + r_add_4star_hero_when_clear,["lucas","drew","shawn","saws"],[],["trees_grass_night_ex"]]],[[1,1,-1,-1,no_rule,["z_woman01"
      ,"z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"],[],["village2"]]]],[[],[[1,11,-1,-1,r_no_jump + r_add_3star_hero_when_clear,["titto"],[],["forest_night_ex"]],[1,11,s_vs,1,r_enemy_unlimited_mp,["jason"],[],["rock_dry"]],[1,11,s_battle,1,r_enemy_drain_blood,["sinan"],[],["story06d_ex"]],[1,11,s_vs,3,r_enemy_hp_regenerates,["giggs"],[],["forest_mud"]],[1,11,s_battle,2,r_player_mp_stop_if_no_hit_for_7s,["shawn"],[],["story07d_ex"]],[1,11,s_vs,5,r_enemy_1_5x_hp,["legge"],[],["room1"]],[1,11,s_tournament,1,r_no_guard,["drew"],[],["story03a_ex"]],[1,11,s_vs,7,r_enemy_unlimited_mp,["livermore__0"],[],["village"]],[1,12,s_battle,4,[r_time_limit_1_min + r_add_3star_hero_when_clear,r_enemy_1_5x_hp],["eason0"],[],["temple"]],[1,12,s_vs,9,[r_enemy_1_5x_hp,r_enemy_unlimited_mp],["taylor"],[],["trees_grass"]],[1,12,s_battle,5,r_enemy_1_5x_hp + r_enemy_hp_regenerates,["leo"],[],["hill_dry"]],[1,12,s_vs,11,[r_enemy_2x_hp,r_player_mp_stop_if_no_hit_for_7s],["iczzy"],[],["story06a_ex"]]],[[3,10
      ,s_duel,1,r_player_2_backup + r_no_repeat_hero_all,["giggs","jenny","taylor"],["$k$k|;bbdhbss:$x:sssaaa:1sshbhb:.1Hbbdd:#.1Hssii"],["prison2_ex"]],[4,10,s_duel,3,r_player_2_backup + r_no_repeat_hero_all,["lucas","eason0","leo"],["$i$i|;iibHzzb:$s:zzzzii:.1iihzhz:iiHzzbb:#.2Hzzii"],["hill_dry"]],[4,10,s_duel,5,r_player_2_backup + r_no_repeat_hero_all,["drew","gordon","jason"],["$a$a|;iiHchxazz;$z:zzzss:1kkkhbhb:iiHchcaa:#.2Hxxii"],["story03a_ex"]],[3,12,s_duel,7,r_player_2_backup + r_no_repeat_hero_all,["leo","legge","jenny"],["$i$i|;bbbbbdddHbhb;$s:xxxww:#1kkkb:1sszhc:1^saiz:#3i"],["story07b_ex"]],[3,12,s_duel,9,r_player_2_backup + r_no_repeat_hero_all,["taylor","sinan","livermore__0"],["$z$z|;xxxhchchc:$x$xwwwwwbbb:iiiiiiaaaaaaHchc:#1ssss:$i$i2ssss:#.3ssss"],["trees_grass"]],[4,12,s_duel,11,r_player_2_backup + r_no_repeat_hero_all,["gordon","lucas","leo","saws"],["$i$i$a$a|;wwwaaaa|$s$s:zzzaaaaa:hchchchchchkhkzzaa:#H1H1shchcziiiaa:H1H1shchcziiiaa:#,H1.H1,2zhciiiiaa"],["story06a_ex"]]],[[1
      ,13,-2,-2,no_rule,["iczzy","titto","giggs","z_wrestler","jenny"],[],["story03a"]]],[[4,11,s_vs,2,r_hire_infantry_only,["taylor","z_axeman","z_axeman","z_sorcerer01","z_sorcerer01"],["$iiiii","$bbaHc:65ii:88aHc:88HcHc:88HcHcHc"],["battle2m3"]],[4,11,s_vs,4,r_enemy_ambush,["vivian","eason0","z_axeman","titto","livermore__0","z_sorcerer01"],["$iiaaHc","$iiaHb:55iaa:88iaHc:88iaHc:88iaHc","bbHb:210bdHb"],["battle3m2g"],[1,1,1,2,2,2]],[4,12,s_vs,6,r_all_money_200,["giggs","iczzy","z_sorcerer01","z_wrestler","z_wrestler"],["$$$iiaaHc","*$$$bbaHc:90!aHcHc:90!aHcHc"],["battle2s2g2"]],[4,12,s_vs,8,r_enemy_team13_team24_ally,["sinan","z_sorcerer01","z_sorcerer01","eason0","leo","z_swordsman01","z_swordsman01"],["iiaHc","bdHb","bd","iiaHc:70iaa:285iaHc:50iaHc"],["battle4g"],[1,2,2,3,3,3,3]],[4,12,s_vs,10,r_hire_villager_and_woman_only,["heater","jason","giggs","z_axeman","z_axeman"],["vvvv^","bbaHb:80baa:90baHb:90baHb"],["battle2s2f"]],[4,12,s_vs,12,r_enemy_earn_when_someone_out,["yaga","saws","sinan"
      ,"giggs","z_wrestler"],["iiaaHc","*$iiaHc:175iaHc:180iaHc:185iaHc","bd:215bd:230bd","b"],["battle4f2"],[1,1,1,2,3]]],[[5,11,s_battle,3,r_get_potion_every_2_defeat + r_add_4star_hero_when_clear,["drew","shawn","lucas","taylor","gordon","legge","eason0","leo"],[],["temple"]]],[[3,10,s_mission,1,r_enemy_1_backup + r_enemy_soldier_500_hp,["sinan","jason","z_swordsman01","legge"],[],["desertnight_ex"]],[3,10,s_duel,2,r_enemy_1_backup,["eason0","shawn","titto","giggs"],[],["prison_ex"]],[3,10,s_mission,2,r_enemy_1_backup,["shawn","giggs","gordon","vivian"],[],["rock_dry"]],[3,10,s_duel,4,r_enemy_1_backup,["gordon","taylor","jason","legge"],[],["forest_night_ex"]],[3,10,s_mission,3,r_enemy_1_backup,["eason0","jenny","shawn","lucas"],[],["story04a_ex"]],[4,10,s_duel,6,r_player_1_backup + r_enemy_1_backup,["taylor","iczzy","titto","livermore__0"],[],["story06a_ex"]],[3,11,s_mission,4,r_enemy_1_backup,["gordon","sinan","jason","lucas"],[],["story06d2_ex"]],[4,11,s_duel,8,r_player_1_backup + r_enemy_1_backup
      ,["titto","drew","livermore__0","vivian","giggs"],[],["story07d_ex"]],[4,11,s_mission,5,r_player_1_backup + r_enemy_2_backup,["lucas","iczzy","jenny","legge","leo"],[],["trees_grass_night_ex"]],[3,11,s_duel,10,r_enemy_1_backup,["gordon","sinan","jason","drew"],[],["village"]],[4,11,s_mission,6,r_player_1_backup + r_enemy_1_backup,["lucas","drew","titto","vivian","giggs"],[],["forest_mud"]],[4,11,s_duel,12,r_player_1_backup + r_enemy_2_backup,["eason0","heater","livermore__0","legge","leo"],[],["story06a_ex"]]],[[1,1,-1,-1,no_rule,["z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"],[],["village2"]]]],[[],[[1,13,-1,-1,r_player_hp_lose_if_no_hit_for_7s + r_add_3star_hero_when_clear,["vivian"],[],["room1"]],[1,13,s_battle,1,r_time_limit_1_min,["titto"],[],["story03a_ex"]],[1,13,s_vs,2,r_player_mp_stop_if_no_hit_for_7s,["jenny"],[],["story06a_ex"]],[1,13,s_battle,2,r_your_mp_dont_regenerates,["jason"],[],["story06d_ex"]],[1,13,s_vs,4,r_enemy_1_5x_hp + r_enemy_unlimited_mp
      ,["shawn"],[],["story07b_ex"]],[1,13,s_battle,3,r_enemy_1_5x_hp + r_enemy_unlimited_mp,["drew"],[],["story07d_ex"]],[1,13,s_vs,6,r_enemy_1_5x_hp + r_enemy_unlimited_mp,["lucas"],[],["temple"]],[1,13,s_battle,4,r_enemy_1_5x_hp + r_no_jump,["legge"],[],["trees_grass_night_ex"]],[1,13,s_tournament,1,r_enemy_1_5x_hp + r_no_guard,["gordon"],[],["story04b_ex"]],[1,13,s_battle,5,r_enemy_1_5x_hp + r_no_jump + r_add_3star_hero_when_clear,["giggs"],[],["village2"]],[1,13,s_vs,10,r_enemy_1_5x_hp + r_enemy_hp_regenerates,["sinan"],[],["rock_dry"]],[1,13,s_battle,6,r_enemy_1_5x_hp + r_player_hp_lose_if_no_hit_for_7s,["taylor"],[],["forest_mud"]],[1,13,s_vs,12,r_enemy_2x_hp + r_get_mp_by_attack,["leo"],[],["prison2_ex"]],[1,14,s_battle,7,r_enemy_2x_hp + r_get_mp_by_attack,["heater"],[],["story06c_ex"]],[1,14,s_vs,14,r_enemy_2x_hp + r_get_mp_by_attack,["raye"],[],["story06d2_ex"]],[1,14,s_battle,8,r_enemy_2x_hp + r_get_mp_by_attack,["iczzy"],[],["story04a_ex"]]],[[6,14,s_duel,2,r_player_2_backup,["jason"
      ,"jenny","vivian","taylor","iczzy"],["_$s|;iiiizzzaaa|>iiiiHshchcss>.1zzzww>.H1bbbhkhkkk>.H1Hchchchc>=.1/1Hssaaii"],["hill_dry"]],[5,14,s_duel,3,r_player_2_backup,["giggs","shawn","lucas","sinan","eason0"],["*$i$i|;iiiiaaaaww|>iiiHbhbhbaaaddd>.1wwww>.1aaaaaaaa>.H1iiHchcii>#.1,H1hzzaaii"],["desert_ex"]],[6,14,s_duel,4,r_player_2_backup,["eason0","shawn","sinan","legge","raye"],["_$s|;iiiixxxaaaa|>iiiiHzhchcaaa>.1sssxx>.1xxzhchcii>.1iiHchcii>=.H1/1wwaaii"],["forest_night_ex"]],[5,14,s_duel,6,r_player_3_backup,["lucas","jenny","taylor","legge","eason0"],["*$i$i$a|;bbbbdddww|>iiiHbhbhbddddddd>.1aaazz>.H1hchchcaaa>,1sssii>#.1,H1hzaaii"],["village2"]],[6,14,s_duel,7,r_player_2_backup,["shawn","sinan","jason","gordon","heater"],["_$s|;iiiisssaaaa|>Hzhchcaaaxx>.1szxwhc>.1wxzhbhbbbb>.1kkHchcii>=,H1/1zzaabbb"],["trees_grass"]],[5,14,s_duel,8,r_player_3_backup,["drew","lucas","titto","eason0","leo"],["*$i$i$i|;iiahzssww|>iiHzhchchcaa;_$s:wwwxxaaaaaa:,1H1iiiHchcaa:#.1,1H/H1iiiiaaa"],["temple"]],[6,15
      ,s_duel,10,r_player_3_backup,["gordon","sinan","eason0","jason","iczzy"],["**$i$i$i_$s|;iiaaaaass|>HbhbHchchchchcaaaa>#,H1,1aaasshchcii>.Hxhxhxhchchchchcaaa>ddddddhbhbhbhbaaaa>#,H1,H1/H1hzsaaiii"],["story06c_ex"]],[5,15,s_duel,11,r_player_3_backup,["giggs","taylor","vivian","legge","heater"],["*$i$i|;iiiihzhz|>iiiHchcaaaaa>,H1aaazzw>,1aaabbbk>_$siiiihzhz>#,H1,H1/1hzaaii"],["story06a_ex"]],[6,15,s_duel,12,r_player_3_backup,["sinan","drew","legge","shawn","raye"],["*$hc$hc|;aaaaaaaass|>-$s,2H1hchchciiiak>-$i$iaaaaassww>=,1/1,2H,1aaaiii"],["story04b_ex"]],[6,15,s_duel,14,r_player_3_backup,["titto","jason","legge","lucas","iczzy"],["*$hc$hc|;aaaaabbbww|>,H1,H1hchbhbaaa>,H1,H1aaaszwk>#-$s$s/1,1,H1,H1,H1aasski"],["desertnight_ex"]],[6,15,s_duel,15,r_player_3_backup,["jenny","taylor","vivian","shawn","heater"],["*$hc$hc$hc-$^|;hchchchchzhbhbhs|>,2H,1,1hchciiiak>aaaaassxxx>=/1,2H,1,1aaaiii"],["forest_mud"]],[6,15,s_duel,16,r_player_5_backup,["taylor","heater","gordon","iczzy","leo","raye"],["$z$s|>iiiaaaxxk>**$i$i$iwwwkkkbaa>hchchchchchchxhxkk>#,H1/1hzhzhchc>#,H1/H1zhzhcHc>=,H1/H1zzhcHci"]
      ,["story06d2_ex"]]],[[1,16,-2,-2,no_rule,["taylor","jenny","gordon","jason","z_sickle01"],[],["story04a"]]],[[4,15,s_vs,1,r_enemy_ally_at_middle,["z_wrestler","z_axeman","eason0","raye","jenny","z_swordsman01"],["iiaaHc","bb","*iaHc:230ia:210iaaHc"],["battle3m2g2"],[1,1,2,2,2,2]],[5,15,s_vs,3,r_enemy_earn_when_someone_out,["z_axeman","z_swordsman01","iczzy","leo","drew","z_sorcerer01"],["iiaaHc","iaa:50ia:70ia","*iaaHc:240!aHc:50!aHc"],["battle3m2g4"],[1,1,2,2,2,2]],[4,15,s_vs,5,r_hire_cavalry_only,["gordon","leo","legge"],["$HcHcHc","*iaHcHc:80aaa:80aaa"],["battle2m3g"]],[3,15,s_vs,7,r_you_can_ally_green,["raye","eason0","giggs","z_wrestler","legge","z_axeman"],["iiaHc","iiaHc:170iHc:180iaHc:50iaHc","bHb","bk:280bkHk"],["battle4g3"],[1,1,1,1,2,3]],[5,15,s_vs,9,r_you_fix_money_500,["sinan","z_sorcerer01","taylor","titto"],["$$$$$$$$$iaHcHcHc","$*bdHb:60bdHb","$*bdHb:230bdHb"],["battle3m"],[1,2,2,2]],[5,15,s_vs,11,r_time_limit_10_min,["heater","eason0","iczzy","vivian"],["iaHcHcHc","bdiaHc:95@!Hb:95@!Hc"]
      ,["battle2s2g2"]],[4,15,s_vs,13,r_enemy_earn_when_someone_out,["raye","jenny","sinan","taylor","z_axeman"],["iiaHcHc","iiaHc:130kHc:110iaHc","bHk"],["battle3sw3"],[1,1,1,1,2]],[6,15,s_vs,15,r_you_can_ally_green,["z_wrestler","z_sorcerer01","gordon","iczzy","heater","sinan","giggs"],["iiaHcHc","bdHb:60bdHb","ia:220iaHc","*iiaHc:270!ak:285@bd:295!@i"],["battle4f"],[1,1,2,3,3,3,3]]],[[6,13,s_vs,8,r_get_potion_every_2_defeat + r_add_5star_hero_when_clear,["giggs","legge","vivian","leo","shawn","lucas","drew","sinan","taylor","yaga","iczzy","raye"],[],["story03a_ex"]]],[[2,13,s_duel,1,r_enemy_1_backup,["jason","gordon","eason0"],[],["trees_grass_night_ex"]],[2,13,s_mission,1,r_enemy_1_backup,["lucas","vivian","heater"],[],["desert_ex"]],[2,13,s_mission,2,r_enemy_1_backup,["titto","leo","iczzy"],[],["forest_mud"]],[2,14,s_mission,3,r_enemy_1_backup,["legge","drew","heater"],[],["temple"]],[2,14,s_duel,5,r_enemy_1_backup,["vivian","taylor","jenny"],[],["prison_ex"]],[2,14,s_mission,4,r_enemy_1_backup
      ,["raye","shawn","giggs"],[],["story07d_ex"]],[2,14,s_mission,5,r_enemy_1_backup,["jason","heater","legge"],[],["rock_dry"]],[2,14,s_mission,6,r_enemy_2_backup,["leo","gordon","lucas","drew"],[],["prison2_ex"]],[2,14,s_duel,9,r_enemy_2_backup,["eason0","shawn","sinan","giggs"],[],["story04a_ex"]],[3,14,s_mission,7,r_player_1_backup + r_enemy_2_backup,["heater","vivian","sinan","raye"],[],["story04b_ex"]],[3,14,s_mission,8,r_player_1_backup + r_enemy_2_backup,["legge","jason","raye","drew"],[],["village2"]],[3,14,s_mission,9,r_player_1_backup + r_enemy_2_backup,["taylor","heater","sinan","titto"],[],["hill_dry"]],[4,15,s_duel,13,r_enemy_2_backup,["iczzy","giggs","jenny","drew","jason","taylor"],[],["story06d2_ex"]],[4,15,s_mission,10,r_enemy_2_backup,["eason0","lucas","raye","vivian","shawn","gordon"],[],["desertnight_ex"]],[4,15,s_mission,11,r_enemy_2_backup,["legge","heater","jason","leo","vivian","taylor"],[],["story06c_ex"]],[4,15,s_mission,12,r_enemy_2_backup,["iczzy","jenny","heater"
      ,"drew","legge","leo"],[],["story07b_ex"]]],[[1,1,-1,-1,no_rule,["z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"],[],["village2"]]]],[[],[[1,16,-1,-1,r_no_jump,["giggs"],[],["forest_mud"]],[1,16,s_battle,1,r_no_guard,["eason0"],[],["trees_grass"]],[1,16,s_vs,2,r_lose_mp_when_being_hit,["drew"],[],["story03a_ex"]],[1,16,s_battle,2,r_time_limit_1_min,["lucas"],[],["story06d2_ex"]],[1,16,s_vs,4,r_enemy_1_5x_hp + r_get_mp_by_attack,["shawn"],[],["story07d_ex"]],[1,16,s_battle,3,r_enemy_1_5x_hp + r_enemy_hp_regenerates,["jason"],[],["village"]],[1,16,s_vs,6,r_enemy_2x_hp + r_enemy_drain_blood,["legge"],[],["room1"]],[1,16,s_battle,4,r_enemy_2x_hp + r_player_hp_lose_if_no_hit_for_7s,["iczzy"],[],["trees_grass_night_ex"]],[1,17,s_vs,8,r_enemy_2x_hp + r_enemy_unlimited_mp,["sinan"],[],["story06d_ex"]],[1,17,s_battle,5,r_enemy_2x_hp + r_player_mp_stop_if_no_hit_for_7s,["taylor"],[],["story07b_ex"]],[1,17,s_vs,10,r_enemy_2_5x_hp + r_enemy_15x_attack,["leo"],[],["story04a_ex"]]
      ,[1,17,s_battle,6,r_enemy_2_5x_hp + r_get_mp_by_attack,["raye"],[],["desert_ex"]],[1,17,s_tournament,1,r_enemy_2x_hp + r_player_hp_lose_if_no_hit_for_7s,["livermore__0"],[],["village2"]],[1,17,s_battle,7,r_enemy_2x_hp + r_no_jump,["gordon"],[],["story06a_ex"]],[1,17,s_vs,14,r_enemy_2_5x_hp + r_get_mp_by_attack,["heater"],[],["story06c_ex"]],[1,17,s_battle,8,r_enemy_2_5x_hp + r_enemy_unlimited_mp,["yaga"],[],["hill_dry"]]],[[5,16,s_duel,2,r_player_2_backup,["jenny","titto","drew","jason","sinan"],["*$i$i|;iiiiaaaaxzw|>iiiHbhbhbaaaxw>,H1wwww>,1aaaaaaddk>,H1iiHchcbb>#,H1,1hwxaaik"],["trees_grass"]],[6,16,s_duel,3,r_player_2_backup,["livermore__0","gordon","taylor","heater","legge"],["_$s|;iiiiwwwaaa|>iiiiHxhchcxx>,1zzzwxk>,H1bbbhxhxiii>,1Hchchxhz>#/1,H1Hssaabbk"],["prison_ex"]],[6,16,s_duel,4,r_player_2_backup,["legge","sinan","lucas","taylor","raye"],["_$s;iiikwsxaaaa|>iiiiHzhkhbhbaaa>,H1zzzwx>,1sswhchcii>,H1iiHchcik>#,H1/H1wzaaii"],["hill_dry"]],[4,16,s_duel,6,r_player_3_backup,["giggs","shawn"
      ,"jenny","leo","heater"],["**$i$i;bbbaahcHs|>iiHzhsaa;-$s:,H1wwbbb:,1wHcss:,H1iiHchcaa:#,1H/1wxiiaa"],["prison2_ex"]],[6,16,s_duel,7,r_player_2_backup,["drew","vivian","eason0","leo","yaga"],["_$s|;iiiizssaaadd|>Hzhchchcaaax>#,1swwwhc>,H1,H1kkHchcii>=,H1/1zaaiihchc"],["story06a_ex"]],[6,17,s_duel,8,r_player_3_backup,["giggs","vivian","sinan","jason","yaga"],["*$i$i$i|;aaaaaaiiiss|>,H1,1hchciiiiaa>,M1,H1aaaaakss>#_$z$s/1,H1,2,H1aaaiiss"],["trees_grass_night_ex"]],[5,17,s_duel,10,r_player_3_backup,["jenny","titto","eason0","drew","raye"],["*$i$i|;iikkhzhz|>iiiHbhbaaaaaa>,H1aaazzx>,1aaaiikk>_$siiiihzhz>#,H1,1/1hzaaii"],["story06d_ex"]],[6,17,s_duel,11,r_player_3_backup,["legge","yaga","iczzy","jason","livermore__0"],["**$i$i$i_$s|;iiaaaaazz|>HchcHchchchcMcaaaa>#,1/1aaaszhchcii>.HzhshxMchchchchcaaa>ddddhchchchcaaaaaa>#/1,H1,H1hzsaaiii"],["desertnight_ex"]],[6,17,s_duel,12,r_player_3_backup,["taylor","shawn","legge","heater","leo"],["*$hc$hc|;aaaaaaazzz|>-$s,2,H1hchchciiiaa>-$a$aaaaaazxww>=/1.H1.2.H1aaaiii"]
      ,["story07b_ex"]],[6,17,s_duel,14,r_player_3_backup,["shawn","jenny","drew","taylor","heater"],["*$hc$hc|;hchcMcbbbww|>,1,H1hchchkaaa>,1,H1aaazzxk>=-$s$z/1.1.H1.2aaszii"],["village2"]],[6,18,s_duel,15,r_player_3_backup,["leo","giggs","jenny","jason","raye","legge"],["*$hc$hc$hc-$^|;hchchchchbhbMs|>,H4hchciiiaa>-$s$zaaaaaMszwwwiii>=/1.H5aaaiii"],["rock_dry"]],[6,18,s_duel,16,r_player_4_backup,["iczzy","legge","raye","livermore__0","leo","yaga","heater"],["$z$s|>iiiaaaMck>**$i$i$iwwkkxxbaa>hchchchchcMxkk>#/1,H1hzhzhcmc>#/1,1zhzhcMc>=/H1/1/1zhcMcii"],["story06c_ex"]]],[[1,19,-2,-2,no_rule,["leo","sinan","titto","giggs","z_sorcerer01","z_swordsman01"],[],["prison2"]]],[[5,16,s_vs,1,r_you_can_ally_green_2_troop,["iczzy","titto","sinan","livermore__0","giggs","vivian"],["ia","*iiaHc:70!ia:85!ia","iaHc"],["battle3m2g6"],[1,1,1,1,2,2]],[5,17,s_vs,3,r_you_fix_money_1000,["yaga","heater","giggs","lucas"],["$$$$$$$$$$$$$$$$$$$iiaHcHc","*$$$iiaHc:60iaHc:95iaHc"],["battle2m4"]],[5,18,s_vs,5,r_hire_cavalry_only
      ,["jason","sinan","iczzy","eason0","yaga","z_sorcerer01"],["$HcHcHc","bdHk:80bHk","*iiaHc:225iaHc:205iaHc"],["battle3m2g5"],[1,1,2,2,2,2]],[5,18,s_vs,7,r_add_4star_hero_when_clear + r_time_limit_15_min,["gordon","jason","legge","shawn","titto","z_wrestler"],["iiaaHc","*iiaHc:70iaHc","bdHk:230bdHk"],["battle3m2g3"],[1,1,1,1,2,2]],[6,19,s_vs,9,r_hire_bandit_only,["vivian","taylor","sinan","iczzy","livermore__0","leo","z_swordsman01"],["bbbdHb","bdd","*iiaHc:230ia!:205:ia!"],["battle3m2g4"],[1,1,1,2,2,2,2]],[6,19,s_vs,11,r_you_fix_money_1000,["raye","jenny","titto","z_axeman","iczzy","eason0","z_swordsman01","giggs","gordon","z_wrestler"],["$$$$$$$$$$$$$$$$$$$iiaHcHc","$$$*iaHc:190iaHc","iaHc:30iaHc:210iaHc","*$bbdHb:290bdHk"],["battle4g7"],[1,1,1,1,2,2,2,3,3,3]],[6,19,s_vs,13,r_hire_archer_only,["titto","jason","livermore__0","eason0","taylor"],["aaaaaa","*iiaHc:80iii:90iaHc"],["battle2l2g"]],[6,19,s_vs,15,r_enemy_team13_team24_ally,["sinan","jason","livermore__0","leo","eason0","giggs","heater"
      ,"raye","z_sorcerer01"],["iiaHc","bdHb:65bdHb:165bdHb","*iaHc","*iaHc:270@iaHc:285@iaHc:295@iaHc"],["battle4g5"],[1,1,1,2,2,3,3,3,3]],[6,19,s_vs,16,r_enemy_ally_at_middle,["yaga","iczzy","giggs","titto","sinan","heater","leo"],["iiaHcHc","*iaHc:70!Hc:90i!Hc","*bdHb:125bbbddHb@:210bd@"],["battle3m2g8"],[1,1,1,1,2,2,2]]],[[6,18,s_vs,12,r_add_5star_hero_when_clear + r_get_potion_every_2_defeat,["gordon","sinan","legge","titto","drew","livermore__0","iczzy","heater","raye","yaga","leo","eason"],[],["story04a_ex"]]],[[2,16,s_duel,1,r_enemy_1_backup,["legge","jason","yaga"],[],["hill_dry"]],[2,16,s_mission,1,r_enemy_1_backup,["heater","shawn","gordon"],[],["room1"]],[2,16,s_mission,2,r_enemy_1_backup,["livermore__0","drew","raye"],[],["village"]],[2,16,s_mission,3,r_enemy_2_backup,["drew","leo","yaga","jenny"],[],["rock_dry"]],[2,16,s_duel,5,r_enemy_1_backup,["taylor","heater","giggs"],[],["story04b_ex"]],[2,16,s_mission,4,r_enemy_1_backup,["legge","raye","titto"],[],["temple"]],[2,16,s_mission
      ,5,r_enemy_2_backup,["titto","vivian","gordon","sinan"],[],["village2"]],[2,16,s_mission,6,r_enemy_2_backup,["taylor","giggs","shawn","legge"],[],["prison2_ex"]],[2,16,s_duel,9,r_enemy_1_backup,["leo","heater","drew"],[],["story04a_ex"]],[2,16,s_mission,7,r_enemy_2_backup,["titto","leo","livermore__0","shawn"],[],["story06a_ex"]],[3,17,s_mission,8,r_enemy_2_backup,["jenny","lucas","eason0","shawn","taylor"],[],["story07d_ex"]],[3,17,s_mission,9,r_enemy_2_backup,["iczzy","sinan","leo","vivian","jason"],[],["desert_ex"]],[3,17,s_duel,13,r_enemy_2_backup,["sinan","legge","raye","jason","yaga"],[],["trees_grass"]],[3,17,s_mission,10,r_enemy_2_backup,["lucas","iczzy","jenny","leo","legge"],[],["story03a_ex"]],[3,17,s_mission,11,r_enemy_2_backup,["raye","yaga","vivian","jason","taylor"],[],["story06d2_ex"]],[3,17,s_mission,12,r_enemy_2_backup,["livermore__0","heater","titto","iczzy","gordon"],[],["story06c_ex"]]],[[1,1,-1,-1,no_rule,["z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"]
      ,[],["village2"]]]],[[],[[1,19,-1,-1,r_enemy_2x_hp + r_player_mp_stop_if_no_hit_for_7s,["livermore__0"],[],["prison2_ex"]],[1,19,s_battle,1,r_enemy_2x_hp + r_player_hp_lose_if_no_hit_for_7s,["sinan"],[],["story03a_ex"]],[1,19,s_vs,2,r_enemy_2x_hp + r_your_mp_dont_regenerates,["jenny"],[],["trees_grass_night_ex"]],[1,20,s_battle,2,r_enemy_2x_hp + r_no_guard,["giggs"],[],["story07d_ex"]],[1,20,s_battle,3,r_enemy_2x_hp + r_enemy_15x_attack,["titto"],[],["story04b_ex"]],[1,20,s_battle,4,r_enemy_2_5x_hp + r_lose_mp_when_being_hit,["heater"],[],["story06c_ex"]],[1,20,s_vs,6,r_enemy_2x_hp + r_get_mp_by_attack,["taylor"],[],["story06d_ex"]],[1,20,s_battle,5,r_enemy_2_5x_hp + r_enemy_unlimited_mp,["iczzy"],[],["temple"]],[1,20,s_battle,6,r_enemy_2_5x_hp + r_enemy_drain_blood,["raye"],[],["village2"]],[1,20,s_battle,7,r_enemy_2x_hp + r_no_jump,["drew"],[],["desert_ex"]],[1,20,s_vs,10,r_enemy_2x_hp + r_enemy_hp_regenerates,["gordon"],[],["trees_grass"]],[1,20,s_battle,8,r_enemy_2x_hp + r_enemy_unlimited_mp
      ,["leo"],[],["story04a_ex"]],[1,21,s_tournament,1,r_enemy_2x_hp + r_get_mp_by_attack,["legge"],[],["hill_dry"]],[1,21,s_battle,10,r_enemy_2x_hp + r_get_mp_by_attack_and_enemy_15x_attack,["yaga"],[],["forest_mud"]],[1,21,s_vs,14,r_enemy_2x_hp + r_enemy_unlimited_mp,["saws"],[],["desertnight_ex"]],[1,21,s_battle,11,r_enemy_2_5x_hp + r_enemy_15x_attack_and_unlimited_mp,["eason"],[],["prison_ex"]]],[[6,20,s_duel,2,r_player_2_backup,["lucas","jenny","legge","eason0","iczzy"],["_$s|;iiiiwxsaaa|>iiiiMshchcxx>,H1zzzHchcxk>,H1bbbhxhziaa>,M1Hchchxhz>#,H1/~1Hszaa!!k"],["story04a_ex"]],[6,20,s_duel,3,r_player_3_backup,["taylor","shawn","saws","gordon","livermore__0"],["*$i$i$i$i|;iiiiwxkaaaaa|>Mbhzhxhchciiiaaaaaa>#,1,1iiiaaaaaa>MssHzzzaaaa>#,~1,~H1,1Mchciiiaaa"],["desert_ex"]],[5,20,s_duel,4,r_player_2_backup,["vivian","jason","gordon","eason0","heater"],["*$i$i|;iiiiaaaazzs|>iiiMbmbhbaaaxw>,H1wwww>,M1aaaaaaddk>,H1iiMchcaa>-$^#,H1/~1wMxa@@k"],["prison2_ex"]],[5,21,s_duel,6,r_player_3_backup,["sinan"
      ,"lucas","giggs","saws","eason"],["*$i$i$i|;aaaaHzsxwz|>iiMxmchchcaa;_$s:wsMzmxaaaaaa:#,m1,H1iiHchcaaa:,h1,~H1/~t1iiihcaaa"],["forest_mud"]],[5,21,s_duel,7,r_player_3_backup,["giggs","lucas","eason0","leo","yaga"],["*$i$i|;iakhkhzhz|>iiiMbmbaaaaaa>,h1aaazHzx>,h1aaaiiHchc>_$siiiihzMz>#,~h1,~h1/~1hzaaii"],["story03a_ex"]],[6,21,s_duel,8,r_player_3_backup,["heater","legge","eason","jenny","vivian"],["*$i$i$i_$^|;aaaaaaiiikk|>#/~1,h1Hchciiiaaa>/~h1,m1aaaaakss>#_$z$s,m1/h1,t1/1aaaiizz"],["story06d2_ex"]],[6,21,s_duel,10,r_player_3_backup,["titto","sinan","gordon","jenny","taylor"],["**$i$i$i_$s|;iiaaaaaxz|>HchcHchchcTcMcaaaa>#,1,1aaaszhchcii>.HzhshxMcTchchchcaaa>ddkkhchchchcaaaaaa>#,~1,~h1,~t1Hzsaaiii"],["temple"]],[5,21,s_duel,11,r_player_3_backup,["legge","livermore__0","leo","saws","yaga"],["*$i$i*$^|;bbiiaadwz|>iiiTbMchbaaadddd>,m1aaaxx>,t1MchbHbidda>,h1swzMkk>#,~m1/~t1hzaaai"],["story07d_ex"]],[5,21,s_duel,12,r_player_2_backup,["eason0","shawn","jason","gordon","heater"],["*$hc$hc|;aaaaakkzzz|>-$s,2,m1Tchciiaa>-$a$aaaiiTzMxww>=,h1/~h1,2,H1aa@@ii"]
      ,["story06a_ex"]],[6,21,s_duel,14,r_player_3_backup,["legge","drew","sinan","jenny","iczzy"],["*$hc$hc|;hchcMcTbbww|>,t1,1Mchchkaaa>,m1,h1aaazzwk>=-$s$z/~1,m1,1,1,H1aasz!!"],["trees_grass_night_ex"]],[6,21,s_duel,15,r_player_3_backup,["shawn","giggs","gordon","taylor","yaga"],["*$hc$hc$hc-$^|;hchchcTxhshbhbMs|>,1,h1,h1,m1tcHciiiaa>-$s$zaaaaaMsTxwwwiii>=/~1,1,h1,h1,m1aaMciii"],["story06c_ex"]],[6,21,s_duel,16,r_player_4_backup,["gordon","saws","eason","leo","iczzy","raye","heater"],["$s$z|>iiiaahcMsTxk>**$i$i$i$^wwMcHkTxxbaa>hchchchchcMcHcHxTkk>#,~h1,~1TxhzhcMc>#/~1,~1zhzhcTc>=/~M1/~M1/~T1zTcMc!@"],["desertnight_ex"]]],[[1,22,-2,-2,no_rule,["raye","heater","iczzy","z_iceman","z_skull"],[],["story06c"]]],[[6,19,s_vs,1,[r_you_fix_money_1000,r_time_limit_10_min],["sinan","saws","raye","leo","z_swordsman01"],["$$$$$$$$$$$$$$$$$$$iiaHcHc","$$$iiaHc:85iaHc:85iaHc"],["battle2s2g4"]],[5,19,s_vs,3,r_add_3star_hero_when_clear + r_you_can_ally_green_cheat,["livermore__0","iczzy","giggs","z_axeman","eason0"
      ,"legge","vivian"],["iiaaHc","*iiaHc:80i!aaHc:90i!aaHc","*iia:215iiaHc:215iiaaHc"],["battle3m2g7"],[1,1,1,1,2,2,2]],[5,19,s_vs,4,r_you_fix_money_500,["sinan","heater","titto","giggs","jason","taylor","z_sorcerer01","saws","z_wrestler"],["$$$$$$$$$iiaaHc","*$$$iiaHc:190i@HcHc","*$$$ibaHb:220ibaHb","*$$$ia:285iaHc"],["battle4g2"],[1,1,1,1,2,2,2,3,3]],[5,20,s_vs,5,r_enemy_unlimited_mp,["drew","legge","z_swordsman01","leo","raye","eason0","yaga"],["iiaHcHc","*bdHb:90bbdHb","*iiaHc:210iiaHc:210iiaHc"],["battle3m2g5"],[1,1,1,2,2,2,2]],[5,20,s_vs,7,r_you_can_ally_green_2_troop,["shawn","sinan","z_sorcerer01","jason","vivian","leo","eason","saws","z_wrestler"],["$$$HcHc","bdHb:165bbdHb:165bbddHb","*iiaHc","*iaHc:270@iiaHc:285@iaaHc:295@iiaHcHc"],["battle4g5"],[1,1,1,2,2,3,3,3,3]],[6,20,s_vs,8,[r_all_money_200,r_time_limit_20_min],["jenny","yaga","gordon","leo","vivian","livermore__0","z_axeman"],["$$$iiaaHc","$$$*iaHc:70iHc:80iaHc:90iiaHc:90iiaHc","$$$bdHb:210bdHb"],["battle3m2g6"],[1,1,1,1,2,2
      ,2]],[6,21,s_vs,9,r_enemy_die_join_remain,["gordon","jason","heater","sinan","giggs","titto","livermore__0"],["iiaHcHc","*iaHc:70i@aHc:90i@aHc","*bdHb:230bdHb:210bdHb"],["battle3m2g2"],[1,1,1,1,2,2,2]],[5,21,s_vs,11,r_enemy_up_ad_3,["leo","eason","z_swordsman01","jason","saws","z_axeman","raye","livermore__0","z_wrestler","z_sorcerer01","z_axeman"],["iiaHcHc","iaHc:165iaHcHc:180iaHcHc","*bdkHb","*iiaHc:270iiaHc:285iiaHc:295iiaHc"],["battle4g5"],[1,1,1,2,2,2,3,3,3,3,3]],[6,21,s_vs,12,r_you_can_ally_green_cheat2,["eason","leo","heater","z_swordsman01","z_sorcerer01","titto","giggs"],["iiaaHc","*iiaHc:80i@aaHc:90i@aaHc","*bbd:215bbddHb:215bbddHb"],["battle3m2g8"],[1,1,1,1,1,2,2]],[6,21,s_vs,13,r_time_limit_20_min,["yaga","drew","saws","iczzy","z_wrestler"],["$iiaaHc","$*iiaHc:80iaHc:80iaHc"],["battle2m5f"]],[6,21,s_vs,15,[r_enemy_ally_at_middle,r_enemy_earn_when_someone_out],["vivian","titto","livermore__0","jason","saws","leo","gordon","giggs"],["iiiaHc","*bdHb:110bbdHb:110bbdHb","*iiaHc:210iiaHc:210iiaHc:210iiaHc"]
      ,["battle3sw2"],[1,1,1,2,2,2,2,2]],[6,21,s_vs,16,[r_enemy_die_join_remain,r_enemy_up_ad_3],["iczzy","leo","heater","saws","raye","livermore__0"],["$$$iiiaaHc","iaHc:195@i!aHc","bdHb:210b@dHb","bb:290bkdHb"],["battle4g8"],[1,1,2,2,3,3]]],[[5,21,s_battle,9,r_add_5star_hero_when_clear + r_get_potion_every_3_defeat,["leo","jason","raye","legge","jenny","taylor","iczzy","heater","saws","yaga","eason","livermore"],[],["story04b_ex"]]],[[2,19,s_duel,1,r_enemy_1_backup,["sinan","shawn","eason0","jenny"],[],["temple"]],[2,19,s_mission,1,r_enemy_1_backup,["giggs","taylor","heater","raye"],[],["story04a_ex"]],[2,19,s_mission,2,r_enemy_1_backup,["livermore__0","giggs","leo","taylor"],[],["prison2_ex"]],[2,19,s_mission,3,r_enemy_1_backup,["sinan","iczzy","yaga","shawn"],[],["village2"]],[2,19,s_duel,5,r_enemy_1_backup,["titto","saws","iczzy","heater"],[],["story04b_ex"]],[2,19,s_mission,4,r_enemy_1_backup,["leo","vivian","livermore__0","drew"],[],["story06a_ex"]],[2,20,s_mission,5,r_enemy_1_backup,["lucas"
      ,"eason","jason","raye"],[],["forest_mud"]],[2,20,s_mission,6,r_enemy_1_backup,["sinan","lucas","giggs","shawn"],[],["prison_ex"]],[4,20,s_duel,9,r_player_1_backup + r_enemy_3_backup,["vivian","drew","gordon","giggs","yaga","legge"],[],["hill_dry"]],[4,20,s_mission,7,r_player_1_backup + r_enemy_3_backup,["leo","jenny","jason","titto","eason","jenny"],[],["village"]],[4,20,s_mission,8,r_player_1_backup + r_enemy_3_backup,["jason","heater","livermore__0","shawn","saws","raye"],[],["rock_dry"]],[4,20,s_mission,9,r_player_1_backup + r_enemy_3_backup,["iczzy","drew","eason0","yaga","gordon","taylor"],[],["desert_ex"]],[4,21,s_duel,13,r_player_1_backup + r_enemy_2_backup,["legge","raye","saws","livermore__0","heater","giggs"],[],["story06d_ex"]],[4,21,s_mission,10,r_player_1_backup + r_enemy_2_backup,["sinan","jenny","lucas","vivian","eason","livermore__0"],[],["story03a_ex"]],[4,21,s_mission,11,r_player_1_backup + r_enemy_2_backup,["legge","jason","heater","saws","leo","gordon"],[],["story06c_ex"]]
      ,[4,21,s_mission,12,r_player_1_backup + r_enemy_2_backup,["gordon","legge","taylor","yaga","eason","iczzy"],[],["story06d2_ex"]]],[[1,21,-1,-1,no_rule,["z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"],[],["village2"]]]],[[],[[1,22,-1,-1,r_enemy_2x_hp + r_no_jump_attack_to_get_mp + r_add_5star_hero_when_clear,["lucas"],[],["story07d_ex"]],[1,22,s_battle,1,r_enemy_2x_hp + r_player_hp_lose_if_no_hit_for_7s,["drew"],[],["village"]],[1,22,s_battle,2,r_enemy_2x_hp + r_enemy_15x_attack,["gordon"],[],["prison2_ex"]],[1,22,s_battle,3,r_enemy_2x_hp + r_enemy_hp_regenerates,["jenny"],[],["story04a_ex"]],[1,22,s_battle,4,r_enemy_2x_hp + r_enemy_unlimited_mp,["shawn"],[],["trees_grass"]],[1,23,s_battle,5,r_enemy_2x_hp + r_no_jump_attack_to_get_mp,["saws"],[],["prison_ex"]],[1,23,s_battle,6,r_enemy_2_5x_hp + r_enemy_15x_attack_and_drain_blood,["leo"],[],["room1"]],[1,23,s_battle,7,r_enemy_2_5x_hp + r_enemy_15x_attack_and_unlimited_mp,["iczzy"],[],["story06a_ex"]],[1,23,s_tournament
      ,1,r_enemy_2_5x_hp + r_enemy_15x_attack_and_unlimited_mp,["heater"],[],["story06c_ex"]],[1,23,s_battle,9,r_enemy_2_5x_hp + r_enemy_15x_attack_and_unlimited_mp,["raye"],[],["story06d2_ex"]],[1,24,s_battle,10,r_enemy_2_5x_hp + r_player_hp_lose_if_no_hit_for_7s,["taylor"],[],["story07b_ex"]],[1,24,s_battle,11,r_enemy_2_5x_hp + r_no_jump_attack_to_get_mp,["yaga"],[],["story06d_ex"]],[1,24,s_battle,12,r_enemy_2_5x_hp + r_enemy_15x_attack_and_drain_blood,["legge"],[],["forest_mud"]],[1,24,s_battle,13,r_enemy_2_5x_hp + r_enemy_15x_attack_and_unlimited_mp_you_lose_mp_when_no_hit_7s,["eason"],[],["trees_grass_night_ex"]],[1,24,s_battle,14,r_enemy_3x_hp + r_enemy_15x_attack_and_unlimited_mp_you_lose_mp_when_no_hit_7s,["livermore"],[],["village2"]],[1,24,s_battle,15,r_enemy_4x_hp + r_enemy_15x_attack_and_unlimited_mp_and_drain_blood,["azrael"],[],["story03a_ex"]]],[[6,22,s_duel,1,r_player_4_backup,["jenny","gordon","giggs","heater","legge","raye"],["**$i$i|;ibbaaHcHs|>iiMzhski>-$s:HzMswxiia>,h1,H1zhcsx>#,H1/~1iiTcaa>#,h1/~1wsibak"]
      ,["trees_grass_night_ex"]],[6,22,s_duel,2,r_player_2_backup,["taylor","titto","livermore__0","eason0","yaga","iczzy"],["$^**$i$i|;iizhcwxsakb|>iiiiMshchcxx>tcmczzzHchcxk>,1,~1bbbhxhziaa>,M1,H1Hchchxhz>#/H1/~1sziaahchc!k"],["story04b_ex"]],[6,22,s_duel,3,r_player_3_backup,["saws","sinan","jason","vivian","lucas","livermore"],["**$i$i$i-$^|;iiiiaaazs|>iiiMbhbhxTchchchz>,1,1,1aaaswhchcii>MxhxhxhzhzTchchciii>wxzMshchchcaaaa>#,H1,H1/~H1hzhchcaaaii^"],["trees_grass"]],[6,23,s_duel,4,r_player_2_backup,["giggs","vivian","sinan","taylor","legge","azrael"],["_$s$s|;iiiizxwaaaaa|>HzMstchcaaax>#,M1,H1szwxhc>,H1,~H1kaHchcii>=,H1\\~1zaaiiiitchc"],["desertnight_ex"]],[6,23,s_duel,5,r_player_3_backup,["drew","yaga","livermore__0","eason","giggs","titto"],["*$i$i$a$a|;iiiizskaaaaa|>MbTzhzhchciiiaaaaaa>#,1,~1,1iiiiiiaaa>TssHzzzaaaaa>=/~1,~H1,~1Mchciiiiaaaa"],["desert_ex"]],[5,23,s_duel,6,r_player_2_backup,["shawn","lucas","gordon","jenny","eason0","heater"],["*$i$a|;iiiiaaaazws|>iiiMbtbhbaaaaxw>,~1aaaaaaaaiii>,~H1hchchchchx>,H1,H1iTchcaa>-$^#,h1/~1wMxa@@kii"]
      ,["rock_dry"]],[6,23,s_duel,7,r_player_4_backup,["sinan","saws","vivian","yaga","taylor","jenny","leo"],["*$i$i$i|;iikkHzsxwz|>iiTxtchchcaa;_$s:,1,1mxhzaaaaa>,m1/~H1iiHchcaaa>#,1,h1/~H1iiiihcaaa"],["village2"]],[6,23,s_duel,8,r_player_4_backup,["shawn","livermore__0","legge","gordon","titto","lucas","giggs"],["*$i$i$i|;iakhkhzhz|>iiiMbmbaaaaaa>,1,1aaaHzxii>,h1,h1aaaiiiHchc>_$siiiihzMz>#,~1,~h1,~h1hzaaiiii"],["prison_ex"]],[6,23,s_duel,9,r_player_2_backup + r_add_5star_hero_when_clear,["shawn","eason","leo","drew","raye","livermore","azrael"],["$s**$i$i|;iiiiikkkkhkaaaa|>iiiiiiHzhkhkhbaaa>,m1zzMzwxii>,1,1sswHchiiii>,1/~1aaaHchckii>#/~1\\~1wzaaiiii"],["story06d_ex"]],[6,24,s_duel,10,r_player_4_backup,["drew","sinan","lucas","raye","iczzy","heater","saws"],["**$i$i$i|;iiiaaHcHshb|>iiiTzhski>-$s:TxMswxiiia>,1,M1zhcsxii>#,h1/~1iiiTcaaa>#/~1/~1,1wzii!@baa"],["prison2_ex"]],[6,24,s_duel,11,r_player_3_backup,["jenny","legge","heater","taylor","raye","livermore","leo"],["*$i$i$i_$^|;aaaaaaiiikk|>,h1,h1Hchciiiaaa>#/~1,m1aaaaakss>=_$z$s/~1/~1/~1/1aaaiizz"]
      ,["forest_mud"]],[6,24,s_duel,12,r_player_4_backup,["giggs","livermore__0","jenny","jason","shawn","eason","yaga"],["*$i$i$i*$^|;bbiiaadwz|>iiiTbMchbaaadddd>,h1aaaiixx>,t1,m1MchbHbiiiaa>,h1,1swzMkkii>#/~1/~1hzaaaiiii"],["hill_dry"]],[6,24,s_duel,13,r_player_3_backup,["gordon","taylor","legge","vivian","saws","livermore__0","heater"],["*$hc$hc|;aaaaakkzzz|>-$s$i$i,1,m1,h1Tchciiiiaa>-$a$aaaiiiiTzMxww>=,h1,1,m1/~1,H1aa@@iiiiiii"],["story06a_ex"]],[6,24,s_duel,14,r_player_3_backup,["shawn","giggs","jason","eason0","sinan","yaga","iczzy","leo"],["*$hc$hc-$i$i|;hchcMcTbbwwiii|>,m1,h1Mchchkaaaiii>,m1,h1aaazzwkiii>=_$s$z,1/~1/~1/~H1aasz!!iii"],["story06d2_ex"]],[6,24,s_duel,15,r_player_3_backup,["drew","lucas","shawn","vivian","legge","eason","livermore"],["**$hc$hc$hc-$^|>hchchciiiiaaaa|>/~1/~h1/~1tcHciiiiaa>_$s$zaaaaaMsTxwwwii@!>=,1,~1/~1/~1,m1aahcMciiii"],["story07b_ex"]],[6,24,s_duel,16,r_player_4_backup,["raye","yaga","iczzy","livermore","saws","heater","azrael"],["$s$z|>iiiaahcMsTkx>**$i$i$i-$^szmcHktxxiiaa>hchchchcMcHcHkTxw>#/~1/1TzxhcMc>#/~1/~1zzhcMc>=/1/~1\\~1zhcMc!@iia"]
      ,["story06c_ex"]]],[[1,25,-2,-2,r_add_6star_hero_when_clear,["taylor","leo","eason","vivian","legge","livermore"],[],["desert"]]],[[6,22,s_vs,1,[r_enemy_unlimited_mp,r_time_limit_15_min],["livermore__0","leo","yaga","giggs","vivian","z_wrestler"],["iiaaHc","*iiaHc:95iaHc:95iaHc"],["battle2m3g"]],[6,22,s_vs,2,[r_enemy_up_ad_3,r_time_limit_15_min],["eason0","livermore","titto","jason","z_axeman","saws","raye","z_swordsman01"],["iiaHcHc","*iiaHc:90iiaHc:90iiaHc","*bdHb:210bbdHb"],["battle3m2g5"],[1,1,1,1,1,2,2,2]],[5,22,s_vs,3,[r_enemy_die_join_remain,r_time_limit_12_min,r_you_fix_money_500],["raye","giggs","iczzy","z_swordsman01","eason","z_sorcerer01"],["$$$$$$$$$iahcHcHc","*iaHc:190bia","*iaHc:210bia","*$bdHb:290bbd"],["battle4g7"],[1,1,2,2,3,3]],[6,22,s_vs,4,r_time_limit_20_min,["titto","azrael","gordon","jenny","saws","z_axeman"],["iiaaHc","iiaHc:65iHc:80iaHc:90iiaHc"],["battle2m5"]],[5,23,s_vs,5,r_you_can_ally_green_cheat2,["leo","yaga","iczzy","z_swordsman01","eason","legge"],["iiaaHc"
      ,"iaHc:80iaHc:90iaHc:90iaHc:90i!aHc:90i!aHc:90i!aHc","*bdHb:210bdHb"],["battle3m2g6"],[1,1,1,1,2,2]],[5,23,s_vs,6,[r_enemy_team13_team24_ally,r_time_limit_20_min],["jason","eason","raye","z_sorcerer01","titto","z_swordsman01","heater","drew","z_axeman"],["iiaHc","*iiaHc:185iiaaHc:195iiaaHc","bkHb","bdHb:290b@dHb:295b@dHb"],["battle4g6"],[1,1,1,1,2,2,3,3,3]],[6,23,s_vs,7,[r_you_fix_money_1000,r_time_limit_10_min],["legge","sinan","taylor","saws","yaga","z_sorcerer01"],["$$$$$$$$$$$$$$$$$$$iiaHcHc","*$$$iiaHc:60iaHc:90iaHc"],["battle2m4"]],[5,23,s_vs,8,[r_enemy_up_ad_3,r_enemy_up_money_5,r_time_limit_20_min],["titto","vivian","shawn","leo","eason0","livermore","giggs","z_wrestler"],["iiaHcHc","bdHb:70ibdHb:90ibdHb","*iiaHc:230iiaHc:210iiaHc"],["battle3m2g2"],[1,1,1,2,2,2,2,2]],[6,23,s_vs,9,[r_enemy_team13_team24_ally,r_enemy_up_ad_3,r_enemy_up_money_3,r_time_limit_20_min],["raye","heater","azrael","eason0","vivian","z_axeman","saws","legge","z_sorcerer01"],["iiaHc","*iiaHc:180iaHcHc:195iiaHc"
      ,"iaHc","*iaHc:295iaHc"],["battle4g5"],[1,1,1,2,2,2,3,3,3]],[6,23,s_vs,10,[r_time_limit_20_min,r_enemy_castle_hp_x_2],["iczzy","gordon","eason","shawn","z_swordsman01"],["iiaaHc","*iiaHc:95iaHc:95iaHc"],["battle2m3f"]],[6,24,s_vs,11,[r_enemy_up_ad_3,r_enemy_die_join_remain],["z_sorcerer01","livermore","yaga","legge","eason","vivian"],["iiaaHc","iaHc:110iaHc:110iaHc","*iaHc:215iiaHc:215iiaaHc"],["battle3sw2"],[1,1,2,2,2,2]],[6,24,s_vs,12,[r_enemy_up_ad_3,r_time_limit_20_min,r_all_money_200,r_enemy_castle_hp_x_3],["giggs","raye","titto","iczzy","jenny","z_axeman"],["$$$iiaHcHc","$$$iiaHc:86iHc:86aHc:86iHc:86ia:86aHc:86iHc:86ia:86aHc:86iHc:86ia:86aHc:86iHc:86ia:86aHc:86iHc:86ia:86aHc"],["battle2s2f"]],[6,24,s_vs,13,[r_enemy_up_ad_3,r_enemy_earn_when_someone_out,r_enemy_castle_hp_x_2],["jenny","sinan","giggs","titto","eason","yaga","vivian","livermore"],["iiaHcHc","*bdHb:170bHb:190bHb","*bkHb","*iiaHc:270iiaHc:290iiaHc"],["battle4f"],[1,1,2,2,3,3,3,3]],[6,24,s_vs,14,[r_enemy_up_ad_3,r_enemy_castle_hp_x_3]
      ,["azrael","leo","taylor","saws","legge","z_wrestler"],["$iiaaHc","$*iiaHc:80iaHc:90iiaHc"],["battle2m5f"]],[6,24,s_vs,15,[r_enemy_up_ad_3,r_you_can_ally_green_cheat2,r_enemy_castle_hp_x_2,r_enemy_die_join_remain],["legge","taylor","leo","eason","lucas","shawn","drew"],["iiaaHc","*iiaHc:115iiaHc:115iiaaHc","*iaaHc:215iaHc:215iiaaHc"],["battle3sw3"],[1,1,1,1,2,2,2]],[6,24,s_vs,16,[r_enemy_up_ad_3,r_enemy_team13_team24_ally,r_you_can_ally_green_cheat3,r_enemy_castle_hp_x_2,r_enemy_die_join_remain],["azrael","livermore__0","saws","heater","iczzy","raye"],["iiaHcHcHc","*ia:170iaHc:190iaHc","*i:205ia@:205ia!:205ia@:205i@!","*iaHc:130iiaHc:270iia!:290iia@:295i!:295a@:295i!:295a@"],["battle4f2"],[1,1,2,3,3,3]]],[[6,24,s_battle,8,r_get_potion_every_3_defeat_and_you_lose_mp_when_no_hit_7s + r_add_5star_hero_when_clear,["lucas","jenny","leo","drew","heater","vivian","gordon","titto","iczzy","yaga","livermore","azrael"],[],["story06c_ex"]]],[[2,22,s_mission,1,r_enemy_2_backup,["eason0","jenny","shawn"
      ,"livermore__0"],[],["story04b_ex"]],[2,22,s_mission,2,r_enemy_2_backup,["gordon","leo","heater","sinan"],[],["temple"]],[2,22,s_mission,3,r_enemy_2_backup,["drew","saws","heater","legge"],[],["rock_dry"]],[2,22,s_mission,4,r_enemy_2_backup,["giggs","eason","raye","vivian"],[],["room1"]],[2,22,s_mission,5,r_enemy_2_backup,["yaga","taylor","eason","leo"],[],["village"]],[2,22,s_mission,6,r_enemy_2_backup,["jason","livermore","titto","lucas"],[],["prison_ex"]],[2,22,s_mission,7,r_enemy_2_backup,["livermore__0","legge","heater","jason"],[],["desertnight_ex"]],[5,22,s_mission,8,r_player_2_backup + r_enemy_4_backup,["sinan","leo","yaga","gordon","azrael","iczzy","taylor"],[],["story04a_ex"]],[5,22,s_mission,9,r_player_2_backup + r_enemy_4_backup,["titto","sinan","lucas","drew","iczzy","vivian","jenny"],[],["hill_dry"]],[2,23,s_mission,10,r_enemy_2_backup,["saws","eason0","heater","yaga"],[],["story06d2_ex"]],[2,23,s_mission,11,r_enemy_2_backup,["leo","giggs","azrael","saws"],[],["desert_ex"]]
      ,[5,23,s_mission,12,r_player_2_backup + r_enemy_4_backup,["gordon","leo","jason","raye","shawn","sinan","taylor"],[],["village2"]],[5,23,s_mission,13,r_player_2_backup + r_enemy_4_backup,["legge","raye","livermore","eason0","giggs","lucas","leo"],[],["story03a_ex"]],[5,23,s_mission,14,r_player_2_backup + r_enemy_4_backup,["giggs","vivian","raye","livermore__0","legge","yaga","heater"],[],["story06c_ex"]],[5,23,s_mission,15,r_player_2_backup + r_enemy_4_backup,["gordon","saws","eason","iczzy","azrael","titto","sinan"],[],["trees_grass_night_ex"]],[5,23,s_mission,16,r_player_2_backup + r_enemy_4_backup,["iczzy","raye","heater","yaga","azrael","eason","livermore"],[],["story06a_ex"]]],[[1,1,-1,-1,no_rule,["z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01"],[],["village2"]]]],[[],[[1,i,-1,-1,r_no_repeat_hero_all,[]]],[[1,i,-1,-1,r_no_repeat_hero_all,[]]],[[1,i,-2,-2,r_no_repeat_hero_all,[]]],[[i,i,-1,-1,no_rule,[],[],["m"]]],[[1,i,-1,-1,r_get_potion_every_2_defeat,[]]],[[i
      ,i,-1,-1,r_enemy_1_backup,[]]],[[]]],[[],[[1,i,-1,-1,r_no_repeat_hero_all,[]]],[[1,i,-1,-1,r_no_repeat_hero_all,[]]],[[1,i,-2,-2,r_no_repeat_hero_all,[]]],[[i,i,-1,-1,no_rule,[],[],["m"]]],[[1,i,-1,-1,r_get_potion_every_2_defeat,[]]],[[i,i,-1,-1,r_enemy_1_backup,[]]],[[]]]];
      
      public static var training_bg:Array = // method body index: 178 method index: 178
      [["forest_mud","rock_dry","trees_grass","hill_dry","story07d_ex","village"],["prison2_ex","forest_night_ex","trees_grass_night_ex","prison_ex","village2"],["story03a_ex","story06a_ex","temple"],["story04a_ex","story04b_ex","story06d_ex","desert_ex"],["story06d2_ex","story07b_ex"],["desertnight_ex"],["story06c_ex"],[]];
      
      public static var act_enemy_option:Array = // method body index: 178 method index: 178
      [["vivian","giggs","eason0","jenny","titto"],["gordon","drew","shawn","jason"],["legge","taylor","sinan","lucas","leo"],["iczzy"],["raye","heater","livermore__0"],["yaga","eason"],["saws","livermore"],[]];
      
      public static var act_soldier_option:Array = // method body index: 178 method index: 178
      [["z_villager01","z_dagger01","z_bandit01"],["z_cavalry01","z_infantry01","z_archer01"],["z_wrestler","z_sorcerer01"],["z_sickle01","z_swordsman01"],[],["z_iceman","z_skull"],["z_axeman"],[]];
      
      public static var my_soldier_option:Array = // method body index: 178 method index: 178
      [["z_infantry01","z_archer01"],[],["z_cavalry01"],[],["z_swordsman01"],[],[],[]];
      
      public static var SptRefList:Array = // method body index: 178 method index: 178
      [];
      
      public static var asq:Array = // method body index: 178 method index: 178
      [{
         "sq":5,
         "id":"z_infantry01"
      },{
         "sq":5,
         "id":"z_archer01"
      },{
         "sq":2,
         "id":"z_villager01"
      },{
         "sq":3,
         "id":"z_bandit01"
      },{
         "sq":3,
         "id":"z_dagger01"
      },{
         "sq":6,
         "id":"z_sickle01"
      },{
         "sq":3,
         "id":"z_woman01"
      },{
         "sq":8,
         "id":"z_cavalry01"
      },{
         "sq":12,
         "id":"z_wrestler"
      },{
         "sq":18,
         "id":"z_sorcerer01"
      },{
         "sq":12,
         "id":"z_swordsman01"
      },{
         "sq":10,
         "id":"z_iceman"
      },{
         "sq":10,
         "id":"z_skull"
      },{
         "sq":12,
         "id":"z_axeman"
      },{
         "sq":300,
         "id":"lucas2"
      },{
         "sq":100,
         "id":"lucas",
         "sl":[{
            "sid":"z_villager01",
            "slm":1
         },{
            "sid":"z_infantry01",
            "slm":6
         },{
            "sid":"z_archer01",
            "slm":1
         },{
            "sid":"z_cavalry01",
            "slm":3,
            "times":25
         },{
            "sid":"z_swordsman01",
            "slm":1
         }]
      },{
         "sq":100,
         "id":"drew",
         "sl":[{
            "sid":"z_villager01",
            "slm":1
         },{
            "sid":"z_infantry01",
            "slm":8
         },{
            "sid":"z_archer01",
            "slm":1
         },{
            "sid":"z_cavalry01",
            "slm":1
         },{
            "sid":"z_wrestler",
            "slm":1
         }]
      },{
         "sq":100,
         "id":"shawn",
         "sl":[{
            "sid":"z_villager01",
            "slm":1
         },{
            "sid":"z_archer01",
            "slm":6,
            "times":16
         },{
            "sid":"z_infantry01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":2,
            "times":35
         },{
            "sid":"z_sorcerer01",
            "slm":1,
            "times":40
         }]
      },{
         "sq":70,
         "id":"jenny",
         "sl":[{
            "sid":"z_infantry01",
            "slm":5
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_woman01",
            "slm":1,
            "times":50
         },{
            "sid":"z_cavalry01",
            "slm":4,
            "times":20
         }]
      },{
         "sq":100,
         "id":"gordon",
         "sl":[{
            "sid":"z_infantry01",
            "slm":6
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_woman01",
            "slm":1,
            "times":60
         },{
            "sid":"z_cavalry01",
            "slm":2
         },{
            "sid":"z_axeman",
            "slm":1
         }]
      },{
         "sq":30,
         "id":"giggs",
         "sl":[{
            "sid":"z_bandit01",
            "slm":4,
            "times":18
         },{
            "sid":"z_dagger01",
            "slm":4
         },{
            "sid":"z_bandit01",
            "slm":3,
            "times":30,
            "h":"h"
         },{
            "sid":"z_wrestler",
            "slm":1,
            "times":40
         }]
      },{
         "sq":80,
         "id":"jason",
         "sl":[{
            "sid":"z_bandit01",
            "slm":4
         },{
            "sid":"z_dagger01",
            "slm":4
         },{
            "sid":"z_sickle01",
            "slm":2,
            "times":25
         },{
            "sid":"z_bandit01",
            "slm":1,
            "times":30,
            "h":"h"
         },{
            "sid":"z_sickle01",
            "slm":1,
            "times":30,
            "h":"h"
         }]
      },{
         "sq":150,
         "id":"legge",
         "sl":[{
            "sid":"z_infantry01",
            "slm":6,
            "times":16
         },{
            "sid":"z_archer01",
            "slm":3
         },{
            "sid":"z_cavalry01",
            "slm":2
         },{
            "sid":"z_swordsman01",
            "slm":1
         }]
      },{
         "sq":200,
         "id":"yaga",
         "sl":[{
            "sid":"z_infantry01",
            "slm":5
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_swordsman01",
            "slm":2
         }]
      },{
         "sq":250,
         "id":"taylor",
         "sl":[{
            "sid":"z_infantry01",
            "slm":6
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":2
         },{
            "sid":"z_sorcerer01",
            "slm":2,
            "times":30
         }]
      },{
         "sq":200,
         "id":"heater",
         "sl":[{
            "sid":"z_infantry01",
            "slm":4
         },{
            "sid":"z_archer01",
            "slm":3
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_skull",
            "slm":1,
            "times":45
         },{
            "sid":"z_sorcerer01",
            "slm":1
         }]
      },{
         "sq":200,
         "id":"iczzy",
         "sl":[{
            "sid":"z_infantry01",
            "slm":4
         },{
            "sid":"z_archer01",
            "slm":3
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_iceman",
            "slm":1,
            "times":35
         },{
            "sid":"z_sorcerer01",
            "slm":1
         }]
      },{
         "sq":200,
         "id":"raye",
         "sl":[{
            "sid":"z_infantry01",
            "slm":4
         },{
            "sid":"z_archer01",
            "slm":3
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_wrestler",
            "slm":1,
            "times":30
         },{
            "sid":"z_sorcerer01",
            "slm":1
         }]
      },{
         "sq":50,
         "id":"titto",
         "sl":[{
            "sid":"z_bandit01",
            "slm":3
         },{
            "sid":"z_dagger01",
            "slm":3
         },{
            "sid":"z_infantry01",
            "slm":1
         },{
            "sid":"z_archer01",
            "slm":1
         },{
            "sid":"z_bandit01",
            "slm":3,
            "times":30,
            "h":"h"
         },{
            "sid":"z_wrestler",
            "slm":1,
            "times":40
         }]
      },{
         "sq":250,
         "id":"sinan",
         "sl":[{
            "sid":"z_infantry01",
            "slm":7,
            "times":24
         },{
            "sid":"z_archer01",
            "slm":2,
            "times":24
         },{
            "sid":"z_cavalry01",
            "slm":1,
            "times":35
         },{
            "sid":"z_sorcerer01",
            "slm":1
         },{
            "sid":"z_cavalry01",
            "slm":1,
            "times":40,
            "h":"m"
         }]
      },{
         "sq":200,
         "id":"leo",
         "sl":[{
            "sid":"z_infantry01",
            "slm":4,
            "times":16
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":4
         },{
            "sid":"z_swordsman01",
            "slm":2,
            "times":25
         }]
      },{
         "sq":150,
         "id":"eason0",
         "sl":[{
            "sid":"z_infantry01",
            "slm":3,
            "times":16
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_swordsman01",
            "slm":4
         }]
      },{
         "sq":250,
         "id":"eason",
         "sl":[{
            "sid":"z_infantry01",
            "slm":3,
            "times":16
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_swordsman01",
            "slm":3,
            "times":29
         },{
            "sid":"z_sorcerer01",
            "slm":1,
            "times":35
         }]
      },{
         "sq":50,
         "id":"vivian",
         "sl":[{
            "sid":"z_infantry01",
            "slm":5
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_woman01",
            "slm":1,
            "times":50
         },{
            "sid":"z_cavalry01",
            "slm":1
         },{
            "sid":"z_swordsman01",
            "slm":3,
            "times":40
         }]
      },{
         "sq":400,
         "id":"livermore",
         "sl":[{
            "sid":"z_infantry01",
            "slm":4
         },{
            "sid":"z_cavalry01",
            "slm":4
         },{
            "sid":"z_axeman",
            "slm":1,
            "times":30
         },{
            "sid":"z_sorcerer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":1,
            "times":40,
            "h":"t"
         }]
      },{
         "sq":100,
         "id":"saws",
         "sl":[{
            "sid":"z_infantry01",
            "slm":6
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_woman01",
            "slm":1,
            "times":60
         },{
            "sid":"z_cavalry01",
            "slm":2
         },{
            "sid":"z_axeman",
            "slm":1
         }]
      },{
         "sq":500,
         "id":"azrael",
         "sl":[{
            "sid":"z_infantry01",
            "slm":3,
            "times":16
         },{
            "sid":"z_archer01",
            "slm":2
         },{
            "sid":"z_cavalry01",
            "slm":3
         },{
            "sid":"z_swordsman01",
            "slm":3,
            "times":29
         },{
            "sid":"z_sorcerer01",
            "slm":1,
            "times":35
         },{
            "sid":"z_cavalry01",
            "slm":1,
            "times":40,
            "h":"m"
         }]
      }];
      
      public static var charListOrder:Array = // method body index: 178 method index: 178
      ["lucas","drew","shawn","jenny","jason","gordon","taylor","legge","eason","vivian","yaga","leo","giggs","titto","sinan","iczzy","heater","raye","eason0","livermore","saws","azrael"];
      
      public static var cloneRefI:Array = // method body index: 178 method index: 178
      ["-----","lucas","drew","shawn","jenny","taylor","leo","legge","eason","yaga","jason","gordon","giggs","titto","sinan","iczzy","heater","raye","vivian"];
      
      public static var _IsSoldier:Array = // method body index: 178 method index: 178
      [];
      
      public static var _SoldierNumber:Array = // method body index: 178 method index: 178
      [];
      
      public static var _SoldierReserved:Array = // method body index: 178 method index: 178
      [];
      
      public static var draw_cache:Array = // method body index: 178 method index: 178
      [];
      
      public static var pow:Array = // method body index: 178 method index: 178
      [];
      
      public static var phpPath:String = // method body index: 178 method index: 178
      "http://s.herofighter.com/";
      
      public static var maintainence_popup:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var news_popup:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var news_url:String = // method body index: 178 method index: 178
      "";
      
      public static var trial:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var logged_in:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var ac_id:int = // method body index: 178 method index: 178
      0;
      
      public static var ac_email:String = // method body index: 178 method index: 178
      "";
      
      public static var ac_cc:String = // method body index: 178 method index: 178
      "";
      
      public static var ac_session:int = // method body index: 178 method index: 178
      0;
      
      public static var ac_name:String = // method body index: 178 method index: 178
      "";
      
      public static var ac_sum:int = // method body index: 178 method index: 178
      0;
      
      public static var cw:int = // method body index: 178 method index: 178
      13;
      
      public static var st:int = // method body index: 178 method index: 178
      61;
      
      public static var ln:int = // method body index: 178 method index: 178
      107;
      
      public static var ac_stage:int = // method body index: 178 method index: 178
      0;
      
      public static var storyChosen_max:int = // method body index: 178 method index: 178
      6;
      
      public static var storyLevel:Number = // method body index: 178 method index: 178
      1;
      
      public static var ac_maxLevel:int = // method body index: 178 method index: 178
      16;
      
      public static var ac_namechg_left:int = // method body index: 178 method index: 178
      -1;
      
      public static var ac_waiting_uplev:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var ac_waiting_uplev_msg:String = // method body index: 178 method index: 178
      "";
      
      public static var ac_session_hang:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var r:Array = // method body index: 178 method index: 178
      [];
      
      public static var rp:int = // method body index: 178 method index: 178
      0;
      
      public static var cid:int = // method body index: 178 method index: 178
      0;
      
      public static var connectionRequested:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var failedConnect:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var disconnecting:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var maxclients:int = // method body index: 178 method index: 178
      4;
      
      public static var numclient:int = // method body index: 178 method index: 178
      0;
      
      public static var client:Array = // method body index: 178 method index: 178
      [];
      
      public static var manlist:Array = // method body index: 178 method index: 178
      [];
      
      public static var manlistUpdated:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var manlistNumChanged:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var connecting:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var focusingChat:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var soundVol:Number = // method body index: 178 method index: 178
      1;
      
      public static var musicVol:Number = // method body index: 178 method index: 178
      0.8;
      
      public static var musicT:SoundTransform = // method body index: 178 method index: 178
      null;
      
      public static var musicC:SoundChannel = // method body index: 178 method index: 178
      null;
      
      public static var musicSoundObj:Sound = // method body index: 178 method index: 178
      null;
      
      public static var bgRandom:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var musicRandom:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var storyChosen:Story = // method body index: 178 method index: 178
      null;
      
      public static var storyIdChosen:String = // method body index: 178 method index: 178
      "";
      
      public static var storyChosen_i:int = // method body index: 178 method index: 178
      0;
      
      public static var bgIdChosen:String = // method body index: 178 method index: 178
      "random";
      
      public static var music:String = // method body index: 178 method index: 178
      "random";
      
      public static var mp:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var horse:int = // method body index: 178 method index: 178
      3;
      
      public static var giantObj:int = // method body index: 178 method index: 178
      5;
      
      public static var diff:int = // method body index: 178 method index: 178
      2;
      
      public static var test:int = // method body index: 178 method index: 178
      0;
      
      public static var norlev:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var dino:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var soldierNumber:int = // method body index: 178 method index: 178
      1;
      
      public static var soldierReserved:int = // method body index: 178 method index: 178
      1;
      
      public static var gameMode:String = // method body index: 178 method index: 178
      "";
      
      public static var vsMode:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var battleMode:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var storyMode:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var battleType:int = // method body index: 178 method index: 178
      1111;
      
      public static var battleTeamNo:int = // method body index: 178 method index: 178
      4;
      
      public static var battle3ArmyOrder:int = // method body index: 178 method index: 178
      0;
      
      public static var battleLocalTeam:int = // method body index: 178 method index: 178
      -1;
      
      public static var presetType:int = // method body index: 178 method index: 178
      -1;
      
      public static var servermode:String = // method body index: 178 method index: 178
      "WAITROOM";
      
      public static var serverpage:String = // method body index: 178 method index: 178
      "WAITROOM";
      
      public static var serverprepage:String = // method body index: 178 method index: 178
      "";
      
      public static var serverstory_i:int = // method body index: 178 method index: 178
      0;
      
      public static var serverCount:int = // method body index: 178 method index: 178
      6;
      
      public static var serverCounting:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var serverCountAction:String = // method body index: 178 method index: 178
      "";
      
      public static var serverCountAtPage:String = // method body index: 178 method index: 178
      "";
      
      public static var serverSomeonePause:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var serverSomeonePause_text:String = // method body index: 178 method index: 178
      "";
      
      public static var serverClientPage:String = // method body index: 178 method index: 178
      "";
      
      public static var serverAllInYourPage:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var serverNotInYourPageText:String = // method body index: 178 method index: 178
      "";
      
      public static var serverAllStartedGame:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var ssf:int = // method body index: 178 method index: 178
      -1;
      
      public static var lastDrawDur:int = // method body index: 178 method index: 178
      0;
      
      public static var lastRunDur:int = // method body index: 178 method index: 178
      0;
      
      public static var packing:int = // method body index: 178 method index: 178
      2;
      
      public static var latency:int = // method body index: 178 method index: 178
      0;
      
      public static var latencyToAdd:int = // method body index: 178 method index: 178
      0;
      
      public static var waitwhenfight:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var officialWebsiteURL:String = // method body index: 178 method index: 178
      "http://www.herofighter.com/";
      
      public static var bgm:Array = // method body index: 178 method index: 178
      [];
      
      public static var bgmLoading:Array = // method body index: 178 method index: 178
      [];
      
      public static var autoZoom:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var pos:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var lang:String = // method body index: 178 method index: 178
      null;
      
      public static var apsf:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var halfres:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var smoo:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var smoo_backup:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var smoo_backuped:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var nowSaving:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var item_attack:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var attack:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var attackHash:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var atk_canBePicked:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_catcheeThrown:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_catch:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_ride:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_pick:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_canBeStanded:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_burnOther:int = // method body index: 178 method index: 178
      -1;
      
      public static var atk_shockOther:int = // method body index: 178 method index: 178
      -1;
      
      public static var pt:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var ptHash:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var limbInfoFile:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var story:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var storyHash:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var bgInfoFile:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var bg:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var tempxxxInfoFile:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var spt:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var sptHash:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var iteHash:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var limb:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var limbBelongsTo:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var bitmapData:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var pngByteArray:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var crop:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var r0:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var startLoadTime:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var reloadTrial:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var fileLoadError:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var fileLoadedSize:Array = // method body index: 178 method index: 178
      new Array();
      
      public static const reloadTime:int = // method body index: 178 method index: 178
      500;
      
      public static const reloadTimeSptLmi:int = // method body index: 178 method index: 178
      3000;
      
      public static const reloadTimeSptLmiAdd:int = // method body index: 178 method index: 178
      200;
      
      public static var shadowBm:BitmapData = // method body index: 178 method index: 178
      null;
      
      public static var shadowBmB:BitmapData = // method body index: 178 method index: 178
      null;
      
      public static var shadowBmH:BitmapData = // method body index: 178 method index: 178
      null;
      
      public static var shadowBmBH:BitmapData = // method body index: 178 method index: 178
      null;
      
      public static var loadingLmiFiles:Array = // method body index: 178 method index: 178
      [];
      
      public static var loadingSptFiles:Array = // method body index: 178 method index: 178
      [];
      
      public static var spt_has_unload_bitmap:Array = // method body index: 178 method index: 178
      [];
      
      public static var spt_is_being_loaded:Array = // method body index: 178 method index: 178
      [];
      
      public static var lmi_is_being_loaded:Array = // method body index: 178 method index: 178
      [];
      
      public static var loadingBitmapFiles:Array = // method body index: 178 method index: 178
      [];
      
      public static var lmiFiles:Array = // method body index: 178 method index: 178
      ["lmi_data/model0.lmi","lmi_data/global.lmi","lmi_data/animal.lmi","lmi_data/item.lmi","lmi_data/bg.lmi","lmi_data/lucas.lmi","lmi_data/drew.lmi","lmi_data/shawn.lmi"];
      
      private static var storylist_xml:Class = // method body index: 178 method index: 178
      Global_storylist_xml;
      
      private static var story01_xml:Class = // method body index: 178 method index: 178
      Global_story01_xml;
      
      private static var story02_xml:Class = // method body index: 178 method index: 178
      Global_story02_xml;
      
      private static var story03_xml:Class = // method body index: 178 method index: 178
      Global_story03_xml;
      
      private static var story04_xml:Class = // method body index: 178 method index: 178
      Global_story04_xml;
      
      private static var story05_xml:Class = // method body index: 178 method index: 178
      Global_story05_xml;
      
      private static var story06_xml:Class = // method body index: 178 method index: 178
      Global_story06_xml;
      
      private static var story07_xml:Class = // method body index: 178 method index: 178
      Global_story07_xml;
      
      private static var bgm_01:Class = // method body index: 178 method index: 178
      Global_bgm_01;
      
      private static var bgm_02:Class = // method body index: 178 method index: 178
      Global_bgm_02;
      
      private static var bgm_03:Class = // method body index: 178 method index: 178
      Global_bgm_03;
      
      private static var bgm_04:Class = // method body index: 178 method index: 178
      Global_bgm_04;
      
      private static var bgm_05:Class = // method body index: 178 method index: 178
      Global_bgm_05;
      
      private static var bgm_06:Class = // method body index: 178 method index: 178
      Global_bgm_06;
      
      private static var bgm_07:Class = // method body index: 178 method index: 178
      Global_bgm_07;
      
      private static var bgm_08:Class = // method body index: 178 method index: 178
      Global_bgm_08;
      
      private static var bgm_09:Class = // method body index: 178 method index: 178
      Global_bgm_09;
      
      private static var bgm_10:Class = // method body index: 178 method index: 178
      Global_bgm_10;
      
      private static var bgm_11:Class = // method body index: 178 method index: 178
      Global_bgm_11;
      
      private static var bgm_12:Class = // method body index: 178 method index: 178
      Global_bgm_12;
      
      private static var bgm_13:Class = // method body index: 178 method index: 178
      Global_bgm_13;
      
      private static var bgm_14:Class = // method body index: 178 method index: 178
      Global_bgm_14;
      
      private static var bgm_15:Class = // method body index: 178 method index: 178
      Global_bgm_15;
      
      private static var bgm_16:Class = // method body index: 178 method index: 178
      Global_bgm_16;
      
      private static var bgm_17:Class = // method body index: 178 method index: 178
      Global_bgm_17;
      
      public static var bgmFilesEmbedded:Array = // method body index: 178 method index: 178
      [];
      
      public static var bgms:Array = // method body index: 178 method index: 178
      [["02.mp3","03.mp3","05.mp3","06.mp3","08.mp3","09.mp3","10.mp3","12.mp3","14.mp3","15.mp3","16.mp3","17.mp3"],["01.mp3","04.mp3","07.mp3"],["11.mp3"]];
      
      public static var loadBinaryFileCount:int = // method body index: 178 method index: 178
      0;
      
      private static const globalDat:Class = // method body index: 178 method index: 178
      Global_globalDat;
      
      private static const model0Lmi:Class = // method body index: 178 method index: 178
      Global_model0Lmi;
      
      private static const lucasLmi:Class = // method body index: 178 method index: 178
      Global_lucasLmi;
      
      private static const drewLmi:Class = // method body index: 178 method index: 178
      Global_drewLmi;
      
      private static const shawnLmi:Class = // method body index: 178 method index: 178
      Global_shawnLmi;
      
      private static const globalLmi:Class = // method body index: 178 method index: 178
      Global_globalLmi;
      
      private static const animalLmi:Class = // method body index: 178 method index: 178
      Global_animalLmi;
      
      private static const itemLmi:Class = // method body index: 178 method index: 178
      Global_itemLmi;
      
      private static const z_villager01Lmi:Class = // method body index: 178 method index: 178
      Global_z_villager01Lmi;
      
      private static const leggeLmi:Class = // method body index: 178 method index: 178
      Global_leggeLmi;
      
      private static const z_bandit01Lmi:Class = // method body index: 178 method index: 178
      Global_z_bandit01Lmi;
      
      private static const jasonLmi:Class = // method body index: 178 method index: 178
      Global_jasonLmi;
      
      private static const jennyLmi:Class = // method body index: 178 method index: 178
      Global_jennyLmi;
      
      private static const gordonLmi:Class = // method body index: 178 method index: 178
      Global_gordonLmi;
      
      private static const giggsLmi:Class = // method body index: 178 method index: 178
      Global_giggsLmi;
      
      private static const yagaLmi:Class = // method body index: 178 method index: 178
      Global_yagaLmi;
      
      private static const taylorLmi:Class = // method body index: 178 method index: 178
      Global_taylorLmi;
      
      private static const heaterLmi:Class = // method body index: 178 method index: 178
      Global_heaterLmi;
      
      private static const iczzyLmi:Class = // method body index: 178 method index: 178
      Global_iczzyLmi;
      
      private static const rayeLmi:Class = // method body index: 178 method index: 178
      Global_rayeLmi;
      
      private static const tittoLmi:Class = // method body index: 178 method index: 178
      Global_tittoLmi;
      
      private static const easonLmi:Class = // method body index: 178 method index: 178
      Global_easonLmi;
      
      private static const sinanLmi:Class = // method body index: 178 method index: 178
      Global_sinanLmi;
      
      private static const leoLmi:Class = // method body index: 178 method index: 178
      Global_leoLmi;
      
      private static const bgLmi:Class = // method body index: 178 method index: 178
      Global_bgLmi;
      
      private static const z_infantry01Lmi:Class = // method body index: 178 method index: 178
      Global_z_infantry01Lmi;
      
      private static const z_woman01Lmi:Class = // method body index: 178 method index: 178
      Global_z_woman01Lmi;
      
      private static const z_wrestlerLmi:Class = // method body index: 178 method index: 178
      Global_z_wrestlerLmi;
      
      private static const z_icemanLmi:Class = // method body index: 178 method index: 178
      Global_z_icemanLmi;
      
      private static const z_skullLmi:Class = // method body index: 178 method index: 178
      Global_z_skullLmi;
      
      private static const lucas2Lmi:Class = // method body index: 178 method index: 178
      Global_lucas2Lmi;
      
      private static const vivianLmi:Class = // method body index: 178 method index: 178
      Global_vivianLmi;
      
      private static const livermoreLmi:Class = // method body index: 178 method index: 178
      Global_livermoreLmi;
      
      private static const sawsLmi:Class = // method body index: 178 method index: 178
      Global_sawsLmi;
      
      private static const azraelLmi:Class = // method body index: 178 method index: 178
      Global_azraelLmi;
      
      public static var lmiFilesEmbedded:Array = // method body index: 178 method index: 178
      [];
      
      public static var sptFiles:Array = // method body index: 178 method index: 178
      ["spt_data/global.spt","spt_data/model0.spt","spt_data/item.spt","spt_data/lucas.spt","spt_data/horse.spt","spt_data/horse_monster.spt","spt_data/horse_triceratops.spt","spt_data/drew.spt","spt_data/shawn.spt","spt_data/jenny.spt","spt_data/gordon.spt","spt_data/giggs.spt","spt_data/jason.spt","spt_data/legge.spt","spt_data/yaga.spt","spt_data/taylor.spt","spt_data/heater.spt","spt_data/iczzy.spt","spt_data/raye.spt","spt_data/titto.spt","spt_data/eason.spt","spt_data/sinan.spt","spt_data/leo.spt","spt_data/livermore.spt","spt_data/eason0.spt","spt_data/vivian.spt","spt_data/saws.spt","spt_data/azrael.spt","spt_data/z_infantry01.spt","spt_data/z_archer01.spt","spt_data/z_cavalry01.spt","spt_data/z_villager01.spt","spt_data/z_bandit01.spt","spt_data/z_dagger01.spt","spt_data/z_woman01.spt","spt_data/z_sickle01.spt","spt_data/z_wrestler.spt","spt_data/z_sorcerer01.spt","spt_data/z_swordsman01.spt","spt_data/z_axeman.spt","spt_data/z_iceman.spt","spt_data/z_skull.spt","spt_data/lucas2.spt"
      ,"spt_data/kids.spt"];
      
      private static const sawsSpt:Class = // method body index: 178 method index: 178
      Global_sawsSpt;
      
      private static const drewSpt:Class = // method body index: 178 method index: 178
      Global_drewSpt;
      
      private static const giggsSpt:Class = // method body index: 178 method index: 178
      Global_giggsSpt;
      
      private static const sinanSpt:Class = // method body index: 178 method index: 178
      Global_sinanSpt;
      
      private static const model0Spt:Class = // method body index: 178 method index: 178
      Global_model0Spt;
      
      private static const globalSpt:Class = // method body index: 178 method index: 178
      Global_globalSpt;
      
      private static const itemSpt:Class = // method body index: 178 method index: 178
      Global_itemSpt;
      
      private static const lucasSpt:Class = // method body index: 178 method index: 178
      Global_lucasSpt;
      
      private static const shawnSpt:Class = // method body index: 178 method index: 178
      Global_shawnSpt;
      
      private static const horseSpt:Class = // method body index: 178 method index: 178
      Global_horseSpt;
      
      private static const horseMonsterSpt:Class = // method body index: 178 method index: 178
      Global_horseMonsterSpt;
      
      private static const horseTriceratopsSpt:Class = // method body index: 178 method index: 178
      Global_horseTriceratopsSpt;
      
      private static const jennySpt:Class = // method body index: 178 method index: 178
      Global_jennySpt;
      
      private static const gordonSpt:Class = // method body index: 178 method index: 178
      Global_gordonSpt;
      
      private static const jasonSpt:Class = // method body index: 178 method index: 178
      Global_jasonSpt;
      
      private static const leggeSpt:Class = // method body index: 178 method index: 178
      Global_leggeSpt;
      
      private static const yagaSpt:Class = // method body index: 178 method index: 178
      Global_yagaSpt;
      
      private static const taylorSpt:Class = // method body index: 178 method index: 178
      Global_taylorSpt;
      
      private static const heaterSpt:Class = // method body index: 178 method index: 178
      Global_heaterSpt;
      
      private static const iczzySpt:Class = // method body index: 178 method index: 178
      Global_iczzySpt;
      
      private static const rayeSpt:Class = // method body index: 178 method index: 178
      Global_rayeSpt;
      
      private static const tittoSpt:Class = // method body index: 178 method index: 178
      Global_tittoSpt;
      
      private static const easonSpt:Class = // method body index: 178 method index: 178
      Global_easonSpt;
      
      private static const leoSpt:Class = // method body index: 178 method index: 178
      Global_leoSpt;
      
      private static const z_infantry01Spt:Class = // method body index: 178 method index: 178
      Global_z_infantry01Spt;
      
      private static const z_archer01Spt:Class = // method body index: 178 method index: 178
      Global_z_archer01Spt;
      
      private static const z_cavalry01Spt:Class = // method body index: 178 method index: 178
      Global_z_cavalry01Spt;
      
      private static const z_villager01Spt:Class = // method body index: 178 method index: 178
      Global_z_villager01Spt;
      
      private static const z_bandit01Spt:Class = // method body index: 178 method index: 178
      Global_z_bandit01Spt;
      
      private static const z_dagger01Spt:Class = // method body index: 178 method index: 178
      Global_z_dagger01Spt;
      
      private static const z_sickle01Spt:Class = // method body index: 178 method index: 178
      Global_z_sickle01Spt;
      
      private static const z_woman01Spt:Class = // method body index: 178 method index: 178
      Global_z_woman01Spt;
      
      private static const z_wrestlerSpt:Class = // method body index: 178 method index: 178
      Global_z_wrestlerSpt;
      
      private static const z_sorcerer01Spt:Class = // method body index: 178 method index: 178
      Global_z_sorcerer01Spt;
      
      private static const z_swordsman01Spt:Class = // method body index: 178 method index: 178
      Global_z_swordsman01Spt;
      
      private static const z_icemanSpt:Class = // method body index: 178 method index: 178
      Global_z_icemanSpt;
      
      private static const z_skullSpt:Class = // method body index: 178 method index: 178
      Global_z_skullSpt;
      
      private static const lucas2Spt:Class = // method body index: 178 method index: 178
      Global_lucas2Spt;
      
      private static const vivianSpt:Class = // method body index: 178 method index: 178
      Global_vivianSpt;
      
      private static const eason0Spt:Class = // method body index: 178 method index: 178
      Global_eason0Spt;
      
      private static const z_axemanSpt:Class = // method body index: 178 method index: 178
      Global_z_axemanSpt;
      
      private static const livermoreSpt:Class = // method body index: 178 method index: 178
      Global_livermoreSpt;
      
      private static const azraelSpt:Class = // method body index: 178 method index: 178
      Global_azraelSpt;
      
      private static const kidsSpt:Class = // method body index: 178 method index: 178
      Global_kidsSpt;
      
      public static var sptFilesEmbedded:Array = // method body index: 178 method index: 178
      [];
      
      private static const bg0Bgi:Class = // method body index: 178 method index: 178
      Global_bg0Bgi;
      
      private static var PNGTotalBytesLoaded:int = // method body index: 178 method index: 178
      0;
      
      public static var hmat:Matrix = // method body index: 178 method index: 178
      new Matrix(0.5,0,0,0.5,0,0);
      
      public static var gdBm:BitmapData = // method body index: 178 method index: 178
      null;
      
      public static var uiArray:Array = // method body index: 178 method index: 178
      new Array();
      
      public static var matrix:Matrix = // method body index: 178 method index: 178
      new Matrix();
      
      public static var tf:TextField = // method body index: 178 method index: 178
      new TextField();
      
      public static var tfm:TextFormat = // method body index: 178 method index: 178
      new TextFormat();
      
      public static var loadingDot:String = // method body index: 178 method index: 178
      ".";
      
      public static var loadpercent:int = // method body index: 178 method index: 178
      0;
      
      public static var beginloading:Boolean = // method body index: 178 method index: 178
      true;
      
      public static var runtimeloading:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var allLmiLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var allSptLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var allBgiLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var globalDatLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var globalDatLoading:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var StoryLangExist:Array = // method body index: 178 method index: 178
      [];
      
      public static var loadingLang_storyid:String = // method body index: 178 method index: 178
      null;
      
      public static var loadingLang_lang:String = // method body index: 178 method index: 178
      null;
      
      public static var loadingLang_justdone:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var tempPathA:Array = // method body index: 178 method index: 178
      [];
      
      public static var loadingText:String = // method body index: 178 method index: 178
      "";
      
      public static var loadtimeOffSet:int = // method body index: 178 method index: 178
      600;
      
      public static var randomseed1:int = // method body index: 178 method index: 178
      123;
      
      public static var randomseed2:int = // method body index: 178 method index: 178
      123;
      
      public static var loading_take_rest:int = // method body index: 178 method index: 178
      0;
      
      public static var loading_take_rest0:int = // method body index: 178 method index: 178
      1;
      
      public static var counttime:Array = // method body index: 178 method index: 178
      [];
      
      public static var playerNames:Array = // method body index: 178 method index: 178
      null;
      
      public static var keys:Array = // method body index: 178 method index: 178
      null;
      
      public static var keysOccupied:Array = // method body index: 178 method index: 178
      null;
      
      public static var keysOccupiedHappened:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var computerName:String = // method body index: 178 method index: 178
      "";
      
      public static var location:String = // method body index: 178 method index: 178
      "00";
      
      public static var connectionMethod:int = // method body index: 178 method index: 178
      0;
      
      public static var roomIP:String = // method body index: 178 method index: 178
      "";
      
      public static var roomPort:int = // method body index: 178 method index: 178
      0;
      
      public static var roomIP_toConnect:String = // method body index: 178 method index: 178
      "";
      
      public static var roomPort_toConnect:int = // method body index: 178 method index: 178
      0;
      
      public static var keysP:Array = // method body index: 178 method index: 178
      null;
      
      public static var keysB:Array = // method body index: 178 method index: 178
      null;
      
      public static var defaultKeys:Array = // method body index: 178 method index: 178
      [[87,83,65,68,74,75,73,67,72,85,78,77,80,70],[104,98,100,102,101,96,107,109,1,2,3,4,9,11],[38,40,37,39,66,78,77,188,5,6,7,8,10,12]];
      
      public static var cropX:int = // method body index: 178 method index: 178
      0;
      
      public static var cropY:int = // method body index: 178 method index: 178
      0;
      
      public static var onBeforeUnloadJavaScript:XML = // method body index: 178 method index: 178
      <javascript><![CDATA[function ()
	    {
			window.onbeforeunload = function (evt) 
			{
				var message = "Choose 'Cancel' if you don't want to quit the game.";
				if (typeof evt == 'undefine') 
				{
					evt = window.event;
				}
				if (evt) 
				{
					evt.returnValue = message;
				}
				return message;
			}
		}]]></javascript>;
      
      public static var langWords:Array = // method body index: 178 method index: 178
      [];
      
      public static var testing:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var loading:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var sptFilesToLoad:Array = // method body index: 178 method index: 178
      [];
      
      public static var sptFilesToLoad_begin:Array = // method body index: 178 method index: 178
      [];
      
      public static var lmiFilesToLoad:Array = // method body index: 178 method index: 178
      [];
      
      public static var bmpFilesToLoad:Array = // method body index: 178 method index: 178
      [];
      
      public static var bmpFilesToLoad_for_bg:Array = // method body index: 178 method index: 178
      [];
      
      public static var bmp_need_halved:Array = // method body index: 178 method index: 178
      [];
      
      public static var itemAgToLoad:Array = // method body index: 178 method index: 178
      [];
      
      public static var itemFrameToLoad:Array = // method body index: 178 method index: 178
      [];
      
      public static var bgToLoad:Array = // method body index: 178 method index: 178
      [];
      
      public static var demandLmiLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var demandSptLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var demandBmpLoaded:Boolean = // method body index: 178 method index: 178
      false;
      
      public static var bgToLoad_hash:Array = // method body index: 178 method index: 178
      [];
      
      public static var sptFilesToLoad_hash:Array = // method body index: 178 method index: 178
      [];
      
      public static var cr:Array = // method body index: 178 method index: 178
      [];
      
      public static var crt:Array = // method body index: 178 method index: 178
      [["vivian","eason0","eason","legge"],["eason0","vivian","legge","leo","yaga"],["eason","vivian","legge","leo","yaga"],["legge","vivian","eason","eason0","yaga"],["sinan","titto"],["leo","lucas","eason","eason0","yaga"],["lucas","leo","drew","shawn","yaga"],["drew","shawn","lucas","yaga"],["shawn","drew","lucas","yaga"],["jenny","yaga"],["taylor","yaga"],["yaga","eason","eason0","legge","leo","lucas","shawn","drew","jenny","taylor"],["iczzy","heater","raye"],["heater","raye","iczzy"],["raye","iczzy","heater"]];
      
      public static var energy_interval:int = // method body index: 178 method index: 178
      0;
      
      public static var energy_wait_sec:int = // method body index: 178 method index: 178
      0;
      
      public static var next_check_name_time:Date = // method body index: 178 method index: 178
      new Date(1980,0,1,0,0,0);
      
      public static var last_namechange_time:Date = // method body index: 178 method index: 178
      new Date(1980,0,1,0,0,0);
      
      public static var earnedHero:Array = // method body index: 178 method index: 178
      [];
      
      SptRefList["z_archer01"] = SptRefList["spt_data/z_archer01.spt"] = SptRefList["spt_data/z_archer01.spt0"] = ["model0"];
      SptRefList["lucas"] = SptRefList["spt_data/lucas.spt"] = SptRefList["spt_data/lucas.spt0"] = ["model0"];
      SptRefList["z_sorcerer01"] = SptRefList["spt_data/z_sorcerer01.spt"] = SptRefList["spt_data/z_sorcerer01.spt0"] = ["model0"];
      SptRefList["yaga"] = SptRefList["spt_data/yaga.spt"] = SptRefList["spt_data/yaga.spt0"] = ["model0"];
      SptRefList["z_infantry01"] = SptRefList["spt_data/z_infantry01.spt"] = SptRefList["spt_data/z_infantry01.spt0"] = ["model0"];
      SptRefList["z_sickle01"] = SptRefList["spt_data/z_sickle01.spt"] = SptRefList["spt_data/z_sickle01.spt0"] = ["model0"];
      SptRefList["global"] = SptRefList["spt_data/global.spt"] = SptRefList["spt_data/global.spt0"] = ["model0"];
      SptRefList["lincoln"] = SptRefList["spt_data/lincoln.spt"] = SptRefList["spt_data/lincoln.spt0"] = ["lucas","model0"];
      SptRefList["trevor"] = SptRefList["spt_data/trevor.spt"] = SptRefList["spt_data/trevor.spt0"] = ["lucas","model0"];
      SptRefList["eason"] = SptRefList["spt_data/eason.spt"] = SptRefList["spt_data/eason.spt0"] = ["model0"];
      SptRefList["z_iceman"] = SptRefList["spt_data/z_iceman.spt"] = SptRefList["spt_data/z_iceman.spt0"] = ["model0"];
      SptRefList["giggs"] = SptRefList["spt_data/giggs.spt"] = SptRefList["spt_data/giggs.spt0"] = ["model0"];
      SptRefList["sinan"] = SptRefList["spt_data/sinan.spt"] = SptRefList["spt_data/sinan.spt0"] = ["jenny","model0"];
      SptRefList["z_skull"] = SptRefList["spt_data/z_skull.spt"] = SptRefList["spt_data/z_skull.spt0"] = ["model0"];
      SptRefList["horse"] = SptRefList["spt_data/horse.spt"] = SptRefList["spt_data/horse.spt0"] = ["model0"];
      SptRefList["z_dagger01"] = SptRefList["spt_data/z_dagger01.spt"] = SptRefList["spt_data/z_dagger01.spt0"] = ["model0"];
      SptRefList["z_axeman"] = SptRefList["spt_data/z_axeman.spt"] = SptRefList["spt_data/z_axeman.spt0"] = ["model0"];
      SptRefList["item"] = SptRefList["spt_data/item.spt"] = SptRefList["spt_data/item.spt0"] = ["model0"];
      SptRefList["horse_triceratops"] = SptRefList["spt_data/horse_triceratops.spt"] = SptRefList["spt_data/horse_triceratops.spt0"] = ["model0"];
      SptRefList["lucas2"] = SptRefList["spt_data/lucas2.spt"] = SptRefList["spt_data/lucas2.spt0"] = ["lucas","model0"];
      SptRefList["z_villager01"] = SptRefList["spt_data/z_villager01.spt"] = SptRefList["spt_data/z_villager01.spt0"] = ["model0"];
      SptRefList["leo"] = SptRefList["spt_data/leo.spt"] = SptRefList["spt_data/leo.spt0"] = ["lucas","model0"];
      SptRefList["horse_monster"] = SptRefList["spt_data/horse_monster.spt"] = SptRefList["spt_data/horse_monster.spt0"] = ["model0"];
      SptRefList["gordon"] = SptRefList["spt_data/gordon.spt"] = SptRefList["spt_data/gordon.spt0"] = ["model0"];
      SptRefList["saws"] = SptRefList["spt_data/saws.spt"] = SptRefList["spt_data/saws.spt0"] = ["model0"];
      SptRefList["azrael"] = SptRefList["spt_data/azrael.spt"] = SptRefList["spt_data/azrael.spt0"] = ["model0","leo"];
      SptRefList["vivian"] = SptRefList["spt_data/vivian.spt"] = SptRefList["spt_data/vivian.spt0"] = ["jenny","model0"];
      SptRefList["iczzy"] = SptRefList["spt_data/iczzy.spt"] = SptRefList["spt_data/iczzy.spt0"] = ["model0"];
      SptRefList["z_swordsman01"] = SptRefList["spt_data/z_swordsman01.spt"] = SptRefList["spt_data/z_swordsman01.spt0"] = ["model0"];
      SptRefList["livermore"] = SptRefList["spt_data/livermore.spt"] = SptRefList["spt_data/livermore.spt0"] = ["model0"];
      SptRefList["z_cavalry01"] = SptRefList["spt_data/z_cavalry01.spt"] = SptRefList["spt_data/z_cavalry01.spt0"] = ["model0"];
      SptRefList["eason0"] = SptRefList["spt_data/eason0.spt"] = SptRefList["spt_data/eason0.spt0"] = ["leo","lucas","model0"];
      SptRefList["raye"] = SptRefList["spt_data/raye.spt"] = SptRefList["spt_data/raye.spt0"] = ["model0"];
      SptRefList["titto"] = SptRefList["spt_data/titto.spt"] = SptRefList["spt_data/titto.spt0"] = ["model0"];
      SptRefList["shawn"] = SptRefList["spt_data/shawn.spt"] = SptRefList["spt_data/shawn.spt0"] = ["model0"];
      SptRefList["z_bandit01"] = SptRefList["spt_data/z_bandit01.spt"] = SptRefList["spt_data/z_bandit01.spt0"] = ["model0"];
      SptRefList["kids"] = SptRefList["spt_data/kids.spt"] = SptRefList["spt_data/kids.spt0"] = ["leo","lucas","model0"];
      SptRefList["jason"] = SptRefList["spt_data/jason.spt"] = SptRefList["spt_data/jason.spt0"] = ["model0"];
      SptRefList["drew"] = SptRefList["spt_data/drew.spt"] = SptRefList["spt_data/drew.spt0"] = ["model0"];
      SptRefList["legge"] = SptRefList["spt_data/legge.spt"] = SptRefList["spt_data/legge.spt0"] = ["model0"];
      SptRefList["z_woman01"] = SptRefList["spt_data/z_woman01.spt"] = SptRefList["spt_data/z_woman01.spt0"] = ["jenny","model0"];
      SptRefList["heater"] = SptRefList["spt_data/heater.spt"] = SptRefList["spt_data/heater.spt0"] = ["model0"];
      SptRefList["jenny"] = SptRefList["spt_data/jenny.spt"] = SptRefList["spt_data/jenny.spt0"] = ["model0"];
      SptRefList["z_wrestler"] = SptRefList["spt_data/z_wrestler.spt"] = SptRefList["spt_data/z_wrestler.spt0"] = ["model0"];
      SptRefList["model0"] = SptRefList["spt_data/model0.spt"] = SptRefList["spt_data/model0.spt0"] = [];
      SptRefList["taylor"] = SptRefList["spt_data/taylor.spt"] = SptRefList["spt_data/taylor.spt0"] = ["model0"];
      draw_cache["horse"] = true;
      draw_cache["z_dagger01"] = true;
      draw_cache["z_bandit01"] = true;
      draw_cache["z_cavalry01"] = true;
      draw_cache["z_infantry01"] = true;
      draw_cache["z_archer01"] = true;
      pow["lucas"] = {
         "i":1,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"a",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":1000,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["drew"] = {
         "i":2,
         "hp0":550,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["shawn"] = {
         "i":3,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["jenny"] = {
         "i":4,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["taylor"] = {
         "i":5,
         "hp0":500,
         "mp0":500,
         "str0":520,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":4,
         "lc":1
      };
      pow["leo"] = {
         "i":6,
         "hp0":600,
         "mp0":500,
         "str0":530,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":4,
         "lc":1
      };
      pow["legge"] = {
         "i":7,
         "hp0":500,
         "mp0":500,
         "str0":520,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":4,
         "lc":1
      };
      pow["eason"] = {
         "i":8,
         "hp0":600,
         "mp0":500,
         "str0":540,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":5,
         "lc":1
      };
      pow["yaga"] = {
         "i":9,
         "hp0":500,
         "mp0":500,
         "str0":540,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":5,
         "lc":1
      };
      pow["jason"] = {
         "i":10,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["gordon"] = {
         "i":11,
         "hp0":550,
         "mp0":500,
         "str0":510,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":4,
         "lc":1
      };
      pow["giggs"] = {
         "i":12,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["titto"] = {
         "i":13,
         "hp0":550,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["sinan"] = {
         "i":14,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":4,
         "lc":1
      };
      pow["iczzy"] = {
         "i":15,
         "hp0":600,
         "mp0":500,
         "str0":540,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":5,
         "lc":1
      };
      pow["heater"] = {
         "i":16,
         "hp0":600,
         "mp0":500,
         "str0":540,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":5,
         "lc":1
      };
      pow["raye"] = {
         "i":17,
         "hp0":600,
         "mp0":500,
         "str0":540,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":5,
         "lc":1
      };
      pow["vivian"] = {
         "i":18,
         "hp0":500,
         "mp0":500,
         "str0":490,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["livermore"] = {
         "i":19,
         "hp0":550,
         "mp0":500,
         "str0":550,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":5,
         "lc":1
      };
      pow["eason0"] = {
         "i":20,
         "hp0":500,
         "mp0":500,
         "str0":500,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":3,
         "lc":1
      };
      pow["saws"] = {
         "i":21,
         "hp0":550,
         "mp0":500,
         "str0":510,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":4,
         "lc":1
      };
      pow["azrael"] = {
         "i":22,
         "hp0":600,
         "mp0":500,
         "str0":560,
         "lv":1,
         "hp":0,
         "mp":0,
         "str":0,
         "exp":0,
         "state":"l",
         "hp_":0,
         "mp_":0,
         "str_":0,
         "lv_":0,
         "exp_":0,
         "c":0,
         "fake_hp":0,
         "stars":6,
         "lc":1
      };
      bgmFilesEmbedded["01.mp3"] = bgm_01;
      bgmFilesEmbedded["02.mp3"] = bgm_02;
      bgmFilesEmbedded["03.mp3"] = bgm_03;
      bgmFilesEmbedded["04.mp3"] = bgm_04;
      bgmFilesEmbedded["05.mp3"] = bgm_05;
      bgmFilesEmbedded["06.mp3"] = bgm_06;
      bgmFilesEmbedded["07.mp3"] = bgm_07;
      bgmFilesEmbedded["08.mp3"] = bgm_08;
      bgmFilesEmbedded["09.mp3"] = bgm_09;
      bgmFilesEmbedded["10.mp3"] = bgm_10;
      bgmFilesEmbedded["11.mp3"] = bgm_11;
      bgmFilesEmbedded["12.mp3"] = bgm_12;
      bgmFilesEmbedded["13.mp3"] = bgm_13;
      bgmFilesEmbedded["14.mp3"] = bgm_14;
      bgmFilesEmbedded["15.mp3"] = bgm_15;
      bgmFilesEmbedded["16.mp3"] = bgm_16;
      bgmFilesEmbedded["17.mp3"] = bgm_17;
      lmiFilesEmbedded["lmi_data/model0.lmi"] = model0Lmi;
      lmiFilesEmbedded["lmi_data/lucas.lmi"] = lucasLmi;
      lmiFilesEmbedded["lmi_data/drew.lmi"] = drewLmi;
      lmiFilesEmbedded["lmi_data/shawn.lmi"] = shawnLmi;
      lmiFilesEmbedded["lmi_data/global.lmi"] = globalLmi;
      lmiFilesEmbedded["lmi_data/animal.lmi"] = animalLmi;
      lmiFilesEmbedded["lmi_data/item.lmi"] = itemLmi;
      lmiFilesEmbedded["lmi_data/z_villager01.lmi"] = z_villager01Lmi;
      lmiFilesEmbedded["lmi_data/legge.lmi"] = leggeLmi;
      lmiFilesEmbedded["lmi_data/z_bandit01.lmi"] = z_bandit01Lmi;
      lmiFilesEmbedded["lmi_data/jason.lmi"] = jasonLmi;
      lmiFilesEmbedded["lmi_data/jenny.lmi"] = jennyLmi;
      lmiFilesEmbedded["lmi_data/gordon.lmi"] = gordonLmi;
      lmiFilesEmbedded["lmi_data/giggs.lmi"] = giggsLmi;
      lmiFilesEmbedded["lmi_data/yaga.lmi"] = yagaLmi;
      lmiFilesEmbedded["lmi_data/taylor.lmi"] = taylorLmi;
      lmiFilesEmbedded["lmi_data/heater.lmi"] = heaterLmi;
      lmiFilesEmbedded["lmi_data/iczzy.lmi"] = iczzyLmi;
      lmiFilesEmbedded["lmi_data/raye.lmi"] = rayeLmi;
      lmiFilesEmbedded["lmi_data/titto.lmi"] = tittoLmi;
      lmiFilesEmbedded["lmi_data/eason.lmi"] = easonLmi;
      lmiFilesEmbedded["lmi_data/sinan.lmi"] = sinanLmi;
      lmiFilesEmbedded["lmi_data/leo.lmi"] = leoLmi;
      lmiFilesEmbedded["lmi_data/bg.lmi"] = bgLmi;
      lmiFilesEmbedded["lmi_data/z_infantry01.lmi"] = z_infantry01Lmi;
      lmiFilesEmbedded["lmi_data/z_villager01.lmi"] = z_villager01Lmi;
      lmiFilesEmbedded["lmi_data/z_bandit01.lmi"] = z_bandit01Lmi;
      lmiFilesEmbedded["lmi_data/z_woman01.lmi"] = z_woman01Lmi;
      lmiFilesEmbedded["lmi_data/z_wrestler.lmi"] = z_wrestlerLmi;
      lmiFilesEmbedded["lmi_data/z_iceman.lmi"] = z_icemanLmi;
      lmiFilesEmbedded["lmi_data/z_skull.lmi"] = z_skullLmi;
      lmiFilesEmbedded["lmi_data/lucas2.lmi"] = lucas2Lmi;
      lmiFilesEmbedded["lmi_data/vivian.lmi"] = vivianLmi;
      lmiFilesEmbedded["lmi_data/livermore.lmi"] = livermoreLmi;
      lmiFilesEmbedded["lmi_data/saws.lmi"] = sawsLmi;
      lmiFilesEmbedded["lmi_data/azrael.lmi"] = azraelLmi;
      lmiFilesEmbedded["lmi_data/bg.lmi"] = bgLmi;
      sptFilesEmbedded["spt_data/model0.spt"] = model0Spt;
      sptFilesEmbedded["spt_data/global.spt"] = globalSpt;
      sptFilesEmbedded["spt_data/item.spt"] = itemSpt;
      sptFilesEmbedded["spt_data/lucas.spt"] = lucasSpt;
      sptFilesEmbedded["spt_data/drew.spt"] = drewSpt;
      sptFilesEmbedded["spt_data/shawn.spt"] = shawnSpt;
      sptFilesEmbedded["spt_data/horse.spt"] = horseSpt;
      sptFilesEmbedded["spt_data/horse_monster.spt"] = horseMonsterSpt;
      sptFilesEmbedded["spt_data/horse_triceratops.spt"] = horseTriceratopsSpt;
      sptFilesEmbedded["spt_data/jenny.spt"] = jennySpt;
      sptFilesEmbedded["spt_data/gordon.spt"] = gordonSpt;
      sptFilesEmbedded["spt_data/giggs.spt"] = giggsSpt;
      sptFilesEmbedded["spt_data/jason.spt"] = jasonSpt;
      sptFilesEmbedded["spt_data/legge.spt"] = leggeSpt;
      sptFilesEmbedded["spt_data/yaga.spt"] = yagaSpt;
      sptFilesEmbedded["spt_data/taylor.spt"] = taylorSpt;
      sptFilesEmbedded["spt_data/heater.spt"] = heaterSpt;
      sptFilesEmbedded["spt_data/iczzy.spt"] = iczzySpt;
      sptFilesEmbedded["spt_data/raye.spt"] = rayeSpt;
      sptFilesEmbedded["spt_data/titto.spt"] = tittoSpt;
      sptFilesEmbedded["spt_data/eason.spt"] = easonSpt;
      sptFilesEmbedded["spt_data/sinan.spt"] = sinanSpt;
      sptFilesEmbedded["spt_data/leo.spt"] = leoSpt;
      sptFilesEmbedded["spt_data/z_infantry01.spt"] = z_infantry01Spt;
      sptFilesEmbedded["spt_data/z_archer01.spt"] = z_archer01Spt;
      sptFilesEmbedded["spt_data/z_cavalry01.spt"] = z_cavalry01Spt;
      sptFilesEmbedded["spt_data/z_villager01.spt"] = z_villager01Spt;
      sptFilesEmbedded["spt_data/z_bandit01.spt"] = z_bandit01Spt;
      sptFilesEmbedded["spt_data/z_dagger01.spt"] = z_dagger01Spt;
      sptFilesEmbedded["spt_data/z_sickle01.spt"] = z_sickle01Spt;
      sptFilesEmbedded["spt_data/z_woman01.spt"] = z_woman01Spt;
      sptFilesEmbedded["spt_data/z_wrestler.spt"] = z_wrestlerSpt;
      sptFilesEmbedded["spt_data/z_sorcerer01.spt"] = z_sorcerer01Spt;
      sptFilesEmbedded["spt_data/z_swordsman01.spt"] = z_swordsman01Spt;
      sptFilesEmbedded["spt_data/z_iceman.spt"] = z_icemanSpt;
      sptFilesEmbedded["spt_data/z_skull.spt"] = z_skullSpt;
      sptFilesEmbedded["spt_data/lucas2.spt"] = lucas2Spt;
      sptFilesEmbedded["spt_data/vivian.spt"] = vivianSpt;
      sptFilesEmbedded["spt_data/eason0.spt"] = eason0Spt;
      sptFilesEmbedded["spt_data/z_axeman.spt"] = z_axemanSpt;
      sptFilesEmbedded["spt_data/livermore.spt"] = livermoreSpt;
      sptFilesEmbedded["spt_data/saws.spt"] = sawsSpt;
      sptFilesEmbedded["spt_data/azrael.spt"] = azraelSpt;
      sptFilesEmbedded["spt_data/kids.spt"] = kidsSpt;
      langWords["premium_account"] = {
         "en":"Premium Account ",
         "b5":"特級帳戶 "
      };
      langWords["cavalry_coming"] = {
         "en":"Cavalries Coming!!!",
         "b5":"敵方騎兵靠近中!!!"
      };
      langWords["cavalry_coming"] = {
         "en":"Cavalries Coming!!!",
         "b5":"敵方騎兵靠近中!!!"
      };
      langWords["enemy_ambush"] = {
         "en":"Enemy Ambush!!!",
         "b5":"敵方伏兵出現!!!"
      };
      langWords["enemy_reinforcement"] = {
         "en":"Enemy Reinforcements!!!",
         "b5":"敵方增援部隊出現!!!"
      };
      langWords["enemy_strikesback"] = {
         "en":"Enemy strikes back!!!",
         "b5":"敵方發動絕地反撀!!!"
      };
      langWords["enemy_earn_when_someone_out"] = {
         "en":"Castle destroyed. Remaining enemies get funding!",
         "b5":"敵軍城池被擊破，其餘敵軍獲金錢資助!"
      };
      langWords["char_unavailable"] = {
         "en":"This character will become available in future release.",
         "b5":"這角色將於未來版本中開放."
      };
      langWords["to_unlock"] = {
         "en":"This character is locked.  To unlock",
         "b5":"這角色被封鎖, 如要解封"
      };
      langWords["to_unlock_premium"] = {
         "en":"This is a premium character.  To unlock",
         "b5":"這角色是「特級角色」, 如要解封"
      };
      langWords["jenny_unlock"] = {
         "en":", you have to finish stage 2 or upgrade to \'Premium Account\'.",
         "b5":", 必須完成「第二話」故事 或 升級為「特級帳戶」."
      };
      langWords["gordon_unlock"] = {
         "en":", you have to finish stage 3 or upgrade to \'Premium Account\'.",
         "b5":", 必須完成「第三話」故事 或 升級為「特級帳戶」."
      };
      langWords["jason_unlock"] = {
         "en":", you have to finish stage 4 or upgrade to \'Premium Account\'.",
         "b5":", 必須完成「第四話」故事 或 升級為「特級帳戶」."
      };
      langWords["taylor_unlock"] = {
         "en":", you have to finish stage 5 or upgrade to \'Premium Account\'.",
         "b5":", 必須完成「第五話」故事 或 升級為「特級帳戶」."
      };
      langWords["giggs_unlock"] = {
         "en":" (together with Titto & Sinan), you have to finish stage 6 or upgrade to \'Premium Account\'.",
         "b5":" (連同 Titto, Sinan), 必須成「第六話」故事 或 升級為「特級帳戶」."
      };
      langWords["titto_unlock"] = {
         "en":" (together with Giggs & Sinan), you have to finish stage 6 or upgrade to \'Premium Account\'.",
         "b5":" (連同 Giggs, Sinan), 必須完成「第六話」故事 或 升級為「特級帳戶」."
      };
      langWords["sinan_unlock"] = {
         "en":" (together with Giggs & Titto), you have to finish stage 6 or upgrade to \'Premium Account\'.",
         "b5":" (連同 Giggs, Titto), 必須完成「第六話」故事 或 升級為「特級帳戶」."
      };
      langWords["legge_unlock"] = {
         "en":" (together with Vivian), you have to finish stage 7 at HARD difficulty or upgrade to \'Premium Account\'.",
         "b5":" (連同 Vivian), 必須於「困難」完成「第七話」故事 或 升級為「特級帳戶」."
      };
      langWords["vivian_unlock"] = {
         "en":" (together with Legge), you have to finish stage 7 at HARD difficulty or upgrade to \'Premium Account\'.",
         "b5":" (連同 Legge), 必須於「困難」完成「第七話」故事 或 升級為「特級帳戶」."
      };
      langWords["leo_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["eason_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["eason0_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["iczzy_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["heater_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["raye_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["livermore_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["saws_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["azrael_unlock"] = {
         "en":" (together with all other premium characters), you have to upgrade to \'Premium Account\'.",
         "b5":" (連同其他「特級角色」), 必須升級為「特級帳戶」."
      };
      langWords["lucas_desc"] = {
         "en":"A jack-of-all-trades swordsman, Lucas is an orphan from the battle between mankind and the demons, and also the youngest apprentice of Yaga.  His signature move Uppercut was taught by his brother Leo.",
         "b5":"萬能型劍士. 是人類與魔族大戰中幸存下來的孤兒, 亦是八神最年輕的徒弟. 其絕招昇龍斬乃他的哥哥龍奧所傳授."
      };
      langWords["drew_desc"] = {
         "en":"An orphan from the great battle, Drew was taken under Yaga’s wing and has been trained to become the powerful melee type warrior he is today.  Similar to Lucas and Shawn, Drew’s straightforwardness and loyalty binds their friendship together.",
         "b5":"近攻力量型戰士. 戰後孤兒, 八神的徒弟. 爽直重義, 與龍介、承影年紀相若, 感情甚篤. "
      };
      langWords["shawn_desc"] = {
         "en":"Shawn is yet another orphan from the great battle and also a pupil of Yaga along with his friends Lucas and Drew.  His boldness and decisive nature compliments him as a long-ranged archer. ",
         "b5":"遠攻型射箭手. 戰後孤兒, 八神的徒弟. 勇敢果斷, 與龍介、禇英年紀相若, 感情甚篤."
      };
      langWords["jenny_desc"] = {
         "en":"Under the tutorship of Yaga, Jenny is a defence minded lancer with a strong will hidden underneath her deceptively mild appearance.  Also an orphan from the great battle, she sees fellow apprentice Leo as her idol.",
         "b5":"防守型鋼槍手. 戰後孤兒, 八神的徒弟. 外柔內剛, 視師兄龍奧為偶像."
      };
      langWords["jason_desc"] = {
         "en":"A knife thrower of the tribe of the Dragons, Jason specialises in shooting daggers and boomerangs.  With the death of his family by the clan of the Phoenix to avenge, he hides within the Phoenix realms to seek the perfect opportunity.",
         "b5":"龍族飛刀手. 擅長飛刀及回力鏢攻擊. 因其家人死於鳳族軍隊之手, 故匿藏鳳族境內, 等待報復機會."
      };
      langWords["gordon_desc"] = {
         "en":"Gordon is a fierce warrior of the Dragon tribe that uses his battle axe to punish weak defences.  He and Saws are known as \"Dragon\'s Twin Pillars\".  As an seasoned fighter, he and the Hero Fighters are in charge of defending the eastern boarders of the Dragon tribe.",
         "b5":"龍族戰斧悍將, 與索思並稱為龍族雙璧. 擅長突破攻擊. 身經百戰, 與聖殿武士團負責龍族東部邊防工作."
      };
      langWords["taylor_desc"] = {
         "en":"Taylor is more of a complimentary type magician and is Yaga’s third apprentice.  His calm demeanour and meticulous attention to detail earns him the title of Master Intellect among the Temple of Hero.",
         "b5":"輔助型魔法師. 八神的第三名徒弟. 冷靜沉著, 心思細密, 為聖殿的第一智囊."
      };
      langWords["legge_desc"] = {
         "en":"As Yaga’s second apprentice, Legge is a master with the whip.  Though he sees Eason as his blood brother, he’s always a man of few words.",
         "b5":"使鞭好手. 八神的第二名徒弟. 沉默寡言, 視師兄刃遜為他的親哥哥一般."
      };
      langWords["eason_desc"] = {
         "en":"The most powerful Hero Fighter, he is Yaga\'s oldest apprentice.  His dream is to become the most powerful Hero Fighter.  Noticing Leo\'s potential, Eason sees him as a threat.  To master the Swordsless state, he gave up his blade.",
         "b5":"聖殿第一高手, 八神的大弟子, 是貴族的後裔. 夢想成為史上最強的聖殿武士. 意識到師弟龍奧的潛能, 視其為假想敵. 為了領略「無劍勝有劍」的奧義, 放棄用劍."
      };
      langWords["yaga_desc"] = {
         "en":"The leader of the Temple of Hero, he is the master of all the Hero Fighters, and has experienced twice war between the mankind and the demons.  He is the secret protector of the Sword of the Hero.",
         "b5":"聖殿的領袖(大長老), 眾聖殿武士的師傳. 經歷過兩次人類與魔族大戰... 保護著英雄之劍的秘密."
      };
      langWords["leo_desc"] = {
         "en":"A talented swordsman.  Has a strong sense of leadership, and is Yaga\'s most valued pupil.  Yaga sees him as his heir as the leader of the Temple of Hero.",
         "b5":"天才型劍士, 領悟力極強, 八神最心愛的弟子, 八神視他為大長老(聖殿領袖)的繼任人."
      };
      langWords["giggs_desc"] = {
         "en":"The Phoenix Tribe\'s cudgel wielder and the underling of Titto.  He is conceited, and is constantly fleeing when fighting the Dragon Tribe.",
         "b5":"鳳族使棍好手, 滔滔的手下, 自視甚高, 與龍族戰鬥時卻往往經常逃命."
      };
      langWords["titto_desc"] = {
         "en":"Commander of the Phoenix Tribe.  Has an obese body, and uses it as the main means of attack.  He is arrogant as well, and is secretly in love with his superior Sinan.",
         "b5":"鳳族將領, 體型肥胖, 擅長體術攻擊. 囂張傲慢, 一直暗戀他的上司善男."
      };
      langWords["sinan_desc"] = {
         "en":"A witch from the Phoenix tribe.  Specializing in Dark Magic, she\'s known for her viciousness in battle.  Some would describe her as a hopeless romantic, she claims to want a man that\'s more powerful than herself.",
         "b5":"鳳族巫師, 手段狠毒, 擅長黑魔法. 喜歡比自己強大的男人, 對愛情專一."
      };
      langWords["iczzy_desc"] = {
         "en":"One of the Phoenix Tribe\'s Big Three warriors.  Specialises in ice attacks.  He is arrogant and only listens to those more powerful than him.",
         "b5":"鳳族三巨頭之一, 擅長冰系攻擊. 心高氣傲, 只聽令比他強勁的人."
      };
      langWords["heater_desc"] = {
         "en":"One of the Phoenix Tribe\'s Big Three warriors.  Specialises in fire attacks.  Has a fiery personality, but values loyalty.",
         "b5":"鳳族三巨頭之一, 擅長火系攻擊. 性格火爆衝動, 卻很重情義. "
      };
      langWords["raye_desc"] = {
         "en":"One of the Phoenix Tribe\'s Big Three warriors.  Specialises in electric attacks.  The most muscular and most quick-witted of the three.",
         "b5":"鳳族三巨頭之一, 擅長雷系攻擊. 三巨頭中最為健碩, 不過亦是最機智的一個."
      };
      langWords["vivian_desc"] = {
         "en":"Eason and Legge\'s childhood friend.  Since she failed her entry test to become a Hero Fighter, she never became one of Yaga\'s apprentices.  She served as a private soldier for the Temple.",
         "b5":"刃遜、萊格自童年至今的好友, 同為戰爭孤兒, 由於未能通過聖殿的測試, 沒有成為聖殿武士. 曾經是聖殿的二等士兵."
      };
      langWords["livermore_desc"] = {
         "en":"The leader of the Moore clan.  Convinced that the Demon Lord\'s return was inevitable, he commanded his troops to invade Dragon.",
         "b5":"摩爾族人的首領, 為了迎接大魔王的來臨, 率軍攻打龍族, 與刃遜決一死戰."
      };
      langWords["eason0_desc"] = {
         "en":"Eason\'s younger self.   He\'s yet to master the \"Swordless State\".  He is Yaga\'s oldest apprentice.  His dream is to become the most powerful Hero Fighter.  Noticing Leo\'s potential, Eason sees him as a threat.",
         "b5":"年輕時代的刃遜, 未曾領略「無劍勝有劍」的奧義.  八神的大弟子, 是貴族的後裔. 夢想成為史上最強的聖殿武士. 意識到師弟龍奧的潛能, 視其為假想敵. "
      };
      langWords["saws_desc"] = {
         "en":"A member of the Royal Dragon Army.  He and Gordon are known as \"Dragon\'s Twin Pillars\".  He sports a hammer that matches his might.  While powerful, he\'s reckless, and tends to act before he thinks.  He believes that the ends justify the means.",
         "b5":"龍族皇家軍隊將軍, 以槌為武器, 與斧將戈登並稱為龍族雙璧. 武功雖高, 為人卻魯莽衝動, 貪功近利, 為求達到目的，不擇手段."
      };
      langWords["azrael_desc"] = {
         "en":"King of the Demon, Azrael\'s interests lie in enslaving humanity.  He was sealed away 15 years ago when defeated by Lincoln.  He arrived via a portal from the demon world, which forced Phoenix & Dragon to put their differences aside to fight a common enemy.",
         "b5":"魔族之王, 為要統治人界, 十五年前打開魔界入口, 率領魔族軍隊決戰龍族與鳳族聯軍, 最後被龍軒擊敗而被封印於「幽冥之壺」中。"
      };
      langWords["page_text"] = {
         "en":"Page",
         "b5":"頁"
      };
      langWords["prev_page_text"] = {
         "en":"Prev Page <",
         "b5":"前一頁 <"
      };
      langWords["next_page_text"] = {
         "en":"> Next Page",
         "b5":"> 後一頁"
      };
      langWords["level_text"] = {
         "en":"Level ",
         "b5":"等級 "
      };
      langWords["combat_text"] = {
         "en":"Strength: ",
         "b5":"戰鬥力: "
      };
      langWords["exp_text"] = {
         "en":"Exp: ",
         "b5":"經驗: "
      };
      langWords["hp_text"] = {
         "en":"HP: ",
         "b5":"HP: "
      };
      langWords["mp_text"] = {
         "en":"MP: ",
         "b5":"MP: "
      };
      langWords["move_list_text"] = {
         "en":"Special Moves...",
         "b5":"招式列表..."
      };
      langWords["trial_text"] = {
         "en":"Try the game",
         "b5":"遊戲試玩"
      };
      langWords["trial_texts"] = {
         "en":"(without Login)",
         "b5":"(無須登入)"
      };
      langWords["login_text"] = {
         "en":"Login",
         "b5":"登入"
      };
      langWords["reg_text"] = {
         "en":"Register",
         "b5":"註冊"
      };
      langWords["continue_text"] = {
         "en":"Continue",
         "b5":"繼續"
      };
      langWords["reg_texts"] = {
         "en":"(Free!)",
         "b5":"(終身免費!)"
      };
      langWords["forgetpasswrd_text"] = {
         "en":"Forget your password?",
         "b5":"忘記密碼?"
      };
      langWords["retrievepasswrd_text"] = {
         "en":"Retrieve your Password",
         "b5":"取回密碼"
      };
      langWords["wewillsendpwd_text"] = {
         "en":"We will send your password to your email account if your email is registered.",
         "b5":"如果你的電郵已被注冊, 你將會收到你帳戶密碼的電郵."
      };
      langWords["yourcurrentname_text"] = {
         "en":"You current display name: ",
         "b5":"你現在的顯示名稱: "
      };
      langWords["newname_text"] = {
         "en":"New display name:",
         "b5":"新的顯示名稱:"
      };
      langWords["changename_text"] = {
         "en":"Change name",
         "b5":"更改名稱"
      };
      langWords["changepwd_text"] = {
         "en":"Change password",
         "b5":"更改密碼"
      };
      langWords["changenametime1"] = {
         "en":"Notice: You can only change your display name for ",
         "b5":"注意: 更改名稱的次數是有限的. 你只剩 "
      };
      langWords["changenametime2"] = {
         "en":" more times!",
         "b5":" 次的更改機會."
      };
      langWords["usedupchangename_text"] = {
         "en":"Sorry.  You have changed name twice already and cannot change name again.",
         "b5":"抱歉. 你已經更改過名稱 2次數. 不能再更改名稱了."
      };
      langWords["namechanged_text"] = {
         "en":"Display name changed successfully!",
         "b5":"顯示名稱更改成功!"
      };
      langWords["newpwd_text"] = {
         "en":"New Password:",
         "b5":"新密碼:"
      };
      langWords["newpwd2_text"] = {
         "en":"New Password again:",
         "b5":"再次輸入新密碼:"
      };
      langWords["oldpwd_text"] = {
         "en":"Old Password:",
         "b5":"舊密碼:"
      };
      langWords["pwdchanged_text"] = {
         "en":"Password changed successfully!",
         "b5":"密碼更改成功!"
      };
      langWords["regn_text"] = {
         "en":"Account Registration",
         "b5":"玩家註冊"
      };
      langWords["email_text"] = {
         "en":"Email:",
         "b5":"電郵地址:"
      };
      langWords["email_sure_text"] = {
         "en":"Be sure that your email is correct!",
         "b5":"注意: 電郵地址必須正確!"
      };
      langWords["pwd_text"] = {
         "en":"Password:",
         "b5":"密碼:"
      };
      langWords["pwd2_text"] = {
         "en":"Password again:",
         "b5":"再次輸入密碼:"
      };
      langWords["display_name_text"] = {
         "en":"Display name:",
         "b5":"顯示名稱:"
      };
      langWords["display_name_tip_text"] = {
         "en":"The name you want others to see in network game.  Use of Bad language, Advertising, Discrimination in any form are not allowed and may subject to ban.",
         "b5":"連線時讓其他人看到的名字.  不可在名稱中包含粗言穢語, 廣告或岐視等字句. 違者可被停權."
      };
      langWords["cap_text"] = {
         "en":"Please enter the verification numbers above:",
         "b5":"請輸入上面的核對數字:"
      };
      langWords["reg_success"] = {
         "en":"Congratulations! Registration success!",
         "b5":" 恭喜您! 注冊成功!"
      };
      langWords["login_success"] = {
         "en":"Login successfully!",
         "b5":"登入成功!"
      };
      langWords["account_no"] = {
         "en":"Account Number: ",
         "b5":"帳戶號碼: "
      };
      langWords["code_error"] = {
         "en":"Verification numbers is incorrect.",
         "b5":"核對數字錯誤!"
      };
      langWords["samename_error"] = {
         "en":"Display name is already used by another player! Please change it.",
         "b5":"顯示名稱已被其他人使用! 請使用其他顯示名稱."
      };
      langWords["sameemail_error"] = {
         "en":"Email is already registered! To retrieve you password, please click on \'forget password\' at the Main Menu.",
         "b5":"電郵已被注冊! 要取回你的密碼, 請在主畫面點擊「忘記密碼」."
      };
      langWords["loginError"] = {
         "en":"Login failed. Password or Email incorrect!",
         "b5":"登入失敗. 密碼或電郵地址不正確!"
      };
      langWords["loginError2"] = {
         "en":"Login failed.",
         "b5":"登入失敗."
      };
      langWords["stageunlock1"] = {
         "en":"Stage ",
         "b5":"故事第 "
      };
      langWords["stageunlock2"] = {
         "en":" is unlocked!",
         "b5":" 關已被解封!"
      };
      langWords["charunlock1"] = {
         "en":"Character ",
         "b5":"角色 "
      };
      langWords["charunlock2"] = {
         "en":"(Level ",
         "b5":"(等級 "
      };
      langWords["charunlock3"] = {
         "en":") is unlocked!",
         "b5":") 已被解封!"
      };
      langWords["gainexp"] = {
         "en":" gains ",
         "b5":" 獲得經驗值 "
      };
      langWords["gainexp2"] = {
         "en":" exp   (",
         "b5":"   (多 "
      };
      langWords["gainexp3"] = {
         "en":" more to Lv Up)!",
         "b5":" 就升級)!"
      };
      langWords["levelupto"] = {
         "en":" Level Up to ",
         "b5":" 升級至 "
      };
      langWords["trialnonetwork"] = {
         "en":"You have to register/login first before you can join network game.",
         "b5":"你必須注冊/登入後, 才可進入連線遊戲."
      };
      langWords["trialtoreg"] = {
         "en":"Register now then you can save your gained experience.",
         "b5":"請即注冊, 完成後你就能儲存角色所獲取的經驗數值."
      };
      langWords["triallv2top"] = {
         "en":"(Experience deducted... Because unregistered user\'s character is not allowed to reach Level 3)",
         "b5":"(經驗值被扣除... 因為未注冊玩家的角色不被容許到等級 3)"
      };
      langWords["triallnounlock"] = {
         "en":"(No character is unlocked because you are not registered)",
         "b5":"(沒有角色被解封, 因為玩家還沒有注冊)"
      };
      langWords["trialstage3top"] = {
         "en":"(Sorry. Stage 4 cannot be unlocked for Unregistered user)",
         "b5":"(抱歉. 未注冊玩家不能解封第 4 關)"
      };
      langWords["reportleveltoserver"] = {
         "en":"Connecting server... adding experience for your using character(s)...",
         "b5":"正在連接伺服器中... 為你所選用的角色增加經驗值..."
      };
      langWords["reportleveltoserver_retry"] = {
         "en":"Server Connection error! Auto Retry in a few seconds...",
         "b5":"連接伺服器失敗! 幾秒後再自動嘗試連接..."
      };
      langWords["serversessionerror"] = {
         "en":"Connection Error!  You have to re-login again or otherwise you won\'t be able to save the game status.  This problem is possibly caused by multiple login at the same time of your account (or server maintenance)... ",
         "b5":"連接失敗! 你必須重新登入才能儲存角色經驗值. 這問題很可能是因為你的帳戶正在被多於一方同時登入(或伺服器維修中)所致..."
      };
      langWords["serversessionerror2"] = {
         "en":"Connection Error!  You have to re-login again or otherwise you won\'t be able to continue.  This problem is possibly caused by multiple login (at the same time) of your account (or server maintenance)... ",
         "b5":"連接失敗! 你必須重新登入才能繼續. 這問題很可能是因為你的帳戶正在被多於一方同時登入(或伺服器維修中)所致..."
      };
      langWords["serverdataerror"] = {
         "en":"Connection failed!  Data Error... You have to re-login the game.",
         "b5":"連接失敗! 資料有誤... 遊戲必須重新登入."
      };
      langWords["start_text"] = {
         "en":"START GAME",
         "b5":"開始遊戲"
      };
      langWords["network_text"] = {
         "en":"NETWORK GAME",
         "b5":"連線遊戲"
      };
      langWords["start_texts"] = {
         "en":"(single computer)",
         "b5":"(單機)"
      };
      langWords["network_texts"] = {
         "en":"(2 or more computers)",
         "b5":"(兩台電腦或以上)"
      };
      langWords["keySetting_text"] = {
         "en":"Key Setting",
         "b5":"按鍵設定"
      };
      langWords["charlist_text"] = {
         "en":"Character List",
         "b5":"角色一覽"
      };
      langWords["copyright_text"] = {
         "en":"Created by Marti Wong, ©2009-2012 Martial Studio Ltd., All rights reserved.",
         "b5":"作者：Marti Wong, ©2009-2012 Martial Studio Ltd, 版權所有 侵權必究"
      };
      langWords["OK"] = {
         "en":"OK",
         "b5":"確定"
      };
      langWords["OK2"] = {
         "en":"OK",
         "b5":"確定"
      };
      langWords["OK3"] = {
         "en":"OK",
         "b5":"確定"
      };
      langWords["Reset"] = {
         "en":"Reset",
         "b5":"重設"
      };
      langWords["Cancel"] = {
         "en":"Cancel",
         "b5":"取消"
      };
      langWords["Key Setting"] = {
         "en":"Key Setting",
         "b5":"按鍵設定"
      };
      langWords["Player "] = {
         "en":"Player ",
         "b5":"玩家"
      };
      langWords["UP"] = {
         "en":"UP button",
         "b5":"上鍵"
      };
      langWords["DOWN"] = {
         "en":"DOWN button",
         "b5":"下鍵"
      };
      langWords["LEFT"] = {
         "en":"LEFT button",
         "b5":"左鍵"
      };
      langWords["RIGHT"] = {
         "en":"RIGHT button",
         "b5":"右鍵"
      };
      langWords["ATTACK"] = {
         "en":"ATTACK button",
         "b5":"攻擊鍵"
      };
      langWords["JUMP"] = {
         "en":"JUMP button",
         "b5":"跳躍鍵"
      };
      langWords["GUARD"] = {
         "en":"GUARD button",
         "b5":"防禦鍵"
      };
      langWords["COMMAND"] = {
         "en":"COMMAND button",
         "b5":"指令鍵"
      };
      langWords["Already used"] = {
         "en":"Already used",
         "b5":"安鍵重複"
      };
      langWords["ClickToChange"] = {
         "en":"Click on it if you want to change it.",
         "b5":"如要設定這鍵, 請點擊它"
      };
      langWords["ClickToChangeName"] = {
         "en":"Click to change the display name of Player ",
         "b5":"如要為玩家"
      };
      langWords["ClickToChangeName2"] = {
         "en":".",
         "b5":" 改名, 請點擊這兒"
      };
      langWords["InputDisplayName"] = {
         "en":"Input the new display name of Player ",
         "b5":"請輸入玩家"
      };
      langWords["InputDisplayName2"] = {
         "en":"",
         "b5":" 的新名稱"
      };
      langWords["IllegalChar"] = {
         "en":"Cannot include \'[\' and \']\'",
         "b5":"不能包含 \'[\' 與 \']\'"
      };
      langWords["CannotChangeNameWhenFighting"] = {
         "en":"Sorry.  Cannot rename when fighting",
         "b5":"抱歉, 戰鬥時不能更改名稱."
      };
      langWords["ToChangeClickAbove"] = {
         "en":"To change the key setting, you have to click on a player\'s button above first.",
         "b5":"如要改變按鍵設定, 必須先點擊上面的按鍵."
      };
      langWords["ClickKeyOrPressKB"] = {
         "en":"Press a key on your keyboard (or Click on a key below) to set the ",
         "b5":"現在只要在鍵盤按下按鈕(或以滑鼠從下圖中選取), 就可設定"
      };
      langWords["Sorry"] = {
         "en":"Sorry",
         "b5":"對不起"
      };
      langWords["KeyNotSupported"] = {
         "en":"The key you just pressed is not supported.",
         "b5":"遊戲並不支援你剛才所按的鍵."
      };
      langWords["KeyNotSupported2"] = {
         "en":"key is not supported.",
         "b5":"鍵不被支援."
      };
      langWords["vsMode_text"] = {
         "en":"VS Mode",
         "b5":"VS 模式"
      };
      langWords["battleMode_text"] = {
         "en":"Battle Mode",
         "b5":"戰爭模式"
      };
      langWords["battleType_text"] = {
         "en":"Battle Type:",
         "b5":"戰爭勢力:"
      };
      langWords["presetType_text"] = {
         "en":"Preset Type:",
         "b5":"預設勢力:"
      };
      langWords["preset1"] = {
         "en":"Vs the strongest",
         "b5":"楚河漢界"
      };
      langWords["preset2"] = {
         "en":"4 Kingdoms",
         "b5":"割據四方"
      };
      langWords["preset3"] = {
         "en":"3 Kingdoms",
         "b5":"三國鼎立"
      };
      langWords["preset4"] = {
         "en":"Against the odds",
         "b5":"兵出祁山"
      };
      langWords["vs11"] = {
         "en":"1 vs 1",
         "b5":"1 vs 1"
      };
      langWords["vs22"] = {
         "en":"2 vs 2",
         "b5":"2 vs 2"
      };
      langWords["vs12"] = {
         "en":"1 vs 2",
         "b5":"1 vs 2"
      };
      langWords["vs111"] = {
         "en":"1·1·1",
         "b5":"1·1·1"
      };
      langWords["vs13"] = {
         "en":"1 vs 3",
         "b5":"1 vs 3"
      };
      langWords["vs1111"] = {
         "en":"1·1·1·1",
         "b5":"1·1·1·1"
      };
      langWords["vs112"] = {
         "en":"1·1·2",
         "b5":"1·1·2"
      };
      langWords["battleNoEnoughTeam1"] = {
         "en":"Not enough team!  In a ",
         "b5":"隊伍不足!  在"
      };
      langWords["battleNoEnoughTeam2"] = {
         "en":" battle game, you need ",
         "b5":"戰鬥中, 你需要 "
      };
      langWords["battleNoEnoughTeam3"] = {
         "en":" teams to start.  But now you only have ",
         "b5":" 個組隊才能開始遊戲.  可是你現在只有 "
      };
      langWords["battleNoEnoughTeam4"] = {
         "en":" teams.",
         "b5":" 個組隊."
      };
      langWords["battleNotAllowMoreThan5"] = {
         "en":"In battle mode, it is not allowed to have more than 5 heroes in a single team.",
         "b5":"在戰爭模式中, 同一組不可多於 5 個角色."
      };
      langWords["survivalMode_text"] = {
         "en":"Survival Mode",
         "b5":"生存模式"
      };
      langWords["storyMode_text"] = {
         "en":"Story Mode",
         "b5":"故事模式"
      };
      langWords["start_vs_text"] = {
         "en":"Start a VS Game",
         "b5":"開始 VS 遊戲"
      };
      langWords["start_story_text"] = {
         "en":"Start a STORY Game",
         "b5":"開始故事遊戲"
      };
      langWords["start_battle_text"] = {
         "en":"Start a Battle Game",
         "b5":"開始戰爭遊戲"
      };
      langWords["networkGame_title_text"] = {
         "en":"Network Game",
         "b5":"連線遊戲"
      };
      langWords["computerName_text"] = {
         "en":"Your Computer Name:",
         "b5":"你的電腦名稱:"
      };
      langWords["connectionMethod_text"] = {
         "en":"Connection Method:",
         "b5":"連線方式:"
      };
      langWords["findInRoomList"] = {
         "en":"Find a room in our official room list",
         "b5":"從官方提供的房間列表中尋找適當房間"
      };
      langWords["typeIP"] = {
         "en":"Type the IP address of the room manually",
         "b5":"人手輸入房間的 IP 地址"
      };
      langWords["location_text"] = {
         "en":"Your Location:",
         "b5":"你的所有地區:"
      };
      langWords["displayNameEmpty"] = {
         "en":"Display Name cannot be empty.",
         "b5":"必須填寫顯示名稱."
      };
      langWords["displayNameIllegalChar"] = {
         "en":"Display Name cannot include \'[\' and \']\'",
         "b5":"顯示名稱不能包含 \'[\' 與 \']\'"
      };
      langWords["emailEmpty"] = {
         "en":"Email cannot be empty.",
         "b5":"必須填寫電郵地址."
      };
      langWords["emailFormatError"] = {
         "en":"Email not correct.",
         "b5":"電郵地址格式不正確."
      };
      langWords["capEmpty"] = {
         "en":"Verification code cannot be empty.",
         "b5":"必須填寫核對數字."
      };
      langWords["pwdEmpty"] = {
         "en":"Password cannot be empty.",
         "b5":"必須填寫密碼."
      };
      langWords["pwd2Empty"] = {
         "en":"\'Password again\' cannot be empty.",
         "b5":"必須填寫「再次輸入密碼」."
      };
      langWords["pwd12NotSame"] = {
         "en":"\'Password\' and \'Password again\' cannot be different!",
         "b5":"「密碼」與「再次輸入密碼」必須完全相同!"
      };
      langWords["pwdCharError"] = {
         "en":"Password can only contain letters, numbers or , . ! ? : ; % $ # @ ~",
         "b5":"密碼只能包含英文字母、數目字或 , . ! ? : ; % $ # @ ~"
      };
      langWords["pwdLengthError"] = {
         "en":"Password must be 6 to 12 characters long",
         "b5":"密碼長度必須為 6 至 12."
      };
      langWords["compNameEmpty"] = {
         "en":"Computer Name cannot be empty.",
         "b5":"必須填寫電腦名稱."
      };
      langWords["ComNameIllegalChar"] = {
         "en":"Computer Name cannot include \'[\' and \']\'",
         "b5":"電腦名稱不能包含 \'[\' 與 \']\'"
      };
      langWords["roomIP_text"] = {
         "en":"Room IP address:",
         "b5":"房間 IP 地址:"
      };
      langWords["port_text"] = {
         "en":"Port:",
         "b5":"通訊埠 Port:"
      };
      langWords["ipEmpty"] = {
         "en":"Room IP address cannot be empty.",
         "b5":"必須填寫房間 IP 地址."
      };
      langWords["locationEmpty"] = {
         "en":"Please choose your location!",
         "b5":"請選擇你的所有地區!"
      };
      langWords["portError"] = {
         "en":"Port number must be an integer between 1 ~ 65533.",
         "b5":"Port(通訊埠) 必須為 1 ~ 65533 之間的整數."
      };
      langWords["connectionRemind_text"] = {
         "en":"To start a network game, someone has to run the \'Room server\' program.\nThis program allows up to 4 computers connecting together.\n" + "If you do not have \'Room server\' program, you can still find and join other\'s room in our official room list.\n" + "Or if you know a friend who has a \'Room Server\', you can join him/her by simply inputing his/her room IP address and Port.",
         "b5":"開始連線遊戲前, 必先有人開啓了「房間程式」, 然後讓最多 4 台玩家電腦同時連接.\n" + "如果你沒有「房間程式」, 你亦可從官方提供的房間列表中, 尋找到其他玩家的房間, 並且加入他們.\n" + "如果你有朋友開啓了「房間程式」, 你可直接輸入他的房間 IP 地址及 Port 通訊埠, 加入他的房間."
      };
      langWords["connectionHelp_text"] = {
         "en":"To download \'Room server\' and know more about Network connection, click here.",
         "b5":"如要下載「房間程式」或了解更多連線詳情, 請點擊這兒."
      };
      langWords["roomlist_title_text"] = {
         "en":"Room List",
         "b5":"房間列表"
      };
      langWords["noRoomFound_text"] = {
         "en":"No available rooms found in your location.\nYou or your friend may create a room yourself.\nclick here to know more.",
         "b5":"在你的「所在地區」找不到開放中的房間.\n你(或你的朋友)可嘗試開啓自己的房間.\n如果想知道更多詳情, 可點擊這兒."
      };
      langWords["roomServerVersionError_text"] = {
         "en":"Your Hero Fighter client program is outdated and might not work with latest version of server.  Please visit HeroFighter.com to get the most update version.",
         "b5":"你的 HeroFighter 遊戲程式版本太舊, 未能兼容現有的伺服器, 請到 HeroFighter.com 取得最新版的 HeroFighter 遊戲程式."
      };
      langWords["connecting_text"] = {
         "en":"Connecting. Please wait...",
         "b5":"連線中. 請稍等..."
      };
      langWords["waiting_text"] = {
         "en":"Please wait...",
         "b5":"請稍等..."
      };
      langWords["dg_room_t"] = {
         "en":"Last update time",
         "b5":"最後更新時間"
      };
      langWords["dg_room_rn"] = {
         "en":"Room Name",
         "b5":"房間名稱"
      };
      langWords["dg_room_dc"] = {
         "en":"Description (latency limit)",
         "b5":"房間簡述 (連線延遲上限)"
      };
      langWords["dg_room_st"] = {
         "en":"Status",
         "b5":"狀態"
      };
      langWords["dg_room_n"] = {
         "en":"Joined",
         "b5":"已連線"
      };
      langWords["dg_room_cc"] = {
         "en":"Location",
         "b5":"地區"
      };
      langWords["dg_room_nl"] = {
         "en":"Max.",
         "b5":"最多連線"
      };
      langWords["dg_room_ppl"] = {
         "en":"People Inside (latency)",
         "b5":"現有玩家 (連線延遲)"
      };
      langWords["dg_room_pw"] = {
         "en":"Has password?",
         "b5":"需要密碼?"
      };
      langWords["Need"] = {
         "en":"Yes",
         "b5":"需要密碼"
      };
      langWords["No Need"] = {
         "en":"No",
         "b5":"不需要密碼"
      };
      langWords["wait"] = {
         "en":"Waiting for joining",
         "b5":"等待玩家加入"
      };
      langWords["waiting_other_player_text"] = {
         "en":"Waiting for other player(s)...",
         "b5":"正在等待其他玩家..."
      };
      langWords["help_text"] = {
         "en":"Help",
         "b5":"幫助說明"
      };
      langWords["back_text"] = {
         "en":"Back",
         "b5":"返回"
      };
      langWords["back_text2"] = {
         "en":"Back",
         "b5":"返回"
      };
      langWords["clickback"] = {
         "en":"Click on \'Back\'",
         "b5":"按下「返回」"
      };
      langWords["next_text"] = {
         "en":"Next",
         "b5":"下一步"
      };
      langWords["clicknext"] = {
         "en":"Click on \'Next\'",
         "b5":"按下「下一步」"
      };
      langWords["clicknext_count"] = {
         "en":"Going to Next page...",
         "b5":"即將進入「下一步」..."
      };
      langWords["joinRoom_text"] = {
         "en":"Join Room",
         "b5":"加入房間"
      };
      langWords["error_connectingRoomList_text"] = {
         "en":"Sorry. Failed to connect to the server!",
         "b5":"抱歉, 未能跟伺服器聯絡!"
      };
      langWords["error_connectingServer_text"] = {
         "en":"Sorry. Failed to connect to the server!",
         "b5":"抱歉, 未能跟伺服器聯絡!"
      };
      langWords["error_Reg_text"] = {
         "en":"Sorry. Registration Failed...",
         "b5":"抱歉. 注冊失敗..."
      };
      langWords["error_chgpwd_pwdwrong_text"] = {
         "en":"Sorry. Changing password Failed... The \'Old password\' is incorrect!",
         "b5":"抱歉. 更改密碼失敗... 你所輸入的「舊密碼」錯誤!"
      };
      langWords["error_chgnam_pwdwrong_text"] = {
         "en":"Sorry. Changing display name Failed... The password is incorrect!",
         "b5":"抱歉. 更改顯示名稱失敗... 你所輸入的密碼錯誤!"
      };
      langWords["error_chgpwd_text"] = {
         "en":"Sorry. Changing password Failed...",
         "b5":"抱歉. 更改密碼失敗..."
      };
      langWords["error_chgnam_text"] = {
         "en":"Sorry. Changing display name Failed...",
         "b5":"抱歉. 更改顯示名稱失敗..."
      };
      langWords["error_connectionLost_text"] = {
         "en":"Sorry. Connection Lost!",
         "b5":"抱歉, 連線中斷!"
      };
      langWords["error_synch_text"] = {
         "en":"Synchronization error! Connection closed.",
         "b5":"連線同步發生故障! 中斷連線."
      };
      langWords["error_connectingRoomServer_text"] = {
         "en":"Sorry. Failed to connect to the room!",
         "b5":"抱歉, 未能跟房間聯絡!"
      };
      langWords["error_roomVersion_text"] = {
         "en":"Sorry. Version of Room program and your game program doesn\'t matched! Please visit HeroFighter.com to get the most update version of both programs.",
         "b5":"抱歉, 房間跟遊戲的版本不兼容, 請到 HeroFighter.com 取得最新版的遊戲和房間程式!"
      };
      langWords["error_roomFull_text"] = {
         "en":"Sorry. Room is full already!",
         "b5":"抱歉, 房間已滿!"
      };
      langWords["error_latTooHigh_text"] = {
         "en":"Sorry. Your latency exceeds this room\'s latency limit.  You may join other room which is closer to your location (so to get less latency) or join the room without latency limit.",
         "b5":"抱歉, 你的連線延遲超出房間上限. 你可加入一些較為鄰近的房間(會有較少的連線延遲), 或加入一些沒有延遲限制的房間."
      };
      langWords["error_roomFighting_text"] = {
         "en":"Sorry. A fight is started in the room and doesn\'t allow to join!",
         "b5":"抱歉, 對戰進行中, 不容許加入!"
      };
      langWords["InputPassword"] = {
         "en":"Please input the room password:",
         "b5":"請輸入房間密碼:"
      };
      langWords["error_roomPassword_text"] = {
         "en":"Sorry. Room password is not correct!",
         "b5":"抱歉, 房間密碼不正確!"
      };
      langWords["waitingRoom_text"] = {
         "en":"Waiting Room",
         "b5":"等候室"
      };
      langWords["disconnect_text"] = {
         "en":"Disconnect",
         "b5":"中斷連線"
      };
      langWords["disconnect_alert_text"] = {
         "en":"Are you sure to disconnect and leave the room?",
         "b5":"你確定要中斷連線及離開房間嗎?"
      };
      langWords["type_to_chat_text"] = {
         "en":"[Type here to Chat]",
         "b5":"[可在這兒打字聊天]"
      };
      langWords["latencyHelp_text"] = {
         "en":"Latency refers to the time (number of frames) it takes for a network data to be transported between the game program and the room server. " + "It mainly depends on the connection distance. In one network game, different players can have different latency. " + "Latency\'s minimum value is 1. The larger the latency, the longer time for the game to response to your key press.  Therefore, a player " + "with shorter latency has an advantage over a player with longer latency. (Latency is not fixed and might be adjusted when a fight is in progress)",
         "b5":"把資料從遊戲程式傳送到房間伺服器所需要的時間(幀數), 稱為「連線延遲」. 它主要取決於連線的距離. " + "在同一連線遊戲中, 不同玩家可能會有不同「連線延遲」.  「連線延遲」的最少值為 1\n「連線延遲」越大, 遊戲對按鍵的反應便會越慢. " + "即是說, 「連線延遲」較短的玩家會較具優勢. \n(「連線延遲」並不是固定的, 它可能會在戰鬥進行時被調整)"
      };
      langWords["latencyHelp2_text"] = {
         "en":"You can manually increase your latency by clicking on \'Increase your latency by 2 frames\'.  Notice that this function may unnecessarily increase the response time of the game and is generally not recommended. " + "However, this function may be useful in the following circumstances:\n" + "1. You want to challenge another player who has a much higher latency than you.  You want a fair game and so to increase your latency.\n" + "2. If you found the network game very laggy (because your computer is not fast enough, or you started a massive fight, or your network is very unstable), increasing latency may be helpful to make the game smoother.",
         "b5":"你可以人為地把自己的「連線延遲」加長 2 幀.  但要留意, 這功能可能會不必要地把你的遊戲反應變慢, 一般不建議使用. " + "不過, 在以下情況, 這功能可能會對你有用:\n" + "1. 你想跟別人對戰, 但他的「連線延遲」比你長很多. 為了公平, 你可把你的「連線延遲」提高到跟對方一樣.\n" + "2. 如果你發覺連線遊戲很遲緩(可能是因為你的電腦不夠快, 或者你展開了超大型混戰, 又或者你的電腦在一個非常不穩定的網絡中), 提高「連線延遲」或能令遊戲較暢順."
      };
      langWords["increaseLatency_text"] = {
         "en":"Increase your latency by 2 frames",
         "b5":"把你的「連線延遲」增加 2 幀"
      };
      langWords["latencyBuffer_text"] = {
         "en":"Use latency buffer",
         "b5":"使用延遲緩衝"
      };
      langWords["latencyHelp3_text"] = {
         "en":"By checking \'Use latency buffer\', game program will added 3 frames extra latency for you. " + "This is to make the connection more stable and smooth.  You can uncheck this option if the all players and the room server are under the same intranet.",
         "b5":"使用延遲緩衝後, 遊戲會為你增加 3 個幀的連線延遲, 令連線更穩定暢順. 如果所有玩家跟房間都在同一內聯網中, 你大可關閉此選項."
      };
      langWords["latency_text"] = {
         "en":"Latency:",
         "b5":"連線延遲:"
      };
      langWords["roommate_name"] = {
         "en":"Name",
         "b5":"連線者"
      };
      langWords["roommate_latency"] = {
         "en":"Latency",
         "b5":"連線延遲"
      };
      langWords["roommate_p1"] = {
         "en":"Player 1\'s name",
         "b5":"玩家 1 名稱"
      };
      langWords["roommate_p2"] = {
         "en":"Player 2\'s name",
         "b5":"玩家 2 名稱"
      };
      langWords["roommate_p3"] = {
         "en":"Player 3\'s name",
         "b5":"玩家 3 名稱"
      };
      langWords["remeasure_text"] = {
         "en":"Reset your latency",
         "b5":"重設你的「連線延遲」"
      };
      langWords["yourlatencyis_text"] = {
         "en":"Your latency is ",
         "b5":"你的「連線延遲」是 "
      };
      langWords["yourlatencyIncreaseTo_text"] = {
         "en":"Your latency increased to ",
         "b5":"你的「連線延遲」被提升到 "
      };
      langWords["slatencyIncreaseTo_text"] = {
         "en":"\'s latency increased to ",
         "b5":" 的「連線延遲」被提升到 "
      };
      langWords["slatencyis_text"] = {
         "en":"\'s latency is ",
         "b5":" 的「連線延遲」是 "
      };
      langWords["networkSetting_text"] = {
         "en":"Network Setting:",
         "b5":"連線設定:"
      };
      langWords["allowJoinWhenPlaying_text"] = {
         "en":"Allow joining when fighting:",
         "b5":"對戰進行時容許加入:"
      };
      langWords["allowJoinHelp_text"] = {
         "en":"When game is started, room server still allows other player(s) to join.  If there is only 1 computer connecting, current fight will be interrupted when someone joins. " + "However, if there are 2 or more computers connecting, newly joined player(s) has to wait for the finish of the current fight before he/she can join the next fight.",
         "b5":"遊戲開始後, 房間仍然容許其他玩家加入. 在新玩家加入時, 如果本來只有一台電腦連線中, 當前對戰便會被終止. 不過, 如果有兩台或以上電腦連線中, 新玩家要等待當前的對戰完成, 才能加入下一局的對戰."
      };
      langWords["privacyRemind_text"] = {
         "en":"DON\'T give out your own personal information such as social security number, credit card number, date of birth and residential address.",
         "b5":"切勿向他人提供你的私人資料! (例如你的身分証號碼, 信用咭號碼, 出生日期, 居住地址等等)"
      };
      langWords["roomListRefresh_text"] = {
         "en":"Refresh Room List",
         "b5":"重新載入列表"
      };
      langWords["chatArea_text"] = {
         "en":"Chat Area:",
         "b5":"聊天區:"
      };
      langWords["joinedComs_text"] = {
         "en":"Joined Players:",
         "b5":"已加入的玩家:"
      };
      langWords["openForJoining_text"] = {
         "en":"Open for joining...",
         "b5":"等待玩家加入..."
      };
      langWords["joinRoom_text"] = {
         "en":"Join the room!",
         "b5":"加入房間!"
      };
      langWords["leaveRoom_text"] = {
         "en":"Leave the room.",
         "b5":"離開了房間."
      };
      langWords["SettheNetworkSetting_text"] = {
         "en":"Modify the Network Setting.",
         "b5":"調整了連線設定."
      };
      langWords["SettheGameSetting_text"] = {
         "en":"Modify the Game Setting.",
         "b5":"調整了遊戲設定."
      };
      langWords["moveList_text"] = {
         "en":"Control Guide",
         "b5":"控制教學"
      };
      langWords["moreGames_text"] = {
         "en":"more games...",
         "b5":"更多遊戲..."
      };
      langWords["fewWords_text"] = {
         "en":"Few words from author",
         "b5":"作者的話"
      };
      langWords["musicToolTip"] = {
         "en":"Music Volume",
         "b5":"音樂音量"
      };
      langWords["soundToolTip"] = {
         "en":"Sound effect volume",
         "b5":"聲效音量"
      };
      langWords["quitToolTip"] = {
         "en":"(Shift+Q) Quit to Game Menu",
         "b5":"(Shift+Q) 終止遊戲, 回到遊戲選單"
      };
      langWords["SureToQuit"] = {
         "en":"Are you sure to quit to game menu?",
         "b5":"確定要終止遊戲, 並回到遊戲選單?"
      };
      langWords["roommateToolTip"] = {
         "en":"Roommate(s) Info",
         "b5":"連線者資料一覽"
      };
      langWords["zoomToolTip"] = {
         "en":"(Shift+Z) Auto Zoom on/off",
         "b5":"(Shift+Z) 開/關 自動縮放"
      };
      langWords["forumToolTip"] = {
         "en":"Game Forum",
         "b5":"遊戲論壇"
      };
      langWords["pressAttackToJoin_text"] = {
         "en":"Click here\nor\nPress \'Attack\' button to join!",
         "b5":"點擊這兒\n或\n按「攻擊鍵」\n加入!"
      };
      langWords["findAttackButton_text"] = {
         "en":"finding the\nAttack button?",
         "b5":"找不到「攻擊鍵」?"
      };
      langWords["addCom_text"] = {
         "en":"Add Com player",
         "b5":"加入電腦"
      };
      langWords["addP1_text"] = {
         "en":"Add Player 1",
         "b5":"加入玩家 1"
      };
      langWords["addP2_text"] = {
         "en":"Add Player 2",
         "b5":"加入玩家 2"
      };
      langWords["addP3_text"] = {
         "en":"Add Player 3",
         "b5":"加入玩家 3"
      };
      langWords["click_join1_text"] = {
         "en":"Click here or Press Attack to Join",
         "b5":"點擊這兒 或 按「攻擊鍵」加入"
      };
      langWords["click_join2_text"] = {
         "en":"Click here or Press Attack to Join",
         "b5":"點擊這兒 或 按「攻擊鍵」加入"
      };
      langWords["click_join3_text"] = {
         "en":"Click here or Press Attack to Join",
         "b5":"點擊這兒 或 按「攻擊鍵」加入"
      };
      langWords["click_com_text"] = {
         "en":"Add Computer Player",
         "b5":"點擊這兒加入電腦玩家"
      };
      langWords["com_join_text"] = {
         "en":"+ Com Player",
         "b5":"+ Com 玩家"
      };
      langWords["NoHumanPlayer"] = {
         "en":"There is no human player.",
         "b5":"沒有人類玩家."
      };
      langWords["NoPlayer"] = {
         "en":"There is no player.",
         "b5":"沒人參戰."
      };
      langWords["OnePlayerOnly"] = {
         "en":"There is 1 player only.",
         "b5":"只有一人參戰."
      };
      langWords["OneTeamOnly"] = {
         "en":"There is 1 team only.  Need at least 2 teams to start a game.",
         "b5":"只有一隊.  起碼有 2 隊才能開始遊戲."
      };
      langWords["random_text"] = {
         "en":"Random",
         "b5":"隨機選角"
      };
      langWords["random"] = {
         "en":"(Random)",
         "b5":"(隨機)"
      };
      langWords["reserved_text"] = {
         "en":"Reserved",
         "b5":"後備"
      };
      langWords["number_text"] = {
         "en":"Number",
         "b5":"出場"
      };
      langWords["soldierReservedLabel_text"] = {
         "en":"Soldier reserved x",
         "b5":"士兵後備數目 x"
      };
      langWords["soldierNumberLabel_text"] = {
         "en":"Soldier number x",
         "b5":"士兵出場數目 x"
      };
      langWords["\'s soldier"] = {
         "en":"\'s",
         "b5":" 部隊"
      };
      langWords["computer"] = {
         "en":"Com",
         "b5":"電腦"
      };
      langWords["lucas"] = {
         "en":"Lucas",
         "b5":"Lucas 龍介"
      };
      langWords["drew"] = {
         "en":"Drew",
         "b5":"Drew 褚英"
      };
      langWords["shawn"] = {
         "en":"Shawn",
         "b5":"Shawn 承影"
      };
      langWords["jenny"] = {
         "en":"Jenny",
         "b5":"Jenny 解玲"
      };
      langWords["gordon"] = {
         "en":"Gordon",
         "b5":"Gordon 戈登"
      };
      langWords["giggs"] = {
         "en":"Giggs",
         "b5":"Giggs 杰斯"
      };
      langWords["titto"] = {
         "en":"Titto",
         "b5":"Titto 滔滔"
      };
      langWords["leo"] = {
         "en":"Leo",
         "b5":"Leo 龍奧"
      };
      langWords["iczzy"] = {
         "en":"Iczzy",
         "b5":"Iczzy 冰森"
      };
      langWords["yaga"] = {
         "en":"Yaga",
         "b5":"Yaga 八神"
      };
      langWords["taylor"] = {
         "en":"Taylor",
         "b5":"Taylor 泰來"
      };
      langWords["legge"] = {
         "en":"Legge",
         "b5":"Legge 萊格"
      };
      langWords["eason"] = {
         "en":"Eason",
         "b5":"Eason 刃遜"
      };
      langWords["eason0"] = {
         "en":"Swordsman Eason",
         "b5":"Eason 劍客刃遜"
      };
      langWords["eason0_s"] = {
         "en":"Eason",
         "b5":"Eason 劍客刃遜"
      };
      langWords["sinan"] = {
         "en":"Sinan",
         "b5":"Sinan 善男"
      };
      langWords["heater"] = {
         "en":"Heater",
         "b5":"Heater 赤木"
      };
      langWords["raye"] = {
         "en":"Raye",
         "b5":"Raye 雷殷"
      };
      langWords["jason"] = {
         "en":"Jason",
         "b5":"Jason 結成"
      };
      langWords["livermore"] = {
         "en":"Livermore",
         "b5":"Livermore 利佛魔"
      };
      langWords["saws"] = {
         "en":"Saws",
         "b5":"Saws 索思"
      };
      langWords["azrael"] = {
         "en":"Azrael",
         "b5":"Azrael 亞薩雷爾"
      };
      langWords["azrael_d"] = {
         "en":"Azrael",
         "b5":"Azrael\n亞薩雷爾"
      };
      langWords["livermore_d"] = {
         "en":"Livermore",
         "b5":"Livermore\n利佛魔"
      };
      langWords["kids"] = {
         "en":"Kid",
         "b5":"小孩"
      };
      langWords["sherwood"] = {
         "en":"Sherwood",
         "b5":"Sherwood 細榮"
      };
      langWords["chris"] = {
         "en":"Chris",
         "b5":"Chris 小春"
      };
      langWords["vivian"] = {
         "en":"Vivian",
         "b5":"Vivian 小櫻"
      };
      langWords["Soldier: "] = {
         "en":"Follower(s): ",
         "b5":"電腦戰友: "
      };
      langWords["z_infantry01"] = {
         "en":"Infantry",
         "b5":"步兵"
      };
      langWords["z_archer01"] = {
         "en":"Archer",
         "b5":"弓兵"
      };
      langWords["z_cavalry01"] = {
         "en":"Cavalry",
         "b5":"騎兵"
      };
      langWords["z_villager01"] = {
         "en":"Villager",
         "b5":"村民"
      };
      langWords["z_bandit01"] = {
         "en":"Bandit",
         "b5":"盜賊"
      };
      langWords["z_dagger01"] = {
         "en":"Daggerman",
         "b5":"飛刀手"
      };
      langWords["z_sickle01"] = {
         "en":"Sickleman",
         "b5":"鐮刀手"
      };
      langWords["z_woman01"] = {
         "en":"Woman",
         "b5":"婦人"
      };
      langWords["z_wrestler"] = {
         "en":"Wrestler",
         "b5":"力士"
      };
      langWords["z_sorcerer01"] = {
         "en":"Sorcerer",
         "b5":"術士"
      };
      langWords["z_swordsman01"] = {
         "en":"Swordsman",
         "b5":"劍士"
      };
      langWords["z_axeman"] = {
         "en":"Axeman",
         "b5":"斧頭兵"
      };
      langWords["horse_monster"] = {
         "en":"Monster",
         "b5":"魔獸"
      };
      langWords["horse_triceratops"] = {
         "en":"Triceratops",
         "b5":"三角魔獸"
      };
      langWords["prison_guard"] = {
         "en":"Guardian",
         "b5":"監獄守衞"
      };
      langWords["moore_general"] = {
         "en":"Moore General",
         "b5":"摩爾族將令"
      };
      langWords["z_iceman"] = {
         "en":"Ice Guard",
         "b5":"冰之傀儡"
      };
      langWords["z_skull"] = {
         "en":"Ghost",
         "b5":"地獄亡靈"
      };
      langWords["lucas2"] = {
         "en":"Super Lucas",
         "b5":"超級龍介"
      };
      langWords["dg_summary_hpattack"] = {
         "en":"Attack",
         "b5":"攻擊"
      };
      langWords["dg_summary_herokill"] = {
         "en":"Hero Kill",
         "b5":"擊敗英雄"
      };
      langWords["dg_summary_soldierkill"] = {
         "en":"Soldier Kill",
         "b5":"擊敗士兵"
      };
      langWords["dg_summary_lost"] = {
         "en":"Lost",
         "b5":"死亡"
      };
      langWords["dg_summary_die"] = {
         "en":"Down",
         "b5":"倒下"
      };
      langWords["reset_random_text"] = {
         "en":"Redo random",
         "b5":"再次隨機選角"
      };
      langWords["reset_random_bg_text"] = {
         "en":"Random bg and music",
         "b5":"隨機背景及音樂"
      };
      langWords["NoRandomPlayer"] = {
         "en":"There is no [Random] player.",
         "b5":"沒有選擇[隨機]角色."
      };
      langWords["gameSetting_text"] = {
         "en":"Game Setting",
         "b5":"遊戲設定"
      };
      langWords["BattleSetting_text"] = {
         "en":"Battle Setting",
         "b5":"戰爭設定"
      };
      langWords["startFight_text"] = {
         "en":"Start Fight!",
         "b5":"開始作戰!"
      };
      langWords["clickfight"] = {
         "en":"Click on \'Start Fight\'",
         "b5":"按下「開始作戰」"
      };
      langWords["clickfight_count"] = {
         "en":"Ready to Fight...",
         "b5":"作戰即將開始..."
      };
      langWords["backgroundTitle_text"] = {
         "en":"Background:",
         "b5":"背景:"
      };
      langWords["difficultyTitle_text"] = {
         "en":"Difficulty:",
         "b5":"難度:"
      };
      langWords["bgmTitle_text"] = {
         "en":"Music:",
         "b5":"背景音樂:"
      };
      langWords["easy_text"] = {
         "en":"Easy",
         "b5":"容易"
      };
      langWords["normal_text"] = {
         "en":"Normal",
         "b5":"普通"
      };
      langWords["hard_text"] = {
         "en":"Hard",
         "b5":"困難"
      };
      langWords["crazy_text"] = {
         "en":"Crazy",
         "b5":"究極"
      };
      langWords["avg_level"] = {
         "en":"Enemies average Lv: ",
         "b5":"敵人平均等級: "
      };
      langWords["giantObj_text"] = {
         "en":"Giant Object(s):",
         "b5":"巨型物件:"
      };
      langWords["horse_text"] = {
         "en":"Ridee(s):",
         "b5":"騎乘:"
      };
      langWords["test_text"] = {
         "en":"Troops test:",
         "b5":"大型混戰測試:"
      };
      langWords["screen_text"] = {
         "en":"Screen setting:",
         "b5":"螢幕設定:"
      };
      langWords["smoothing_text"] = {
         "en":"Pixel Smoothing",
         "b5":"圖像去鋸齒化"
      };
      langWords["resHelp_text"] = {
         "en":"Screen Resolution\n" + "By default, resolution is \'HIGH\', showing the game graphics in full details.\n" + "In slow PC, it is recommended to set resolution to \'LOW\' to make the game run smoother.  " + "Also, \'LOW\' resolution can reduce the usage of memory and the chance of \'Runtime error\' due to lack of memory.\n" + "You can change the resolution anytime during the game by pressing Shift+H or clicking on the corresponding icon on top right corner.",
         "b5":"螢幕像素\n" + "它的預設值為「高」, 遊戲圖像會以最佳狀態顯示出來. " + "不過, 如果你使用的電腦較慢, 建議將螢幕像素設為「低」.  這樣, 可減輕 CPU 負荷, 令遊戲更暢順, 亦可減少內存記憶體的使用量.  " + "減低因記憶體不足而引致「Runtime error」的機會.\n" + "你亦可以在遊戲進行時, 按 Shift+H 或點擊螢幕右上方的有關圖示, 隨時更改螢幕像素設定."
      };
      langWords["smoothingHelp_text"] = {
         "en":"Pixel smoothing\n" + "It makes the picture look softer when being enlarged (reduces the pixelated and zig-zag problem) " + "However, in slow PC, it is recommended to turn \'Pixel Smoothing\' OFF to make the game run smoother.",
         "b5":"圖像去鋸齒化\n" + "這功能令圖畫放大時顯得較為順滑(減少邊緣鋸齒的問題). 不過, 如果你使用的電腦較慢, 建議關閉「圖像去鋸齒化」."
      };
      langWords["zoom_text"] = {
         "en":"Auto Zoom",
         "b5":"自動縮放"
      };
      langWords["res_text"] = {
         "en":"Resolution:",
         "b5":"螢幕像素:"
      };
      langWords["high_text"] = {
         "en":"High",
         "b5":"高"
      };
      langWords["low_text"] = {
         "en":"Low",
         "b5":"低"
      };
      langWords["zoomHelp_text"] = {
         "en":"This option allows the screen to zoom to the characters automatically when enemies are getting close.  However, \'Auto Zoom\' may make the game slower in older computer or in a massive fight.",
         "b5":"「自動縮放」會自動放大集中顯式螢幕中的角色, 令打鬥變得更具動感. 不過, 在大型對戰或在較舊的電腦中, 「自動縮放」或會令遊戲變慢."
      };
      langWords["norlev_text"] = {
         "en":"Normalize Level",
         "b5":"無等級化"
      };
      langWords["norlevHelp_text"] = {
         "en":"\'Normalize Level\' allows players to have a fair VS game by removing the effect of Level on HP/MP/attack/defend.  However, you should turn this option off when you want to earn more experience by fighting opponents with higher levels.",
         "b5":"「無等級化」會除去級數對角色HP/MP/攻/防的影響, 使玩家有機會絕對公平地 VS 對戰.  不過, 如果你想透過 VS 高級數的對手賺取較多經驗, 建議關閉「無等級化」."
      };
      langWords["dino_text"] = {
         "en":"Dinosaurs",
         "b5":"魔獸出場"
      };
      langWords["pos_text"] = {
         "en":"Player Indicator",
         "b5":"玩家位置指標"
      };
      langWords["multiplane_text"] = {
         "en":"multi-plane",
         "b5":"多重捲軸"
      };
      langWords["multiplaneHelp_text"] = {
         "en":"Multi-plane is a background drawing technique. In which the background is drawn in multiple layers creating an illusion of 3d. " + "However, in a slow PC, it is recommended to turn \'multi-plane\' OFF to make the game run smoother.",
         "b5":"背景多重捲軸是一種背景繪畫的技巧. 它透過繪畫多重圖層, 表現出背景境深的立體感.\n" + "不過, 如果你使用的電腦較慢, 建議關閉「多重捲軸」, 令遊戲跑得更暢順."
      };
      langWords["autoPartialSkipFrame_text"] = {
         "en":"Partial Skip frame",
         "b5":"自動局部跳幀"
      };
      langWords["autoPartialSkipFrameHelp_text"] = {
         "en":"Partial Skip frame:\n" + "With this option ON, the effects, shadows and some other non-interactive objects will be drawn in alternate-frame basis when the game runs slowly. " + "This can lower the burden of CPU and make the game run smoother. (recommended for slow PC)",
         "b5":"自動局部跳幀:\n" + "啓用「自動局部跳幀」時, 效果圖、影子和一些沒有互動性的物件會在遊戲跑得遲緩時以跳幀閃爍的方式繪畫, 以減輕 CPU 的負擔, 改善遲緩問題. " + "(如你的電腦較慢, 建議開啓它)"
      };
      langWords["StageClear"] = {
         "en":"Stage ",
         "b5":"成功通過第 "
      };
      langWords["StageClear2"] = {
         "en":" Clear! ",
         "b5":" 話! "
      };
      langWords["GameOver"] = {
         "en":"Game Over",
         "b5":"Game Over"
      };
      langWords["GameOverStage"] = {
         "en":"Stage ",
         "b5":"第 "
      };
      langWords["GameOverStage2"] = {
         "en":" ",
         "b5":" 話 "
      };
      langWords["WinStage"] = {
         "en":"Stage Clear!",
         "b5":"破關成功!"
      };
      langWords["NoWinner"] = {
         "en":"No Winner!",
         "b5":"平手!"
      };
      langWords["win"] = {
         "en":" win!",
         "b5":" 勝出!"
      };
      langWords["playAgain"] = {
         "en":"Play again",
         "b5":"遊戲再開"
      };
      langWords["NextStage"] = {
         "en":"Go to Next Stage",
         "b5":"進入下一關"
      };
      langWords["quitToGameMenu"] = {
         "en":"Quit to Game Menu",
         "b5":"返回遊戲選單"
      };
      langWords["martiLetter"] = {
         "en":"To players,\n" + "\n" + "After 1 year development, HeroFighter\'s test version is released.  31 July becomes a memorable date for me.  It is an incredible experience to work on what I love most! " + "I would like to thank my family who give me so much support.\n" + "\n" + "HeroFighter is 100% free.  Its development relies on your support.  Please introduce this game to your classmates, friends, cousins...  The game can survive only if it has enough player population. " + "If you want to give comments, or communicate with other players worldwide, you can check out the following links:",
         "b5":"To 各位親愛的玩家,\n" + "\n" + "開發了接近一年後, 英雄大作戰 HeroFighter 測試版終於面世. 7 月 31 日對我來說是個十分值得記念的日子. 回想過去一年, 每天都工作十幾個小時, 實在有點累, " + "但能夠完全按自己的想法, 製作一個自己喜歡的遊戲, 令我感到無比的興奮.  在此感激家人對我的支持和諒解!\n" + "\n" + "HeroFighter 是完全免費的, 遊戲要持續發展, 必須要得到大家的支持.  希望你們能把這遊戲介紹給同學、朋友、親戚們. 只要有足夠數量的玩家, 遊戲才有機會生存, 我的夢想才有機會繼續下去. " + "另外, 如果你們想對遊戲發表意見, 或跟世界各地的玩家交流, 可到以下的網站."
      };
      langWords["martiLetter2"] = {
         "en":"\nBecause the time is tight, computer AI is not finished - computer players still don\'t know how to use giant weapons and riding... Don\'t worry, I will finish them in a week. " + "In the coming 2 months, I hope to make the \'network game\', \'survival mode\' and new character(s).  Wish you love it.\n" + "\n" + "Thanks,\n" + "Marti Wong\n" + "31 July 2009",
         "b5":"\n由於時間緊迫, 電腦的 AI 還未能及時完成, 望大家見諒. 現時電腦玩家不懂使用物件及馬匹, 預計在一星期內會作出另一個更新, 把它完成. " + "在八月及九月, 我希望能完成連線功能, 生存模式及加入新角色. 希望能令你們喜歡.\n" + "\n" + "謝謝!\n" + "\n" + "Marti Wong\n" + "2009年07月31日\n"
      };
      langWords["facebookGroup_text"] = {
         "en":"HF facebook group (please join and spread)",
         "b5":"HF facebook 群組 (請加入及傳掦開去)"
      };
      langWords["yahooGroup_text"] = {
         "en":"HF Yahoo group (English only)",
         "b5":"HF Yahoo 國際討論區 (請用英文發言)"
      };
      langWords["baiduBar_text"] = {
         "en":"HF Baidu bar (Chinese only)",
         "b5":"HF 百度貼吧 (中文)"
      };
      langWords["gameBlog_text"] = {
         "en":"Hero Fighter Blog",
         "b5":"Hero Fighter 博客"
      };
      langWords["hackdetected_text1"] = {
         "en":"A malicious hacking to our system from your account has been detected.\n" + "Your account is now suspended for at least ",
         "b5":"系統偵察到你惡意地竄改遊戲/伺服器的資料.\n" + "你的戶口會被列入黑名單, 並且被凍結最少 "
      };
      langWords["hackdetected_text2"] = {
         "en":" hours.\n" + "Your account is blacklisted and is subject to termination at anytime if the hacking problem is serious or we detect hacking from your account again.",
         "b5":" 小時. 如竄改問題嚴重, 或再次偵察到你的戶口竄改遊戲資料, 你的遊戲戶口可隨時被永久終止."
      };
      langWords["suspended_text1"] = {
         "en":"Unable to login.  Your account is being suspended ( at least ",
         "b5":"未能登入. 你的戶口正被凍結 (最少還有 "
      };
      langWords["suspended_text2"] = {
         "en":" hours to go.)",
         "b5":" 小時才回復正常)."
      };
      langWords["update_text"] = {
         "en":"Last Update 2012.11.17",
         "b5":"最後更新 2012.11.17"
      };
      langWords["nextNews_text"] = {
         "en":"More stages are coming!",
         "b5":"故事模式將不斷更新!"
      };
      langWords["you"] = {
         "en":"You",
         "b5":"你"
      };
      langWords["Yes"] = {
         "en":"Yes",
         "b5":"是"
      };
      langWords["No"] = {
         "en":"No",
         "b5":"否"
      };
      langWords["SureToDisconnect_text"] = {
         "en":"Are you sure to disconnect and leave the room?",
         "b5":"你確定要中斷連線並且離開房間嗎?"
      };
      langWords["clickvs"] = {
         "en":"Click on \'VS Game\'",
         "b5":"按下 VS 遊戲"
      };
      langWords["clickvs_count"] = {
         "en":"VS Game is about to start...",
         "b5":"VS 遊戲即將開始..."
      };
      langWords["clickstory"] = {
         "en":"Click on \'Story Game\'",
         "b5":"按下\'故事\'遊戲"
      };
      langWords["clickstory_count"] = {
         "en":"Story Game is about to start...",
         "b5":"\'故事\'遊戲即將開始..."
      };
      langWords["clickbattle"] = {
         "en":"Click on \'Battle Game\'",
         "b5":"按下\'戰爭\'遊戲"
      };
      langWords["clickbattle_count"] = {
         "en":"Battle Game is about to start...",
         "b5":"\'戰爭\'遊戲即將開始..."
      };
      langWords["clickcancel"] = {
         "en":"Click on \'Cancel\'",
         "b5":"按下「取消」"
      };
      langWords["pausesthegame"] = {
         "en":" pauses the game.",
         "b5":" 暫停了遊戲."
      };
      langWords["quitgame"] = {
         "en":" Click on \'Quit Game\'",
         "b5":" 按下「終止遊戲」"
      };
      langWords["quitgame_count"] = {
         "en":" Someone wants to \'Quit Game\', click \'Cancel\' if you disagree...",
         "b5":"有玩家想「終止遊戲」, 如果反對的話請按「取消」..."
      };
      langWords["restartgame"] = {
         "en":" Click on \'Restart Game\'",
         "b5":" 按下「重新開始遊戲」"
      };
      langWords["restartgame_count"] = {
         "en":" Someone wants to \'Restart Game\', click \'Cancel\' if you disagree...",
         "b5":"有玩家想「重新開始遊戲」, 如果反對的話請按「取消」..."
      };
      langWords["nextstage"] = {
         "en":" Click on \'Go to Next Stage\'",
         "b5":" 按下「進入下一關」"
      };
      langWords["nextstage_count"] = {
         "en":" Someone wants to \'Go to Next Stage\', click \'Cancel\' if you disagree...",
         "b5":"有玩家想「進入下一關」, 如果反對的話請按「取消」..."
      };
      langWords["waitotherfight_text"] = {
         "en":"Please wait.  You can join other players when they have done the current fighting.",
         "b5":"請稍候. 等其他玩家完結戰鬥後就能加入遊戲."
      };
      langWords["fighting_text"] = {
         "en":" (Fighting)",
         "b5":" (戰鬥中)"
      };
      langWords["HasNotYetEnter_text"] = {
         "en":" has not yet entered this page.",
         "b5":" 還未進入本頁."
      };
      langWords["isTakenOver_text"] = {
         "en":" is taken over by computer AI.",
         "b5":" 由電腦接管控制."
      };
      langWords["isDefeated_text"] = {
         "en":" is defeated.",
         "b5":" 被擊倒."
      };
      langWords["boss"] = {
         "en":"Boss ",
         "b5":"頭目"
      };
      langWords["defeatboss"] = {
         "en":"Defeated Boss ",
         "b5":"擊敗頭目 "
      };
      langWords["defeatboss2"] = {
         "en":"",
         "b5":""
      };
      langWords["neardie"] = {
         "en":" has 0 HP. You need to give the last hit.",
         "b5":"已耗盡 HP. 請給予最後一擊"
      };
      langWords["select_episode_text"] = {
         "en":"Select a Stage:",
         "b5":"請選擇故事:"
      };
      langWords["new_episode_coming_text"] = {
         "en":"New stage coming soon...",
         "b5":"新故事快將推出..."
      };
      langWords["choose_soldier_type_text"] = {
         "en":"Choose soldier type",
         "b5":"請選擇\n兵種"
      };
      langWords["choose_soldier_type_text2"] = {
         "en":"Choose soldier type",
         "b5":"請選擇兵種"
      };
      langWords["soldier_price_text1"] = {
         "en":" ($",
         "b5":" ($"
      };
      langWords["soldier_price_text2"] = {
         "en":"@",
         "b5":"@"
      };
      langWords["soldier_price_text3"] = {
         "en":")",
         "b5":"人)"
      };
      langWords["hero_price_text1"] = {
         "en":" ($",
         "b5":" ($"
      };
      langWords["hero_price_text2"] = {
         "en":"@)",
         "b5":"@)"
      };
      langWords["troop_remain_text"] = {
         "en":" remain:",
         "b5":" 剩:"
      };
      langWords["turn_off_auto_refill_text"] = {
         "en":"Turn OFF auto-refill",
         "b5":"關閉自動補充"
      };
      langWords["turn_on_auto_refill_text"] = {
         "en":"Turn ON auto-refill",
         "b5":"開啟自動補充"
      };
      langWords["select_this_troop_text"] = {
         "en":"Select this troop",
         "b5":"選擇這兵隊"
      };
      langWords["unselect_this_troop_text"] = {
         "en":"Unselect this troop",
         "b5":"取消選擇兵隊"
      };
      langWords["select_this_hero_text"] = {
         "en":"Select this hero",
         "b5":"選擇這英雄"
      };
      langWords["unselect_this_hero_text"] = {
         "en":"Unselect this hero",
         "b5":"取消選擇英雄"
      };
      langWords["remove_troop_text"] = {
         "en":"Remove",
         "b5":"撤去兵隊"
      };
      langWords["remove_troop_sure_text"] = {
         "en":"Sure to remove?",
         "b5":"要撤去這兵隊嗎?"
      };
      langWords["chief"] = {
         "en":"Chief",
         "b5":"主帥"
      };
      langWords["_horse"] = {
         "en":"(Horse)",
         "b5":"(馬)"
      };
      langWords["font0"] = {
         "en":"<font color=\'#4f9bff\'>",
         "b5":"<font color=\'#4f9bff\'>"
      };
      langWords["font1"] = {
         "en":"<font color=\'#FF7777\'>",
         "b5":"<font color=\'#FF7777\'>"
      };
      langWords["font2"] = {
         "en":"<font color=\'#99FF99\'>",
         "b5":"<font color=\'#99FF99\'>"
      };
      langWords["font3"] = {
         "en":"<font color=\'#FFDD99\'>",
         "b5":"<font color=\'#FFDD99\'>"
      };
      langWords["fontcard"] = {
         "en":"<font color=\'#ff77ff\'>[",
         "b5":"<font color=\'#ff77ff\'>["
      };
      langWords["fontc"] = {
         "en":"</font>",
         "b5":"</font>"
      };
      langWords["(enemy)"] = {
         "en":"(enemy)",
         "b5":"(敵人)"
      };
      langWords["(teammate)"] = {
         "en":"(teammate)",
         "b5":"(隊友)"
      };
      langWords["(player)"] = {
         "en":"(you)",
         "b5":"(玩家)"
      };
      langWords["isbeaten"] = {
         "en":" is beaten. ",
         "b5":" 被擊敗. "
      };
      langWords["comesin"] = {
         "en":" comes in. ",
         "b5":" 出場. "
      };
      langWords["playernowtakeover0"] = {
         "en":"You",
         "b5":"玩家"
      };
      langWords["playernowtakeover1"] = {
         "en":" took over ",
         "b5":"接管了 "
      };
      langWords["playernowtakeover2"] = {
         "en":".",
         "b5":"."
      };
      langWords["enemybackupnumber"] = {
         "en":"Enemy has ",
         "b5":"敵方還有 "
      };
      langWords["webackupnumber"] = {
         "en":"You have ",
         "b5":"玩家還有 "
      };
      langWords["backupnumber2"] = {
         "en":" backups",
         "b5":"人"
      };
      langWords["backupnumber3"] = {
         "en":" backup",
         "b5":"人"
      };
      langWords["backupnumber4"] = {
         "en":" left. ",
         "b5":" 後備. "
      };
      langWords["enemybackup0"] = {
         "en":"This is their last backup",
         "b5":"敵方已沒有後備"
      };
      langWords["webackup0"] = {
         "en":"This is your last backup ",
         "b5":"玩家已沒有後備"
      };
      langWords["Thisislastwave"] = {
         "en":"This is the last wave of enemies",
         "b5":"這是最後一波敵人"
      };
      langWords["sorrow"] = {
         "en":"In sorrow, ",
         "b5":"悲憤的 "
      };
      langWords["sorrow2"] = {
         "en":" MP 100% for 20s",
         "b5":" MP全滿20秒"
      };
      langWords["card_12_shawn_sinan"] = {
         "en":"MP 100% for 120s",
         "b5":" MP全滿120秒"
      };
      langWords["card_desc_0_s"] = {
         "en":"Attack" + IAP.C_rise + "20%",
         "b5":"攻擊" + IAP.C_rise + "20%"
      };
      langWords["card_desc_1_s"] = {
         "en":"Attack" + IAP.C_rise + "40%",
         "b5":"攻擊" + IAP.C_rise + "40%"
      };
      langWords["card_desc_2_s"] = {
         "en":"Defense" + IAP.C_rise + "20%",
         "b5":"防禦" + IAP.C_rise + "20%"
      };
      langWords["card_desc_3_s"] = {
         "en":"Defense" + IAP.C_rise + "40%",
         "b5":"防禦" + IAP.C_rise + "40%"
      };
      langWords["card_desc_4_s"] = {
         "en":"Heroes\' HP" + IAP.C_rise + "25% / MP 100% for 20s",
         "b5":"我方全英雄 HP" + IAP.C_rise + "25% 及 MP全滿20秒"
      };
      langWords["card_desc_5_s"] = {
         "en":"Heroes\' Attack/Defense " + IAP.C_rise + "25%",
         "b5":"我方全英雄 攻擊及防禦" + IAP.C_rise + "25%"
      };
      langWords["card_desc_6_s"] = {
         "en":"Invincible for 30s",
         "b5":"無敵 30秒"
      };
      langWords["card_desc_7_s"] = {
         "en":"MP 100% for 40s",
         "b5":"MP全滿40秒"
      };
      langWords["card_desc_8_s"] = {
         "en":"Invincible for 30s",
         "b5":"無敵 30秒"
      };
      langWords["card_desc_9_s"] = {
         "en":"HP" + IAP.C_rise + "35%",
         "b5":"HP" + IAP.C_rise + "35%"
      };
      langWords["card_desc_10_s"] = {
         "en":"HP" + IAP.C_rise + "100%",
         "b5":"HP" + IAP.C_rise + "100%"
      };
      langWords["card_desc_11_s"] = {
         "en":"MP 2x recovery",
         "b5":"MP 回復速度 2x"
      };
      langWords["card_desc_12_s"] = {
         "en":"MP 10x recovery",
         "b5":"MP 回復速度 10x"
      };
      langWords["card_desc_13_s"] = {
         "en":"Your hero has 24 lives",
         "b5":"現家英雄擁有24次生命"
      };
      langWords["card_desc_14_s"] = {
         "en":"Army\'s Attack/Defense" + IAP.C_rise + "30%",
         "b5":"玩家軍隊攻擊/防禦" + IAP.C_rise + "30%"
      };
      langWords["card_desc_15_s"] = {
         "en":"Your castle has 3x HP",
         "b5":"玩家城堡 3x HP"
      };
      langWords["card_desc_16_s"] = {
         "en":"can gain HP by attack",
         "b5":"攻擊可獲 HP"
      };
      langWords["card_desc_17_s"] = {
         "en":"Enemy army gets dizzy",
         "b5":"敵軍陷入暈眩"
      };
      langWords["card_desc_18_s"] = {
         "en":"You get $120",
         "b5":"我軍獲得$120"
      };
      langWords["card_desc_19_s"] = {
         "en":"Steal $20 by killing hero when you have less $",
         "b5":"當金錢比敵方少，殺死敵方英雄可盗取$20"
      };
      langWords["stealing"] = {
         "en":" stole $20 from enemy",
         "b5":"盗取敵方$20"
      };
      langWords["card_0"] = {
         "en":"Anger",
         "b5":"強攻"
      };
      langWords["card_1"] = {
         "en":"Enrage",
         "b5":"怒擊"
      };
      langWords["card_2"] = {
         "en":"Endurance",
         "b5":"堅守"
      };
      langWords["card_3"] = {
         "en":"Iron Skin",
         "b5":"鐵壁"
      };
      langWords["card_4"] = {
         "en":"Revenge",
         "b5":"復仇"
      };
      langWords["card_5"] = {
         "en":"Brotherhood",
         "b5":"友情"
      };
      langWords["card_6"] = {
         "en":"Misdirection",
         "b5":"虛實"
      };
      langWords["card_7"] = {
         "en":"Will to survive",
         "b5":"求存"
      };
      langWords["card_8"] = {
         "en":"Evasion",
         "b5":"隱伏"
      };
      langWords["card_9"] = {
         "en":"Herb",
         "b5":"藥草"
      };
      langWords["card_10"] = {
         "en":"Milk",
         "b5":"牛奶"
      };
      langWords["card_11"] = {
         "en":"Charger",
         "b5":"充電"
      };
      langWords["card_12"] = {
         "en":"Energetic",
         "b5":"爆氣"
      };
      langWords["card_13"] = {
         "en":"Immortal",
         "b5":"神人"
      };
      langWords["card_14"] = {
         "en":"Well-trained",
         "b5":"精兵"
      };
      langWords["card_15"] = {
         "en":"Fortress",
         "b5":"堅城"
      };
      langWords["card_16"] = {
         "en":"Bloodthirsty",
         "b5":"噬血"
      };
      langWords["card_17"] = {
         "en":"Dizziness",
         "b5":"幻術"
      };
      langWords["card_18"] = {
         "en":"Wealthy",
         "b5":"富翁"
      };
      langWords["card_19"] = {
         "en":"Steal",
         "b5":"掠奪"
      };
      langWords["card_using1"] = langWords["fontcard"];
      langWords["card_using2"] = {
         "en":"]</font> is ready",
         "b5":"]</font> 就緒"
      };
      langWords["card_using3"] = {
         "en":"]</font> in use",
         "b5":"]</font> 使用中"
      };
      langWords["card_cooldown1"] = {
         "en":"]</font> cooldown ",
         "b5":"]</font> 待用 "
      };
      langWords["card_used0"] = {
         "en":"<font color=\'#FFFFFF\'>",
         "b5":"<font color=\'#FFFFFF\'>使用了"
      };
      langWords["card_used1"] = langWords["fontcard"];
      langWords["card_used2"] = {
         "en":"]</font> used</font>",
         "b5":"]</font></font>"
      };
      langWords["_monster"] = {
         "en":"(Monster)",
         "b5":"(獸)"
      };
      langWords["_triceratops"] = {
         "en":"(Triceratops)",
         "b5":"(角)"
      };
      langWords["Team 1"] = {
         "en":"Team 1",
         "b5":"第 1 組"
      };
      langWords["Team 2"] = {
         "en":"Team 2",
         "b5":"第 2 組"
      };
      langWords["Team 3"] = {
         "en":"Team 3",
         "b5":"第 3 組"
      };
      langWords["Team 4"] = {
         "en":"Team 4",
         "b5":"第 4 組"
      };
      langWords["_enemy_"] = {
         "en":"Enemy",
         "b5":"敵軍"
      };
      langWords["_you_"] = {
         "en":"You",
         "b5":"我軍"
      };
      langWords["_ally_"] = {
         "en":"Ally",
         "b5":"友軍"
      };
      langWords["_captured_"] = {
         "en":" captured ",
         "b5":"佔領了"
      };
      langWords["_a_gold_mine_"] = {
         "en":"a <font color=\'#FFFF00\'>gold mine</font>",
         "b5":"<font color=\'#FFFF00\'>金鑛</font>"
      };
      langWords["_s_gold_mine_1"] = {
         "en":"the <font color=\'#FFFF00\'>gold mine</font> of ",
         "b5":""
      };
      langWords["_s_gold_mine_2"] = {
         "en":"",
         "b5":"的<font color=\'#FFFF00\'>金鑛</font>"
      };
      langWords["_a_camp_"] = {
         "en":"a <font color=\'#00FFFF\'>camp</font>",
         "b5":"<font color=\'#00FFFF\'>軍營</font>"
      };
      langWords["_s_camp_1"] = {
         "en":"the <font color=\'#00FFFF\'>camp</font> of ",
         "b5":""
      };
      langWords["_s_camp_2"] = {
         "en":"",
         "b5":"的<font color=\'#00FFFF\'>軍營</font>"
      };
      langWords["_destroyed_"] = {
         "en":" destroyed ",
         "b5":"攻陷"
      };
      langWords["_s_castle_1"] = {
         "en":"the <font color=\'#FF99FF\'>castle</font> of ",
         "b5":""
      };
      langWords["_s_castle_2"] = {
         "en":"",
         "b5":"的<font color=\'#FF99FF\'>城堡</font>"
      };
      langWords["_stole_"] = {
         "en":", took ",
         "b5":", 奪取 "
      };
      langWords["_earn_"] = {
         "en":", earned ",
         "b5":", 獲得 "
      };
      langWords["castleattacked"] = {
         "en":"<font color=\'#4f9bff\'>Your</font> <font color=\'#FF99FF\'>castle</font> is being attacked!",
         "b5":"<font color=\'#4f9bff\'>我軍</font><font color=\'#FF99FF\'>城堡</font>正受到攻擊!"
      };
      langWords["die_join_remain1"] = {
         "en":"Their force joined the <font color=\'#FF7777\'>Red</font>",
         "b5":"其下部屬加入<font color=\'#FF7777\'>紅軍</font>"
      };
      langWords["die_join_remain2"] = {
         "en":"Their force joined the <font color=\'#99FF99\'>Green</font>",
         "b5":"其下部屬加入<font color=\'#99FF99\'>綠軍</font>"
      };
      langWords["die_join_remain3"] = {
         "en":"Their force joined the <font color=\'#FFDD99\'>Orange</font>",
         "b5":"其下部屬加入<font color=\'#FFDD99\'>橙軍</font>"
      };
      langWords["_s_castle_3"] = {
         "en":"Facilities <font color=\'#FF99FF\'>HP " + IAP.C_rise + "100%</font>.",
         "b5":"其下所有設施 <font color=\'#FF99FF\'>HP " + IAP.C_rise + "100%</font>."
      };
      langWords["killbonus0"] = {
         "en":"",
         "b5":""
      };
      langWords["killbonus1"] = {
         "en":" <font color=\'#FF99FF\'>beaten ",
         "b5":" <font color=\'#FF99FF\'>擊破 "
      };
      langWords["killbonus2"] = {
         "en":" men!</font>  <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, Life +1, HP/MP 100%</font>",
         "b5":" 人!</font>  <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, 生命 +1, HP/MP 100%</font>"
      };
      langWords["teamkillbonus1"] = {
         "en":" beaten ",
         "b5":" 擊破 "
      };
      langWords["teamkillbonus2"] = {
         "en":" men!",
         "b5":" 人!"
      };
      langWords["teamkillbonus3"] = {
         "en":" <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, army Atk/Def" + IAP.C_rise + "20%(now ",
         "b5":" <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, 全隊 攻/防" + IAP.C_rise + "20%(現在 "
      };
      langWords["teamkillbonus3a"] = {
         "en":" <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, army & Ally Attack/Defend" + IAP.C_rise + "20%(now ",
         "b5":" <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, 全隊及盟軍 攻/防" + IAP.C_rise + "20%(現在 "
      };
      langWords["teamkillbonus4"] = {
         "en":"%)</font>",
         "b5":"%)</font>"
      };
      langWords["enemy_up_ad"] = {
         "en":"Enemies Attack/Defense " + IAP.C_rise + "10%",
         "b5":"敵軍 攻/防 " + IAP.C_rise + "10%"
      };
      langWords["enemy_up_money"] = {
         "en":"Enemies get $200",
         "b5":"敵軍獲得$200"
      };
      langWords["beaten_m_1_short"] = {
         "en":" all lives used up. Return in ",
         "b5":"生命次數用完. "
      };
      langWords["beaten_m_1_short2"] = {
         "en":"s.",
         "b5":"秒後出陣."
      };
      langWords["beaten_3s"] = {
         "en":" is beaten. Revive in 3s",
         "b5":"被擊倒. 3秒後復活"
      };
      langWords["beaten_3s_1"] = {
         "en":" is beaten. Revive in ",
         "b5":"被擊倒. "
      };
      langWords["beaten_3s_2"] = {
         "en":"s",
         "b5":"秒後復活"
      };
      langWords["beaten_m_1"] = {
         "en":" all lives used up. Return in 20s",
         "b5":"生命次數用完. 20秒後帶傷出陣"
      };
      langWords["revived"] = {
         "en":" is revived.",
         "b5":"復活!"
      };
      langWords["revived_nf"] = {
         "en":" returned without fully healed",
         "b5":"帶傷回到戰場!"
      };
      langWords["hired"] = {
         "en":" hired ",
         "b5":" 徵召 "
      };
      langWords["auto"] = {
         "en":"(auto)",
         "b5":"(自動)"
      };
      langWords["timesup"] = {
         "en":"Time\'s Up",
         "b5":"時限到了"
      };
      langWords["battlestart1"] = {
         "en":"Battle Start!",
         "b5":"戰爭開始!"
      };
      langWords["battlestart2"] = {
         "en":"Soldier\'s Lv is ",
         "b5":"士兵等級為 "
      };
      langWords["battlestart3"] = {
         "en":" (Average of Heroes\')",
         "b5":" (英雄等級的平均值)"
      };
      langWords["how_battle"] = {
         "en":"Battle mode instruction",
         "b5":"戰爭模式操作說明"
      };
      langWords["upgrade_t"] = {
         "en":"Unlock Now",
         "b5":"按此解封此角色"
      };
      langWords["loading..."] = {
         "en":"Loading...",
         "b5":"載入中..."
      };
      langWords["loading_data"] = {
         "en":"Loading Data.. Please Wait..",
         "b5":"資料載入中.. 請稍候.."
      };
      langWords["you_can_ally_green"] = {
         "en":"You can ally <font color=\'#99FF99\'>the Green</font> by giving $100",
         "b5":"給予<font color=\'#99FF99\'>綠軍</font>$100便能與之結盟"
      };
      langWords["ally_soon3_"] = {
         "en":"<font color=\'#FF7777\'>Red</font> and <font color=\'#99FF99\'>Green</font> allied in 8 min",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#99FF99\'>綠</font>二軍將在8分鐘後結盟"
      };
      langWords["ally_soon3"] = {
         "en":"<font color=\'#FF7777\'>Red</font> and <font color=\'#99FF99\'>Green</font> allied in 2 min",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#99FF99\'>綠</font>二軍將在2分鐘後結盟"
      };
      langWords["ally_now3"] = {
         "en":"<font color=\'#FF7777\'>Red</font> and <font color=\'#99FF99\'>Green</font> allied!",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#99FF99\'>綠</font>二軍結盟!"
      };
      langWords["ally_soon4_"] = {
         "en":"<font color=\'#FF7777\'>Red</font> and <font color=\'#FFDD99\'>Orange</font> allied in 8 min",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#FFDD99\'>橙</font>二軍將在8分鐘後結盟"
      };
      langWords["ally_soon4"] = {
         "en":"<font color=\'#FF7777\'>Red</font> and <font color=\'#FFDD99\'>Orange</font> allied in 2 min",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#FFDD99\'>橙</font>二軍將在2分鐘後結盟"
      };
      langWords["ally_now4"] = {
         "en":"<font color=\'#FF7777\'>Red</font> and <font color=\'#FFDD99\'>Orange</font> allied!",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#FFDD99\'>橙</font>二軍結盟!"
      };
      langWords["ally_now5"] = {
         "en":"<font color=\'#FF7777\'>Red</font>, <font color=\'#99FF99\'>Green</font> and <font color=\'#FFDD99\'>Orange</font> allied!",
         "b5":"<font color=\'#FF7777\'>紅</font><font color=\'#99FF99\'>綠</font><font color=\'#FFDD99\'>橙</font>三軍結盟!"
      };
      langWords["allygreen"] = {
         "en":"<font color=\'#4f9bff\'>You</font> and <font color=\'#99FF99\'>Green</font> allied!",
         "b5":"<font color=\'#4f9bff\'>我軍</font>與<font color=\'#99FF99\'>綠軍</font>結盟!"
      };
      langWords["teamkillbonus1"] = {
         "en":" beaten ",
         "b5":" 擊破 "
      };
      langWords["teamkillbonus2"] = {
         "en":" men!",
         "b5":" 人!"
      };
      langWords["teamkillbonus3"] = {
         "en":" <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, army Atk/Def" + IAP.C_rise + "20%(now ",
         "b5":" <font color=\'#FFFF00\'>" + IAP.C_rise + "$50, 軍隊 攻/防" + IAP.C_rise + "20%(現在 "
      };
      langWords["teamkillbonus4"] = {
         "en":"%)</font>",
         "b5":"%)</font>"
      };
      langWords["5minshurry"] = {
         "en":"5 mins left! Hurry!",
         "b5":"剩下 5 分鐘! 趕快!"
      };
      langWords["2minshurry"] = {
         "en":"2 mins left! Hurry!",
         "b5":"剩下 2 分鐘! 趕快!"
      };
      langWords["greenturn300"] = {
         "en":"<font color=\'#FF7777\'>Red</font> offered $300.  <font color=\'#99FF99\'>Green</font> turns to <font color=\'#FF7777\'>Red</font>",
         "b5":"<font color=\'#FF7777\'>紅軍</font>出價$300. <font color=\'#99FF99\'>綠軍</font>反與<font color=\'#FF7777\'>紅軍</font>結盟"
      };
      langWords["greenask900"] = {
         "en":"<font color=\'#99FF99\'>Green</font> ask you for <font color=\'#FFFF00\'>$900</font> to ally again.",
         "b5":"<font color=\'#99FF99\'>綠軍</font>索價<font color=\'#FFFF00\'>$900</font>邀請<font color=\'#4f9bff\'>我軍</font>再結盟"
      };
      langWords["greenafraid"] = {
         "en":"Fear of your dominance, <font color=\'#99FF99\'>Green</font> and <font color=\'#FF7777\'>Red</font> allied!",
         "b5":"害怕我軍獨大, <font color=\'#99FF99\'>綠軍</font>與<font color=\'#FF7777\'>紅軍</font>結盟!"
      };
      langWords["greenafraid3"] = {
         "en":"Fear of your dominance, <font color=\'#99FF99\'>Green</font> and <font color=\'#FFDD99\'>Orange</font> allied!",
         "b5":"害怕我軍獨大, <font color=\'#99FF99\'>綠軍</font>與<font color=\'#FFDD99\'>橙軍</font>結盟!"
      };
      langWords["greenrebel"] = {
         "en":"<font color=\'#99FF99\'>Green</font> rebelled. <font color=\'#99FF99\'>Green</font> and <font color=\'#FF7777\'>Red</font> allied!",
         "b5":"<font color=\'#99FF99\'>綠軍</font>背叛我軍. <font color=\'#99FF99\'>綠軍</font>與<font color=\'#FF7777\'>紅軍</font>結盟!"
      };
      langWords["greenrebel3"] = {
         "en":"<font color=\'#99FF99\'>Green</font> rebelled. <font color=\'#99FF99\'>Green</font> and <font color=\'#FFDD99\'>Orange</font> allied!",
         "b5":"<font color=\'#99FF99\'>綠軍</font>背叛我軍. <font color=\'#99FF99\'>綠軍</font>與<font color=\'#FFDD99\'>橙軍</font>結盟!"
      };
      
      public function Global()
      {
         // method body index: 345 method index: 345
         super();
      }
      
      public static function ClearRuleParameters() : void
      {
         // method body index: 179 method index: 179
         add_hero_when_clear = -1;
         hire_only = -1;
         bt_tl = bt_tl0;
         not_allow_choose_enemy = false;
         event_ambush = false;
         event_final_blow = false;
         enemy_up_ad = 0;
         enemy_up_money = 0;
         event_enemy_earn_when_someone_out = false;
         enemy_die_join_remain = false;
         enemy_castle_hp = 1;
         enemy_soldier_hp_x = 1;
         enemy_soldier_hp_500 = false;
         enemy_backup = -1;
         player_backup = -1;
         enemy_team_ally = -1;
         enemy_hp_x = 1;
         enemy_attack_x = 1;
         enemy_start_money = -1;
         enemy_drain_blood = false;
         has_drain_effect = false;
         enemy_unlimited_mp = false;
         you_can_ally_green = false;
         green_cheat = 0;
         have_2_troop_only = false;
         enemy_cavalry_only = false;
         enemy_regen_hp = false;
         time_limit = -1;
         time_count = -1;
         get_potion_every_defeat = -1;
         player_hp_lose_if_no_hit_for_7s = false;
         player_mp_stop = false;
         player_mp_stop_and_gain_by_attack = false;
         player_mp_stop_if_no_hit_for_7s = false;
         player_mp_lose_if_no_hit_for_7s = false;
         player_mp_lose_when_hit = false;
         player_no_jump = false;
         player_no_guard = false;
         enemy_will_ally_at_middle = false;
         player_fix_money = false;
         fix_money_amount = 0;
         player_soldier_hp_x = 1;
      }
      
      public static function SetRuleParameters(param1:int, param2:int, param3:int) : void
      {
         // method body index: 180 method index: 180
         var _loc4_:Object = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         Global.playing_hero_no = Global.stage_setting[param1][param2][param3][0];
         enemy_hero = [];
         i = 0;
         while(i < Global.stage_setting[param1][param2][param3][5].length)
         {
            enemy_hero[Global.stage_setting[param1][param2][param3][5][i]] = true;
            ++i;
         }
         i = 0;
         var _loc5_:int = 0;
         for(_loc6_ in pow)
         {
            _loc4_ = Global.pow[_loc6_];
            if(_loc4_.state == "a")
            {
               if(!enemy_hero[_loc6_])
               {
                  ++i;
               }
               else
               {
                  _loc5_++;
               }
            }
         }
         if(i < Global.playing_hero_no || param2 == C.mode_story || param2 == C.mode_tournament || _loc5_ == 0)
         {
            not_allow_choose_enemy = false;
            enemy_hero = [];
         }
         else
         {
            not_allow_choose_enemy = true;
         }
         if(param2 == C.mode_tournament && Global.stage_setting[param1][param2][param3][0] > 1)
         {
            player_backup = Global.stage_setting[param1][param2][param3][0] - 1;
         }
         if(Global.stage_setting[param1][param2][param3][4] is Array)
         {
            _loc5_ = int((Global.stage_setting[param1][param2][param3][4] as Array).length);
         }
         else
         {
            _loc5_ = 1;
         }
         i = 0;
         while(i < _loc5_)
         {
            if(Global.stage_setting[param1][param2][param3][4] is Array)
            {
               _loc7_ = int(Global.stage_setting[param1][param2][param3][4][i]);
            }
            else
            {
               _loc7_ = int(Global.stage_setting[param1][param2][param3][4]);
            }
            _loc9_ = _loc7_ % 100000 - _loc7_ % 10000;
            _loc10_ = _loc7_ % 1000000 - _loc7_ % 100000;
            _loc11_ = _loc7_ % 10000000 - _loc7_ % 1000000;
            _loc7_ %= 100000;
            if(_loc9_ == r_player_1_backup)
            {
               player_backup = 1;
            }
            if(_loc9_ == r_player_2_backup)
            {
               player_backup = 2;
            }
            if(_loc9_ == r_player_3_backup)
            {
               player_backup = 3;
            }
            if(_loc9_ == r_player_4_backup)
            {
               player_backup = 4;
            }
            if(_loc9_ == r_player_5_backup)
            {
               player_backup = 5;
            }
            if(Global.stages[Global.playing_act][Global.playing_mode] < Global.playing_round + 2)
            {
               if(_loc11_ == r_add_3star_hero_when_clear)
               {
                  add_hero_when_clear = 3;
               }
               if(_loc11_ == r_add_4star_hero_when_clear)
               {
                  add_hero_when_clear = 4;
               }
               if(_loc11_ == r_add_5star_hero_when_clear)
               {
                  add_hero_when_clear = 5;
               }
               if(_loc11_ == r_add_6star_hero_when_clear)
               {
                  add_hero_when_clear = 6;
               }
            }
            if(add_hero_when_clear > 0)
            {
               if(!CheckHeroLeft_star(add_hero_when_clear))
               {
                  add_hero_when_clear = -1;
               }
            }
            if(_loc10_ == r_enemy_1_backup)
            {
               enemy_backup = 1;
            }
            if(_loc10_ == r_enemy_2_backup)
            {
               enemy_backup = 2;
            }
            if(_loc10_ == r_enemy_3_backup)
            {
               enemy_backup = 3;
            }
            if(_loc10_ == r_enemy_4_backup)
            {
               enemy_backup = 4;
            }
            if(_loc10_ == r_enemy_5_backup)
            {
               enemy_backup = 5;
            }
            if(_loc10_ == r_enemy_team1_team2_ally)
            {
               if(Global.stage_setting[param1][param2][param3][7][0].substr(0,7) == "battle4")
               {
                  enemy_team_ally = 1232;
               }
               else
               {
                  enemy_team_ally = 12;
               }
            }
            if(_loc10_ == r_enemy_team13_team24_ally)
            {
               enemy_team_ally = 1212;
            }
            if(_loc10_ == r_enemy_team1_team2_team3_ally)
            {
               enemy_team_ally = 123;
            }
            _loc8_ = _loc7_ % 1000 - _loc7_ % 100;
            if(_loc8_ == r_enemy_1_5x_hp)
            {
               enemy_hp_x = 1.5;
            }
            if(_loc8_ == r_enemy_2x_hp)
            {
               enemy_hp_x = 2;
            }
            if(_loc8_ == r_enemy_2_5x_hp)
            {
               enemy_hp_x = 2.5;
            }
            if(_loc8_ == r_enemy_3x_hp)
            {
               enemy_hp_x = 3;
            }
            if(_loc8_ == r_enemy_4x_hp)
            {
               enemy_hp_x = 4;
            }
            if(_loc8_ == r_enemy_5x_hp)
            {
               enemy_hp_x = 5;
            }
            _loc7_ %= 100;
            if(_loc7_ == r_enemy_soldier_500_hp)
            {
               enemy_soldier_hp_500 = true;
            }
            if(_loc7_ == r_enemy_money_200)
            {
               enemy_start_money = 200;
            }
            if(_loc7_ == r_all_money_200)
            {
               enemy_start_money = -200;
            }
            if(_loc7_ == r_hire_infantry_only)
            {
               hire_only = 2;
            }
            if(_loc7_ == r_hire_bandit_only)
            {
               hire_only = 3;
            }
            if(_loc7_ == r_hire_archer_only)
            {
               hire_only = 5;
            }
            if(_loc7_ == r_hire_villager_and_woman_only)
            {
               hire_only = 6;
            }
            if(_loc7_ == r_hire_cavalry_only)
            {
               hire_only = 7;
            }
            if(_loc7_ == r_no_jump)
            {
               player_no_jump = true;
            }
            if(_loc7_ == r_enemy_unlimited_mp)
            {
               enemy_unlimited_mp = true;
            }
            if(_loc7_ == r_enemy_drain_blood)
            {
               enemy_drain_blood = true;
               has_drain_effect = true;
            }
            if(_loc7_ == r_get_mp_by_attack)
            {
               player_mp_stop_and_gain_by_attack = true;
               has_drain_effect = true;
            }
            if(_loc7_ == r_enemy_ambush)
            {
               event_ambush = true;
            }
            if(_loc7_ == r_enemy_final_blow)
            {
               event_final_blow = true;
            }
            if(_loc7_ == r_enemy_hire_cavalry_only)
            {
               enemy_cavalry_only = true;
            }
            if(_loc7_ == r_enemy_ally_at_middle)
            {
               enemy_will_ally_at_middle = true;
            }
            if(_loc7_ == r_you_fix_money_1000)
            {
               player_fix_money = true;
               fix_money_amount = 1000;
               time_limit = 15 * 60 * 33 + 17;
            }
            if(_loc7_ == r_you_fix_money_500)
            {
               player_fix_money = true;
               fix_money_amount = 500;
               time_limit = 15 * 60 * 33 + 17;
            }
            if(_loc7_ == r_no_guard)
            {
               player_no_guard = true;
            }
            if(_loc7_ == r_enemy_hp_regenerates)
            {
               enemy_regen_hp = true;
            }
            if(_loc7_ == r_player_hp_lose_if_no_hit_for_7s)
            {
               player_hp_lose_if_no_hit_for_7s = true;
               has_drain_effect = true;
               time_count = 7 * 33;
            }
            if(_loc7_ == r_you_can_ally_green)
            {
               you_can_ally_green = true;
            }
            if(_loc7_ == r_you_can_ally_green_2_troop)
            {
               you_can_ally_green = true;
               have_2_troop_only = true;
            }
            if(_loc7_ == r_you_can_ally_green_cheat)
            {
               you_can_ally_green = true;
               green_cheat = 11;
            }
            if(_loc7_ == r_you_can_ally_green_cheat2)
            {
               you_can_ally_green = true;
               green_cheat = 21;
            }
            if(_loc7_ == r_you_can_ally_green_cheat3)
            {
               green_cheat = 22;
            }
            if(_loc7_ == r_enemy_up_ad_3)
            {
               enemy_up_ad = 3;
            }
            if(_loc7_ == r_enemy_up_money_5)
            {
               enemy_up_money = 5;
            }
            if(_loc7_ == r_enemy_up_money_3)
            {
               enemy_up_money = 3;
            }
            if(_loc7_ == r_player_mp_stop_if_no_hit_for_7s)
            {
               player_mp_stop_if_no_hit_for_7s = true;
               has_drain_effect = true;
               time_count = 7 * 33;
            }
            if(_loc7_ == r_your_mp_dont_regenerates)
            {
               player_mp_stop = true;
            }
            if(_loc7_ == r_enemy_15x_attack)
            {
               enemy_attack_x = 1.5;
            }
            if(_loc7_ == r_lose_mp_when_being_hit)
            {
               player_mp_lose_when_hit = true;
               has_drain_effect = true;
            }
            if(_loc7_ == r_get_mp_by_attack_and_enemy_15x_attack)
            {
               player_mp_stop_and_gain_by_attack = true;
               enemy_attack_x = 1.5;
               has_drain_effect = true;
            }
            if(_loc7_ == r_enemy_die_join_remain)
            {
               enemy_die_join_remain = true;
            }
            if(_loc7_ == r_enemy_castle_hp_x_3)
            {
               enemy_castle_hp = 3;
            }
            if(_loc7_ == r_enemy_castle_hp_x_2)
            {
               enemy_castle_hp = 2;
            }
            if(_loc7_ == r_enemy_earn_when_someone_out)
            {
               event_enemy_earn_when_someone_out = true;
            }
            if(_loc7_ == r_no_jump_attack_to_get_mp)
            {
               player_no_jump = true;
               player_mp_stop_and_gain_by_attack = true;
               has_drain_effect = true;
            }
            if(_loc7_ == r_enemy_15x_attack_and_drain_blood)
            {
               enemy_attack_x = 1.5;
               enemy_drain_blood = true;
               has_drain_effect = true;
            }
            if(_loc7_ == r_enemy_15x_attack_and_unlimited_mp)
            {
               enemy_attack_x = 1.5;
               enemy_unlimited_mp = true;
            }
            if(_loc7_ == r_enemy_15x_attack_and_unlimited_mp_you_lose_mp_when_no_hit_7s)
            {
               enemy_attack_x = 1.5;
               enemy_unlimited_mp = true;
               player_mp_lose_if_no_hit_for_7s = true;
               has_drain_effect = true;
               time_count = 7 * 33;
            }
            if(_loc7_ == r_enemy_15x_attack_and_unlimited_mp_and_drain_blood)
            {
               enemy_attack_x = 1.5;
               enemy_unlimited_mp = true;
               enemy_drain_blood = true;
               has_drain_effect = true;
            }
            if(_loc7_ == r_time_limit_1_min)
            {
               time_limit = 1 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_2_min)
            {
               time_limit = 2 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_3_min)
            {
               time_limit = 3 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_4_min)
            {
               time_limit = 4 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_5_min)
            {
               time_limit = 5 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_7_min)
            {
               time_limit = 6 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_10_min)
            {
               time_limit = 10 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_12_min)
            {
               time_limit = 12 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_15_min)
            {
               time_limit = 15 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_20_min)
            {
               time_limit = 20 * 60 * 33 + 17;
            }
            if(_loc7_ == r_time_limit_40_min)
            {
               time_limit = 40 * 60 * 33 + 17;
            }
            if(_loc7_ == r_get_potion_every_1_defeat)
            {
               get_potion_every_defeat = 1;
            }
            if(_loc7_ == r_get_potion_every_2_defeat)
            {
               get_potion_every_defeat = 2;
            }
            if(_loc7_ == r_get_potion_every_3_defeat)
            {
               get_potion_every_defeat = 3;
            }
            if(_loc7_ == r_get_potion_every_3_defeat_and_you_lose_mp_when_no_hit_7s)
            {
               get_potion_every_defeat = 3;
               player_mp_lose_if_no_hit_for_7s = true;
               has_drain_effect = true;
               7 * 33;
            }
            ++i;
         }
         if(Global.playing_mode == C.mode_battle && time_limit > -1)
         {
            Global.bt_tl = time_limit - 17;
            time_limit = -1;
         }
         if(param2 == C.mode_vs && enemy_backup > 0)
         {
            get_potion_every_defeat = 1;
         }
         if(Global.gamesetup_card == C.card_11 || Global.gamesetup_card == C.card_12)
         {
            player_mp_lose_if_no_hit_for_7s = false;
            player_mp_stop_and_gain_by_attack = false;
            player_mp_stop_if_no_hit_for_7s = false;
            time_count = -1;
            player_mp_stop = false;
         }
         if(Global.playing_mode == C.mode_training)
         {
            if(Global.hero_no <= 3 || Global.act_reached <= 1)
            {
               Global.playing_hero_no = Global.hero_no <= 3 ? Global.hero_no : 3;
               player_backup = 0;
            }
            else if(Global.hero_no <= 4)
            {
               Global.playing_hero_no = 3;
               player_backup = 0;
            }
            else if(Global.hero_no <= 8)
            {
               Global.playing_hero_no = 4;
               player_backup = 1;
            }
            else if(Global.hero_no <= 13)
            {
               Global.playing_hero_no = 5;
               player_backup = 2;
            }
            else
            {
               Global.playing_hero_no = 5;
               player_backup = 2;
            }
         }
         if(Global.playing_mode == C.mode_story)
         {
            if(Global.hero_no == 1)
            {
               Global.playing_hero_no = 1;
               player_backup = 0;
            }
            else if(Global.hero_no <= 3)
            {
               Global.playing_hero_no = Global.hero_no;
               player_backup = Global.hero_no - 1;
            }
            else
            {
               Global.playing_hero_no = 3;
               player_backup = 2;
            }
         }
         if(Global.playing_hero_no > Global.hero_no)
         {
            if(player_backup > 0)
            {
               player_backup -= Global.playing_hero_no - Global.hero_no;
               if(player_backup <= 0)
               {
                  player_backup = -1;
               }
            }
            Global.playing_hero_no = Global.hero_no;
         }
      }
      
      public static function LoadBitmapDataFromByteArray(param1:String, param2:ByteArray) : void
      {
         // method body index: 181 method index: 181
         bitmapData[param1] = "loading...";
         startLoadTime[param1] = getTimer();
         var _loc3_:Loader = new Loader();
         _loc3_.loadBytes(param2);
         _loc3_.name = param1;
         _loc3_.contentLoaderInfo.addEventListener(Event.COMPLETE,PngLoadComplete);
      }
      
      public static function LoadBitmapData(param1:String) : void
      {
         // method body index: 182 method index: 182
         if(startLoadTime[param1] != null)
         {
            trace("reload elapsed " + (getTimer() - startLoadTime[param1]));
         }
         bitmapData[param1] = "loading...";
         startLoadTime[param1] = getTimer();
         if(reloadTrial[param1] == null)
         {
            reloadTrial[param1] = 0;
         }
         else
         {
            ++reloadTrial[param1];
         }
         var _loc2_:Loader = new Loader();
         _loc2_.name = param1;
         if(pngByteArray[param1] != null)
         {
            _loc2_.loadBytes(pngByteArray[param1] as ByteArray);
            _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,PngLoadComplete);
         }
         else if(G.run_on_Mac)
         {
            throw new Error("Something went wrong... spt trying to load " + param1);
         }
      }
      
      private static function PngLoadComplete(param1:Event) : void
      {
         // method body index: 183 method index: 183
         var _loc2_:BitmapData = null;
         if(G.pic_r < 1.1 || bmp_need_halved[param1.target.loader.name] != true)
         {
            _loc2_ = new BitmapData(param1.target.loader.width,param1.target.loader.height,true,0);
            _loc2_.draw(param1.target.loader);
            bitmapData[param1.target.loader.name] = _loc2_;
            PNGTotalBytesLoaded += _loc2_.width * _loc2_.height * 4;
         }
         else
         {
            _loc2_ = new BitmapData(Math.ceil(param1.target.loader.width / G.pic_r),Math.ceil(param1.target.loader.height / G.pic_r),true,0);
            _loc2_.draw(param1.target.loader,hmat,null,null,null,true);
            bitmapData[param1.target.loader.name] = _loc2_;
            PNGTotalBytesLoaded += _loc2_.width * _loc2_.height * 4;
         }
      }
      
      public static function DrawGradient(param1:BitmapData, param2:uint, param3:uint) : void
      {
         // method body index: 184 method index: 184
         var _loc4_:String = GradientType.RADIAL;
         var _loc5_:Array = [param2,param3];
         var _loc6_:Array = [1,1];
         var _loc7_:Array = [0,255];
         var _loc8_:String = SpreadMethod.PAD;
         var _loc9_:String = InterpolationMethod.LINEAR_RGB;
         var _loc10_:Number = 0;
         var _loc11_:Matrix = new Matrix();
         var _loc12_:Number = 960;
         var _loc13_:Number = 960;
         var _loc14_:Number = 0;
         var _loc15_:Number = 0;
         var _loc16_:Number = -210;
         _loc11_.createGradientBox(_loc12_,_loc13_,_loc14_,_loc15_,_loc16_);
         var _loc17_:Shape = new Shape();
         _loc17_.graphics.beginGradientFill(_loc4_,_loc5_,_loc6_,_loc7_,_loc11_,_loc8_,_loc9_,_loc10_);
         _loc17_.graphics.drawRect(0,0,param1.width,param1.height);
         _loc17_.graphics.endFill();
         param1.draw(_loc17_);
      }
      
      public static function AddButton(param1:String, param2:int, param3:int, param4:int, param5:int, param6:String, param7:Function, param8:int = 15) : void
      {
         // method body index: 185 method index: 185
         if(uiArray[param1] == null)
         {
            uiArray[param1] = new Array();
         }
         (uiArray[param1] as Array).push({
            "type":"Button",
            "x":param2,
            "y":param3,
            "w":param4,
            "h":param5,
            "caption":param6,
            "func":param7,
            "fontSize":param8,
            "counter":0
         });
      }
      
      public static function RunUI(param1:String, param2:BitmapData, param3:int, param4:int, param5:int, param6:int) : int
      {
         // method body index: 186 method index: 186
         var _loc7_:Object = null;
         if(uiArray[param1] == null)
         {
            return param5;
         }
         for each(_loc7_ in uiArray[param1])
         {
            if(_loc7_.counter > 0)
            {
               --_loc7_.counter;
            }
            if(_loc7_.type == "Button")
            {
               if(param5 != -1 && param5 >= _loc7_.x && param5 < _loc7_.x + _loc7_.w && param6 >= _loc7_.y && param6 < _loc7_.y + _loc7_.h)
               {
                  _loc7_.counter = 4;
                  param5 = -1;
                  if(_loc7_.func != null && _loc7_.func is Function)
                  {
                     (_loc7_.func as Function)();
                  }
               }
            }
         }
         return param5;
      }
      
      public static function DrawUI(param1:String, param2:BitmapData, param3:int, param4:int, param5:int, param6:int) : void
      {
         // method body index: 187 method index: 187
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:Object = null;
         if(uiArray[param1] == null)
         {
            return;
         }
         for each(_loc9_ in uiArray[param1])
         {
            if(_loc9_.type == "Button")
            {
               _loc7_ = param3 >= _loc9_.x && param3 < _loc9_.x + _loc9_.w && param4 >= _loc9_.y && param4 < _loc9_.y + _loc9_.h;
               if(_loc9_.counter > 0)
               {
                  _loc8_ = true;
               }
               else
               {
                  _loc8_ = false;
               }
               DrawButton(param2,_loc9_.x,_loc9_.y,_loc9_.w,_loc9_.h,_loc9_.caption,_loc7_,_loc8_);
            }
         }
      }
      
      public static function ClearUICounter(param1:String) : void
      {
         // method body index: 188 method index: 188
         var _loc2_:Object = null;
         if(uiArray[param1] == null)
         {
            return;
         }
         for each(_loc2_ in uiArray[param1])
         {
            if(_loc2_.type == "Button")
            {
               _loc2_.counter = 0;
            }
         }
      }
      
      public static function DrawButton(param1:BitmapData, param2:int, param3:int, param4:int, param5:int, param6:String, param7:Boolean = false, param8:Boolean = false) : *
      {
         // method body index: 189 method index: 189
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         var _loc14_:Number = NaN;
         var _loc16_:uint = 0;
         var _loc17_:int = 0;
         var _loc18_:uint = 0;
         var _loc19_:int = 0;
         var _loc9_:Array = [16777215,16777215,16777215,16777215];
         var _loc10_:Array = [0.3,0.6,0,0.3];
         var _loc11_:Array = [0,68,160,255];
         if(param8)
         {
            _loc10_ = [0.7,0.3,0.45,0.7];
            _loc11_ = [0,51,204,255];
         }
         else if(param7)
         {
            _loc10_ = [0.4,0,0.15,0.4];
            _loc11_ = [0,51,204,255];
         }
         if(param8)
         {
            _loc12_ = 2;
            _loc13_ = 16777215;
            _loc14_ = 0.7;
         }
         else if(param7)
         {
            _loc12_ = 2;
            _loc13_ = 16777215;
            _loc14_ = 0.5;
         }
         else
         {
            _loc12_ = 2;
            _loc13_ = 16777215;
            _loc14_ = 0.2;
         }
         DrawRoundedRectangle(param1,param2,param3,param4,param5,5,_loc12_,_loc13_,_loc14_,_loc9_,_loc10_,_loc11_);
         var _loc15_:int = 15;
         if(param8)
         {
            _loc16_ = 16777215;
         }
         else if(param7)
         {
            _loc16_ = 16772778;
         }
         else
         {
            _loc16_ = 15446078;
         }
         if(param8)
         {
            _loc17_ = 9;
            _loc18_ = 16750848;
            _loc19_ = 2;
         }
         else if(param7)
         {
            _loc17_ = 9;
            _loc18_ = 13408545;
            _loc19_ = 2;
         }
         else
         {
            _loc17_ = 4;
            _loc18_ = 5111808;
            _loc19_ = 7;
         }
         if(param6 != null && param6 != "")
         {
            DrawText(param1,param2,param3,param4,param5,Global.GetWord(param6),"c","c",_loc16_,_loc15_,_loc17_,_loc18_,_loc19_,true);
         }
      }
      
      public static function DrawRoundedRectangle(param1:BitmapData, param2:int, param3:int, param4:int, param5:int, param6:int = 5, param7:int = 2, param8:uint = 16777215, param9:Number = 0.2, param10:Array = null, param11:Array = null, param12:Array = null, param13:Number = 1.5707963267948966) : void
      {
         // method body index: 190 method index: 190
         if(param10 == null)
         {
            param10 = [16777215,16777215,16777215,16777215];
         }
         if(param11 == null)
         {
            param11 = [0.1,0.6,0,0.3];
         }
         if(param12 == null)
         {
            param12 = [0,68,160,255];
         }
         var _loc14_:Shape = new Shape();
         var _loc15_:String = GradientType.LINEAR;
         var _loc16_:Matrix = new Matrix();
         _loc16_.createGradientBox(param4,param5,param13,param2,param3);
         if(param10.length == 1 && param11.length == 1)
         {
            if(param11[0] != 0)
            {
               _loc14_.graphics.beginFill(param10[0],param11[0]);
            }
         }
         else
         {
            _loc14_.graphics.beginGradientFill(_loc15_,param10,param11,param12,_loc16_,SpreadMethod.PAD);
         }
         if(param7 > 0)
         {
            _loc14_.graphics.lineStyle(param7,param8,param9);
         }
         if(param6 > 0)
         {
            _loc14_.graphics.drawRoundRect(param2,param3,param4,param5,param6,param6);
         }
         else
         {
            _loc14_.graphics.drawRect(param2,param3,param4,param5);
         }
         param1.draw(_loc14_);
      }
      
      public static function DrawRectangle(param1:BitmapData, param2:int, param3:int, param4:int, param5:int, param6:uint = 16777215, param7:int = 1) : void
      {
         // method body index: 191 method index: 191
         var _loc8_:Shape = new Shape();
         _loc8_.graphics.lineStyle(param7,param6);
         _loc8_.graphics.drawRect(param2,param3,param4,param5);
         param1.draw(_loc8_);
      }
      
      public static function DrawText(param1:BitmapData, param2:int, param3:int, param4:int, param5:int, param6:String, param7:String = "l", param8:String = "t", param9:uint = 16777215, param10:int = 11, param11:int = 0, param12:uint = 0, param13:int = 0, param14:Boolean = false, param15:Boolean = false, param16:uint = 16764159) : void
      {
         // method body index: 192 method index: 192
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc17_:Matrix = new Matrix();
         var _loc18_:TextField = new TextField();
         var _loc19_:TextFormat = new TextFormat();
         _loc18_.width = param4;
         _loc18_.height = param5;
         _loc18_.autoSize = TextFieldAutoSize.LEFT;
         _loc19_.size = param10;
         _loc19_.font = "Arial Unicode MS";
         _loc19_.color = param9;
         _loc19_.bold = param14;
         if(param7 == "rlc")
         {
            _loc19_.align = TextFormatAlign.RIGHT;
         }
         _loc18_.multiline = true;
         _loc18_.wordWrap = true;
         if(param11 > 0)
         {
            _loc18_.filters = [new DropShadowFilter(0,45,param12,1,param11,param11,param13,1)];
         }
         _loc18_.text = param6;
         _loc18_.setTextFormat(_loc19_);
         textW = _loc18_.textWidth;
         textH = _loc18_.textHeight;
         _loc17_ = new Matrix();
         if(param7 == "c")
         {
            _loc20_ = param2 + param4 / 2 - textW / 2;
         }
         else if(param7 == "l")
         {
            _loc20_ = param2 - 2;
         }
         else if(param7 == "r")
         {
            _loc20_ = param2 + param4 - textW - 2;
         }
         else if(param7 == "rlc")
         {
            _loc20_ = param2 - 2;
         }
         if(param8 == "c")
         {
            _loc21_ = param3 + param5 / 2 - textH / 2 - 2;
         }
         else if(param8 == "t")
         {
            _loc21_ = param3 - 2;
         }
         else if(param8 == "b")
         {
            _loc21_ = param3 + param5 - textH - 2;
         }
         if(param15)
         {
            if(_loc20_ + textW > param1.width - 5)
            {
               _loc20_ = param1.width - textW - 5;
            }
            else if(_loc20_ < 2)
            {
               _loc20_ = 2;
            }
         }
         _loc17_.translate(_loc20_,_loc21_);
         if(param15)
         {
            param1.fillRect(new Rectangle(_loc20_ - 2,_loc21_ - 2,textW + 17,textH + 8),param16);
         }
         param1.draw(_loc18_,_loc17_);
      }
      
      public static function DrawPicture(param1:BitmapData, param2:String, param3:int, param4:int, param5:ColorTransform = null) : void
      {
         // method body index: 193 method index: 193
         p = bitmapData[param2];
         if(p != null && p is BitmapData)
         {
            pic = p as BitmapData;
            c = crop[param2];
            if(c != null)
            {
               param3 += c.x;
               param4 += c.y;
            }
            matrix = new Matrix();
            matrix.translate(param3,param4);
            param1.draw(pic,matrix,param5);
         }
         else if(p == null || !(p is BitmapData))
         {
            DrawText(param1,param3,param4,100,20,"...","l","t",16777215,11);
         }
      }
      
      public static function DrawPictureBm(param1:BitmapData, param2:BitmapData, param3:int, param4:int, param5:ColorTransform = null, param6:Number = 1, param7:Number = 1) : void
      {
         // method body index: 194 method index: 194
         if(param6 > 0.999 && param6 < 1.001 && param7 > 0.999 && param7 < 1.001)
         {
            param1.copyPixels(param2,new Rectangle(0,0,param2.width,param2.height),new Point(param3,param4),null,null,true);
         }
         else
         {
            matrix = new Matrix();
            matrix.translate(param3,param4);
            if(param6 != 1 || param7 != 1)
            {
               matrix.scale(param6,param7);
            }
            param1.draw(param2,matrix,param5);
         }
      }
      
      public static function SetLang(param1:String) : void
      {
         // method body index: 195 method index: 195
         var _loc2_:SharedObject = null;
         lang = param1;
         try
         {
            _loc2_ = SharedObject.getLocal("heroFighterX","/");
            _loc2_.data.lang = param1;
            _loc2_.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      public static function SetPlayerName(param1:int, param2:String) : void
      {
         // method body index: 196 method index: 196
         var _loc3_:SharedObject = null;
         Global.playerNames[param1] = param2;
         (Global.client[Global.cid] as Client).p[param1] = param2;
         (Global.manlist[Global.cid * 3 + param1] as ManList).name = param2;
         try
         {
            _loc3_ = SharedObject.getLocal("heroFighterX","/");
            _loc3_.data.names[param1] = param2;
            _loc3_.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      public static function LoadAllStories() : void
      {
         // method body index: 197 method index: 197
         LoadStoryList();
         LoadStories();
      }
      
      public static function LoadStoryLangList() : void
      {
         // method body index: 198 method index: 198
         var _loc1_:URLLoader = new URLLoader();
         _loc1_.addEventListener(Event.COMPLETE,onLoadedStoryLangList);
         _loc1_.load(new URLRequest("story/storylanglist.xml"));
      }
      
      public static function onLoadedStoryLangList(param1:Event) : void
      {
         // method body index: 199 method index: 199
         var xml:XML = null;
         var xml2:XML = null;
         var xml3:XML = null;
         var storyid:String = null;
         var e:Event = param1;
         var str:String = e.target.data;
         try
         {
            txtXml = new XML(str);
         }
         catch(error:Error)
         {
            trace("Error! t4558975456. " + error.toString());
            return;
         }
         for each(xml in txtXml.children())
         {
            if(xml.name().toString() == "story")
            {
               for each(xml2 in xml.children())
               {
                  if(xml2.name().toString() == "storyid")
                  {
                     storyid = xml2.toString();
                     StoryLangExist[xml2.toString()] = [];
                  }
                  if(xml2.name().toString() == "storylang")
                  {
                     for each(xml3 in xml2.children())
                     {
                        (StoryLangExist[storyid] as Array)[xml3.toString()] = true;
                     }
                  }
               }
            }
         }
      }
      
      public static function LoadStoryLangFromWeb(param1:String, param2:String) : void
      {
         // method body index: 200 method index: 200
         if(Global.StoryLangExist[param1][param2.toLowerCase()] != true)
         {
            return;
         }
         if(Global.storyChosen.lang[param2] != null)
         {
            return;
         }
         if(loadingLang_storyid != null)
         {
            return;
         }
         loadingLang_storyid = param1;
         loadingLang_lang = param2;
         var _loc3_:URLLoader = new URLLoader();
         _loc3_.addEventListener(Event.COMPLETE,onLoadedStoryLang);
         _loc3_.addEventListener(IOErrorEvent.IO_ERROR,storyLangIoErrorHandler);
         _loc3_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,storyLangSecurityErrorHandler);
         _loc3_.load(new URLRequest("story/" + param2.toLocaleLowerCase() + "/" + param1.replace("story","") + ".xml"));
      }
      
      private static function storyLangSecurityErrorHandler(param1:SecurityErrorEvent) : void
      {
         // method body index: 201 method index: 201
         loadingLang_storyid = null;
         loadingLang_lang = null;
      }
      
      private static function storyLangIoErrorHandler(param1:IOErrorEvent) : void
      {
         // method body index: 202 method index: 202
         loadingLang_storyid = null;
         loadingLang_lang = null;
      }
      
      public static function onLoadedStoryLang(param1:Event) : void
      {
         // method body index: 203 method index: 203
         var story:Story = null;
         var xml:XML = null;
         var e:Event = param1;
         story = Global.storyChosen;
         var str:String = e.target.data;
         try
         {
            txtXml = new XML(str);
         }
         catch(error:Error)
         {
            trace("Error! t845343534. " + error.toString());
            return;
         }
         story = Global.storyHash[loadingLang_storyid];
         story.LoadStoryLang(txtXml,loadingLang_lang);
         trace("done load story lang from " + loadingLang_storyid + " " + loadingLang_lang);
         loadingLang_storyid = null;
         loadingLang_lang = null;
         loadingLang_justdone = true;
      }
      
      public static function ReloadStory() : void
      {
         // method body index: 204 method index: 204
         var _loc1_:URLLoader = null;
         if(Global.storyChosen != null)
         {
            _loc1_ = new URLLoader();
            _loc1_.addEventListener(IOErrorEvent.IO_ERROR,loaderIOErrorHandler);
            _loc1_.addEventListener(Event.COMPLETE,onLoadedStory);
            _loc1_.load(new URLRequest("StoryScript/" + Global.storyChosen.storyid + ".xml"));
         }
      }
      
      public static function loaderIOErrorHandler(param1:IOErrorEvent) : void
      {
         // method body index: 205 method index: 205
         trace("ioErrorHandler: " + param1);
      }
      
      public static function onLoadedStory(param1:Event) : void
      {
         // method body index: 206 method index: 206
         var str:String;
         var xml:XML = null;
         var e:Event = param1;
         var story:Story = Global.storyChosen;
         story.bodyLoaded = false;
         str = e.target.data;
         try
         {
            txtXml = new XML(str);
         }
         catch(error:Error)
         {
            trace("Error! t212943918. " + error.toString());
            return;
         }
         story.LoadStoryBody(txtXml);
      }
      
      public static function LoadStoryList() : void
      {
         // method body index: 207 method index: 207
         var xml:XML = null;
         var sty:Story = null;
         var ba:ByteArrayAsset = ByteArrayAsset(new storylist_xml());
         var str:String = ba.readUTFBytes(ba.length);
         try
         {
            txtXml = new XML(str);
         }
         catch(error:Error)
         {
            trace("Error! t212 " + error.toString());
            return;
         }
         for each(xml in txtXml.children())
         {
            if(xml.name().toString() == "story")
            {
               sty = new Story();
               sty.LoadStoryHeader(xml);
               Global.story.push(sty);
               Global.storyHash[sty.storyid] = sty;
            }
         }
      }
      
      public static function LoadStoryWithID(param1:String) : void
      {
         // method body index: 208 method index: 208
         if(param1 == "story01")
         {
            LoadStory(story01_xml,param1);
         }
         if(param1 == "story02")
         {
            LoadStory(story02_xml,param1);
         }
         if(param1 == "story03")
         {
            LoadStory(story03_xml,param1);
         }
         if(param1 == "story04")
         {
            LoadStory(story04_xml,param1);
         }
         if(param1 == "story05")
         {
            LoadStory(story05_xml,param1);
         }
         if(param1 == "story06")
         {
            LoadStory(story06_xml,param1);
         }
         if(param1 == "story07")
         {
            LoadStory(story07_xml,param1);
         }
      }
      
      public static function LoadStories() : void
      {
         // method body index: 209 method index: 209
         LoadStory(story01_xml,"story01");
         LoadStory(story02_xml,"story02");
         LoadStory(story03_xml,"story03");
         LoadStory(story04_xml,"story04");
         LoadStory(story05_xml,"story05");
         LoadStory(story06_xml,"story06");
         LoadStory(story07_xml,"story07");
      }
      
      public static function LoadStory(param1:Class, param2:String) : void
      {
         // method body index: 210 method index: 210
         var story:Story;
         var ba:ByteArrayAsset;
         var str:String;
         var xml:XML = null;
         var storyClass:Class = param1;
         var storyId:String = param2;
         CountTimeStart(storyId);
         if(Global.storyHash[storyId] == null)
         {
            trace("Error! t928.  story header not loaded");
            return;
         }
         story = Global.storyHash[storyId];
         ba = ByteArrayAsset(new storyClass());
         str = ba.readUTFBytes(ba.length);
         try
         {
            txtXml = new XML(str);
         }
         catch(error:Error)
         {
            trace("Error! t212943. " + error.toString());
            return;
         }
         story.LoadStoryBody(txtXml);
         CountTimeEnd(storyId);
      }
      
      public static function GetDownloadPath(param1:String) : String
      {
         // method body index: 211 method index: 211
         if(Global.fileLoadError[param1] != null && Global.fileLoadError[param1] != undefined)
         {
            tgdlp = Global.fileLoadError[param1] as int;
         }
         else
         {
            tgdlp = 0;
         }
         tgdlpj = 0;
         tgdlpi = 0;
         while(tgdlpi < param1.length)
         {
            tgdlpj += param1.charCodeAt(tgdlpi);
            ++tgdlpi;
         }
         tgdlpj = (tgdlpj + tgdlp) % 3;
         return "./";
      }
      
      public static function Randm() : Number
      {
         // method body index: 212 method index: 212
         return Global.r[Global.rp++ % 5000] as Number;
      }
      
      public static function WriteLevelUpMessageToScreen(param1:String, param2:String) : *
      {
         // method body index: 213 method index: 213
      }
      
      public static function CalcPow(param1:String) : void
      {
         // method body index: 214 method index: 214
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(Global.pow[param1].c > 0)
         {
            _loc2_ = Math.floor(Global.pow[param1].c % 1000000 / 1000);
            _loc3_ = Global.pow[param1].c % 1000;
         }
         _loc4_ = Math.floor(Global.pow[param1].hp0 * Math.pow(1.177502,_loc2_ - 1) / 10) * 10;
         _loc5_ = Math.floor(Global.pow[param1].hp0 * Math.pow(1.028696,_loc2_ - 1) / 10) * 10;
         _loc6_ = Global.pow[param1].mp0 + (_loc2_ - 1) * 5;
         _loc7_ = Math.floor(Global.pow[param1].str0 * Math.pow(1.177502,_loc2_ - 1) / 10) * 10;
         if(Global.pow[param1].c > 0)
         {
            Global.pow[param1].lv = _loc2_;
            Global.pow[param1].exp = _loc3_;
            if(Global.pow[param1].state == "l")
            {
               trace("Global " + param1 + " has c=" + Global.pow[param1].c + " but state==\"l\"");
               throw new Error("Global Something went wrong... shouldn\'t set to pow[].state to \"a\" ");
            }
         }
         Global.pow[param1].hp = _loc4_;
         Global.pow[param1].fake_hp = _loc5_;
         Global.pow[param1].mp = _loc6_;
         Global.pow[param1].str = _loc7_;
      }
      
      public static function CalcObjLevel(param1:Obj, param2:Number, param3:int = 100) : void
      {
         // method body index: 215 method index: 215
         var _loc4_:Spt = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(param1.spt == null)
         {
            trace("error spt==null");
            return;
         }
         if((Global.vsMode || Global.battleMode) && Global.norlev)
         {
            _loc6_ = 500;
            _loc5_ = 500;
            _loc7_ = 500;
         }
         else
         {
            if(Global.pow[param1.spt.id] != null)
            {
               if((param1.isSoldier || Global.pow[param1.spt.id].hp0 < 350) && enemy_soldier_hp_500)
               {
                  _loc6_ = Math.floor(350 * Math.pow(1.177502,param2 - 1) * Global.hp_mult);
               }
               else
               {
                  _loc6_ = Math.floor(Global.pow[param1.spt.id].hp0 * Math.pow(1.177502,param2 - 1) * Global.hp_mult);
               }
               _loc5_ = 500;
               _loc7_ = 1 * Math.pow(1.177502,param2 - 1);
               if(param1.spt.id == "gordon" && _loc5_ < 275)
               {
                  _loc5_ = 275;
               }
            }
            else
            {
               if((param1.isSoldier || param1.spt.mHp < 500) && enemy_soldier_hp_500)
               {
                  _loc6_ = Math.floor(500 * Math.pow(1.177502,param2 - 1) * Global.hp_mult);
               }
               else
               {
                  _loc6_ = Math.floor(param1.spt.mHp * Math.pow(1.177502,param2 - 1) * Global.hp_mult);
               }
               _loc5_ = 500;
               _loc7_ = 1 * Math.pow(1.177502,param2 - 1);
            }
            if((param1.isSoldier || param1.commanderObj != null) && enemy_soldier_hp_x != 1)
            {
               _loc6_ *= enemy_soldier_hp_x;
            }
            _loc6_ = _loc6_ * param3 / 100;
            param1.hp = param1.hp * _loc6_ / param1.mHp;
            param1.mHp = _loc6_;
            if(param3 > 100)
            {
               param1.mHpRed = _loc6_ * 100 / param3;
            }
            else
            {
               param1.mHpRed = _loc6_;
            }
            param1.mp = param1.mp * _loc5_ / param1.mMp;
            param1.mMp = _loc5_;
            param1.str = _loc7_;
            SetStrDef(param1);
            if(param1.team == 0 || param1.team > 0 && Global.playing_mode == C.mode_training)
            {
               if(Global.pow[param1.spt.id] != null)
               {
                  if(param1.spt.id != "eason0")
                  {
                     if(param1.spt.id == "leo")
                     {
                        if(param1.mHp < param1.mHpRed * 1.5)
                        {
                           param1.mHp = param1.mHpRed * 1.5;
                        }
                     }
                     else if(!(Global.pow[param1.spt.id].stars == 3 || param1.spt.id == "livermore" && param1.app == "a"))
                     {
                        if(!(Global.pow[param1.spt.id].stars == 4 || param1.spt.id == "yaga"))
                        {
                           if(Global.pow[param1.spt.id].stars == 5 || param1.spt.id == "livermore")
                           {
                              if(param1.mHp < param1.mHpRed * 1.5)
                              {
                                 param1.mHp = param1.mHpRed * 1.5;
                              }
                           }
                           else if(Global.pow[param1.spt.id].stars == 6)
                           {
                              if(param1.mHp < param1.mHpRed * 2)
                              {
                                 param1.mHp = param1.mHpRed * 2;
                              }
                           }
                        }
                     }
                  }
               }
               param1.hp = param1.mHp;
            }
            if(param1.team > 0 && (Global.playing_mode == C.mode_battle || Global.playing_mode == C.mode_tournament || Global.playing_mode == C.mode_vs))
            {
               if(Global.pow[param1.spt.id] != null)
               {
                  if(param1.spt.id != "eason0")
                  {
                     if(param1.spt.id == "leo")
                     {
                        if(param1.mHp < param1.mHpRed * 2)
                        {
                           param1.mHp = param1.mHpRed * 2;
                        }
                     }
                     else if(!(Global.pow[param1.spt.id].stars == 3 || param1.spt.id == "livermore" && param1.app == "a"))
                     {
                        if(Global.pow[param1.spt.id].stars == 4 || param1.spt.id == "yaga")
                        {
                           if(param1.mHp < param1.mHpRed * 1.5)
                           {
                              param1.mHp = param1.mHpRed * 1.5;
                           }
                        }
                        else if(Global.pow[param1.spt.id].stars == 5 || param1.spt.id == "livermore")
                        {
                           if(param1.mHp < param1.mHpRed * 2)
                           {
                              param1.mHp = param1.mHpRed * 2;
                           }
                        }
                        else if(Global.pow[param1.spt.id].stars == 6)
                        {
                           if(param1.mHp < param1.mHpRed * 3)
                           {
                              param1.mHp = param1.mHpRed * 3;
                           }
                        }
                     }
                  }
               }
               param1.hp = param1.mHp;
            }
            if(enemy_soldier_hp_500)
            {
               if(param1.isSoldier)
               {
                  param1.isSoldier = false;
               }
               if(param1.classlevel < 0)
               {
                  param1.classlevel = 0;
               }
            }
         }
      }
      
      public static function SetStrDef(param1:Obj) : void
      {
         // method body index: 216 method index: 216
         param1.x_str = 1;
         param1.x_def = 1;
         param1.mp_add = 0;
         if(param1.team == 0 && Global.pow[param1.spt.id] != null)
         {
            if(Global.gamesetup_card == C.card_0 && param1.con >= 0)
            {
               param1.x_str = 1.2;
               G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
            }
            if(Global.gamesetup_card == C.card_1 && param1.con >= 0)
            {
               param1.x_str = 1.4;
               G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
            }
            if(Global.gamesetup_card == C.card_2 && param1.con >= 0)
            {
               param1.x_def = 1.2;
               G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
            }
            if(Global.gamesetup_card == C.card_3 && param1.con >= 0)
            {
               param1.x_def = 1.4;
               G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
            }
            if(Global.gamesetup_card == C.card_12 && param1.con >= 0)
            {
               if(param1.spt.id == "shawn" || param1.spt.id == "sinan")
               {
                  if(param1.mpu < 120 * 33)
                  {
                     param1.mpu = 120 * 33;
                  }
                  G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_12_shawn_sinan"));
               }
               else
               {
                  param1.mp_add = 99999999;
                  G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
               }
            }
            if((Global.gamesetup_card == C.card_11 || Global.gamesetup_card == C.card_16) && param1.con >= 0)
            {
               G.AddGameLog(Global.GetWord("fontcard") + Global.GetWord("card_" + Global.gamesetup_card) + "]</font> " + Global.GetWord("font" + param1.team) + Global.GetWordSN(param1.spt.id) + Global.GetWord("fontc") + " " + Global.GetWord("card_desc_" + Global.gamesetup_card + "_s"));
            }
            if(Global.gamesetup_card == C.card_5)
            {
               param1.x_def = 1.25;
               param1.x_str = 1.25;
            }
         }
         if(Global.enemy_unlimited_mp && param1.team > 0)
         {
            param1.mp_add = 99999999;
         }
         if(param1.team > 0 && Global.enemy_hp_x > 1)
         {
            param1.hp = param1.mHp = param1.mHp * Global.enemy_hp_x;
         }
      }
      
      public static function InitPow() : void
      {
         // method body index: 217 method index: 217
         var _loc1_:String = null;
         for(_loc1_ in Global.pow)
         {
            CalcPow(_loc1_);
         }
         if(pow["gordon"].mp < 275)
         {
            pow["gordon"].mp = 275;
         }
      }
      
      public static function RandGetUint() : uint
      {
         // method body index: 218 method index: 218
         randomseed1 = 36969 * (randomseed1 & 0xFFFF) + (randomseed1 >> 16);
         randomseed2 = 18000 * (randomseed2 & 0xFFFF) + (randomseed2 >> 16);
         return (randomseed1 << 16) + randomseed2;
      }
      
      public static function RandGetDouble() : Number
      {
         // method body index: 219 method index: 219
         randomu = RandGetUint();
         return (randomu + 1) * 2.328306435454494e-10;
      }
      
      public static function GenerateRandomNumbers() : void
      {
         // method body index: 220 method index: 220
         var _loc1_:int = 0;
         r = [];
         _loc1_ = 0;
         while(_loc1_ < 5000)
         {
            r.push(Math.floor(RandGetDouble() * 10000) / 10000);
            _loc1_++;
         }
      }
      
      public static function RunTimeLoading() : void
      {
         // method body index: 221 method index: 221
         var _loc1_:String = null;
         var _loc2_:Boolean = false;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Spt = null;
         var _loc10_:Boolean = false;
         var _loc11_:Array = null;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc17_:int = 0;
         _loc1_ = ".spt0";
         _loc1_ = ".spt";
         _loc2_ = true;
         _loc5_ = 0;
         _loc6_ = 0;
         _loc10_ = false;
         if(loading_take_rest > 0)
         {
            --loading_take_rest;
         }
         if(Global.loadingSptFiles.length > 0)
         {
            _loc2_ = true;
            _loc4_ = 0;
            for(; _loc4_ < Global.loadingSptFiles.length; _loc4_++)
            {
               _loc3_ = Global.loadingSptFiles[_loc4_];
               _loc6_++;
               if(Global.spt[_loc3_] == null)
               {
                  _loc2_ = false;
                  _loc12_ = false;
                  if(Global.SptRefList[_loc3_] != null)
                  {
                     _loc11_ = Global.SptRefList[_loc3_] as Array;
                     _loc8_ = 0;
                     while(_loc8_ < _loc11_.length)
                     {
                        if(Global.sptHash[_loc11_[_loc8_]] == null)
                        {
                           _loc13_ = false;
                           _loc7_ = 0;
                           while(_loc7_ < loadingSptFiles.length)
                           {
                              if(loadingSptFiles[_loc7_] == "spt_data/" + _loc11_[_loc8_] + ".spt" || loadingSptFiles[_loc7_] == "spt_data/" + _loc11_[_loc8_] + ".spt0")
                              {
                                 _loc13_ = true;
                                 break;
                              }
                              _loc7_++;
                           }
                           if(!_loc13_)
                           {
                              loadingSptFiles.push("spt_data/" + _loc11_[_loc8_] + _loc1_);
                           }
                           _loc12_ = true;
                           break;
                        }
                        _loc8_++;
                     }
                     if(_loc12_)
                     {
                        continue;
                     }
                  }
                  else
                  {
                     trace("WARNING!!! " + _loc3_ + " missing SptRefList[]!!!");
                  }
                  if(Global.sptFilesEmbedded[_loc3_] != null)
                  {
                     if(loading_take_rest == 0)
                     {
                        Spt.LoadFromCompressedBytes(new (Global.sptFilesEmbedded[_loc3_] as Class)() as ByteArray,_loc3_);
                        loading_take_rest = loading_take_rest0;
                     }
                  }
                  else if(Spt.loadingURL1 == null)
                  {
                     Spt.LoadFromURL1(_loc3_);
                  }
                  else if(Spt.loadingURL2 == null)
                  {
                     Spt.LoadFromURL2(_loc3_);
                  }
                  else if(Spt.loadingURL3 == null)
                  {
                     Spt.LoadFromURL3(_loc3_);
                  }
                  else if(Spt.loadingURL4 == null)
                  {
                     Spt.LoadFromURL4(_loc3_);
                  }
                  else
                  {
                     if(Spt.loadingURL5 != null)
                     {
                        continue;
                     }
                     Spt.LoadFromURL5(_loc3_);
                  }
               }
               else if(!(Global.spt[_loc3_] is Spt))
               {
                  _loc2_ = false;
                  _loc14_ = getTimer() - startLoadTime[_loc3_];
                  _loc15_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc3_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc14_ > _loc15_)
                  {
                     if(Spt.loadingURL1 == null)
                     {
                        Spt.LoadFromURL1(_loc3_);
                     }
                     else if(Spt.loadingURL2 == null)
                     {
                        Spt.LoadFromURL2(_loc3_);
                     }
                     else if(Spt.loadingURL3 == null)
                     {
                        Spt.LoadFromURL3(_loc3_);
                     }
                     else if(Spt.loadingURL4 == null)
                     {
                        Spt.LoadFromURL4(_loc3_);
                     }
                     else
                     {
                        if(Spt.loadingURL5 != null)
                        {
                           continue;
                        }
                        Spt.LoadFromURL5(_loc3_);
                     }
                  }
               }
               else
               {
                  _loc5_++;
               }
            }
            loadpercent = _loc5_ / _loc6_ * 35;
            if(_loc2_)
            {
               _loc7_ = 0;
               while(_loc7_ < Global.loadingSptFiles.length)
               {
                  Global.sptFiles.push(Global.loadingSptFiles[_loc7_]);
                  _loc9_ = Global.spt[Global.loadingSptFiles[_loc7_]] as Spt;
                  Global.spt_has_unload_bitmap[_loc9_.id] = true;
                  _loc4_ = 0;
                  while(_loc4_ < _loc9_.lmiFiles.length)
                  {
                     if(_loc9_.id != "model0")
                     {
                        if(Global.lmi_is_being_loaded[_loc9_.lmiFiles[_loc4_]] != true)
                        {
                           _loc10_ = false;
                           _loc8_ = 0;
                           while(_loc8_ < lmiFiles.length)
                           {
                              if(lmiFiles[_loc8_] == _loc9_.lmiFiles[_loc4_])
                              {
                                 _loc10_ = true;
                                 break;
                              }
                              _loc8_++;
                           }
                           _loc8_ = 0;
                           while(_loc8_ < loadingLmiFiles.length)
                           {
                              if(loadingLmiFiles[_loc8_] == _loc9_.lmiFiles[_loc4_])
                              {
                                 _loc10_ = true;
                                 break;
                              }
                              _loc8_++;
                           }
                           if(!_loc10_)
                           {
                              Global.loadingLmiFiles.push(_loc9_.lmiFiles[_loc4_]);
                              Global.lmi_is_being_loaded[_loc9_.lmiFiles[_loc4_]] = true;
                           }
                        }
                     }
                     _loc4_++;
                  }
                  _loc7_++;
               }
               Global.loadingSptFiles = [];
            }
         }
         else if(Global.loadingLmiFiles.length > 0)
         {
            _loc2_ = true;
            _loc4_ = 0;
            for(; _loc4_ < Global.loadingLmiFiles.length; _loc4_++)
            {
               _loc3_ = Global.loadingLmiFiles[_loc4_];
               _loc6_++;
               if(limbInfoFile[_loc3_] == null)
               {
                  _loc2_ = false;
                  if(Global.lmiFilesEmbedded[_loc3_] != null)
                  {
                     if(loading_take_rest == 0)
                     {
                        LimbInfoFile.LoadFromCompressedBytes(new (Global.lmiFilesEmbedded[_loc3_] as Class)() as ByteArray,_loc3_);
                        loading_take_rest = loading_take_rest0;
                     }
                  }
                  else if(LimbInfoFile.loadingURL1 == null)
                  {
                     LimbInfoFile.LoadFromURL1(_loc3_);
                  }
                  else if(LimbInfoFile.loadingURL2 == null)
                  {
                     LimbInfoFile.LoadFromURL2(_loc3_);
                  }
                  else if(LimbInfoFile.loadingURL3 == null)
                  {
                     LimbInfoFile.LoadFromURL3(_loc3_);
                  }
                  else if(LimbInfoFile.loadingURL4 == null)
                  {
                     LimbInfoFile.LoadFromURL4(_loc3_);
                  }
                  else
                  {
                     if(LimbInfoFile.loadingURL5 != null)
                     {
                        continue;
                     }
                     LimbInfoFile.LoadFromURL5(_loc3_);
                  }
               }
               else if(!(limbInfoFile[_loc3_] is LimbInfoFile))
               {
                  _loc2_ = false;
                  _loc14_ = getTimer() - startLoadTime[_loc3_];
                  _loc15_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc3_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc14_ > _loc15_)
                  {
                     if(LimbInfoFile.loadingURL1 == null)
                     {
                        LimbInfoFile.LoadFromURL1(_loc3_);
                     }
                     else if(LimbInfoFile.loadingURL2 == null)
                     {
                        LimbInfoFile.LoadFromURL2(_loc3_);
                     }
                     else if(LimbInfoFile.loadingURL3 == null)
                     {
                        LimbInfoFile.LoadFromURL3(_loc3_);
                     }
                     else if(LimbInfoFile.loadingURL4 == null)
                     {
                        LimbInfoFile.LoadFromURL4(_loc3_);
                     }
                     else
                     {
                        if(LimbInfoFile.loadingURL5 != null)
                        {
                           continue;
                        }
                        LimbInfoFile.LoadFromURL5(_loc3_);
                     }
                  }
               }
               else
               {
                  _loc5_++;
               }
            }
            loadpercent = _loc5_ / _loc6_ * 57 + 35;
            if(_loc2_)
            {
               for each(_loc9_ in Global.spt)
               {
                  _loc9_.MatchSpriteLimb();
               }
            }
            if(_loc2_)
            {
               _loc7_ = 0;
               while(_loc7_ < Global.loadingLmiFiles.length)
               {
                  Global.lmiFiles.push(Global.loadingLmiFiles[_loc7_]);
                  _loc7_++;
               }
               Global.loadingLmiFiles = [];
               for(_loc16_ in pngByteArray)
               {
                  if(bitmapData[_loc16_] == null)
                  {
                     Global.loadingBitmapFiles.push(_loc16_);
                  }
               }
            }
         }
         else if(Global.loadingBitmapFiles.length > 0)
         {
            _loc17_ = 0;
            _loc2_ = true;
            _loc5_ = 0;
            _loc6_ = 0;
            _loc4_ = 0;
            for(; _loc4_ < Global.loadingBitmapFiles.length; _loc4_++)
            {
               _loc3_ = Global.loadingBitmapFiles[_loc4_];
               _loc6_++;
               if(bitmapData[_loc3_] == null)
               {
                  _loc2_ = false;
                  if(++_loc17_ <= 30)
                  {
                     LoadBitmapData(_loc3_);
                  }
               }
               else if(!(bitmapData[_loc3_] is BitmapData))
               {
                  _loc2_ = false;
                  _loc14_ = getTimer() - startLoadTime[_loc3_];
                  _loc15_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc3_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc14_ > _loc15_)
                  {
                     if(++_loc17_ > 30)
                     {
                        continue;
                     }
                     LoadBitmapData(_loc3_);
                  }
               }
               else
               {
                  _loc5_++;
               }
            }
            loadpercent = _loc5_ / _loc6_ * 8 + 92;
            if(_loc2_)
            {
               Global.loadingBitmapFiles = [];
               for(_loc16_ in pngByteArray)
               {
                  if(!(bitmapData[_loc16_] is BitmapData))
                  {
                     trace("WARNING!!!!!  " + _loc16_ + " still not loaded. ");
                  }
               }
            }
         }
         else if(Global.loadingLang_storyid == null)
         {
            for each(_loc9_ in Global.spt)
            {
               _loc9_.MatchSpriteLimb();
            }
            Global.runtimeloading = false;
            Global.spt_has_unload_bitmap = [];
         }
      }
      
      public static function InitDummyWorld() : void
      {
         // method body index: 222 method index: 222
         if(World.dummyWorld == null)
         {
            World.dummyWorld = new World(1000,1000);
            World.dummyWorld.scale = 1;
            World.dummyWorld.sclX = 0;
            World.dummyWorld.sclY = 0;
            World.dummyWorld.sclX2 = 99999;
            World.dummyWorld.sclY2 = 99999;
         }
      }
      
      public static function InitKeys() : void
      {
         // method body index: 223 method index: 223
         var _loc1_:SharedObject = null;
         if(keys == null)
         {
            CountTimeStart("keys");
            try
            {
               _loc1_ = SharedObject.getLocal("heroFighterX","/");
               _loc1_.data.keys = undefined;
               if(_loc1_.data.keys == undefined)
               {
                  _loc1_.data.keys = new Array();
                  CopyKeys(_loc1_.data.keys,defaultKeys);
                  keys = new Array();
                  CopyKeys(keys,_loc1_.data.keys);
               }
               keys = new Array();
               CopyKeys(keys,_loc1_.data.keys);
               _loc1_.flush();
            }
            catch(error:Error)
            {
            }
            KeysChanged();
            InitPow();
            _IsSoldier["z_skull"] = true;
            _SoldierNumber["z_skull"] = 4;
            _SoldierReserved["z_skull"] = 6;
            _IsSoldier["z_dagger01"] = true;
            _SoldierNumber["z_dagger01"] = 4;
            _SoldierReserved["z_dagger01"] = 6;
            _IsSoldier["z_cavalry01"] = true;
            _SoldierNumber["z_cavalry01"] = 2;
            _SoldierReserved["z_cavalry01"] = 2;
            _IsSoldier["z_iceman"] = true;
            _SoldierNumber["z_iceman"] = 4;
            _SoldierReserved["z_iceman"] = 8;
            _IsSoldier["z_bandit01"] = true;
            _SoldierNumber["z_bandit01"] = 4;
            _SoldierReserved["z_bandit01"] = 6;
            _IsSoldier["z_archer01"] = true;
            _SoldierNumber["z_archer01"] = 4;
            _SoldierReserved["z_archer01"] = 6;
            _IsSoldier["z_villager01"] = true;
            _SoldierNumber["z_villager01"] = 4;
            _SoldierReserved["z_villager01"] = 8;
            _IsSoldier["z_infantry01"] = true;
            _SoldierNumber["z_infantry01"] = 4;
            _SoldierReserved["z_infantry01"] = 6;
            _IsSoldier["z_sickle01"] = true;
            _SoldierNumber["z_sickle01"] = 4;
            _SoldierReserved["z_sickle01"] = 6;
            _IsSoldier["z_woman01"] = true;
            _SoldierNumber["z_woman01"] = 3;
            _SoldierReserved["z_woman01"] = 9;
            CountTimeEnd("keys");
         }
      }
      
      public static function CountTimeStart(param1:String) : void
      {
         // method body index: 224 method index: 224
      }
      
      public static function CountTimeEnd(param1:String) : void
      {
         // method body index: 225 method index: 225
      }
      
      public static function LoadPng(param1:String) : void
      {
         // method body index: 226 method index: 226
         if(bitmapData[param1] == null)
         {
            LoadBitmapData(param1);
         }
         else if(!(bitmapData[param1] is BitmapData))
         {
            PNGelapsedTime = getTimer() - startLoadTime[param1];
            PNGreloadTimeLimit = reloadTime + reloadTime * reloadTrial[param1] + Math.random() * reloadTime;
            if(PNGelapsedTime > PNGreloadTimeLimit)
            {
               LoadBitmapData(param1);
            }
         }
      }
      
      public static function LoadAllData() : void
      {
         // method body index: 227 method index: 227
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Bg_region = null;
         var _loc12_:SharedObject = null;
         var _loc13_:Boolean = false;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:Array = null;
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = false;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:Boolean = false;
         var _loc23_:Spt = null;
         var _loc24_:String = null;
         var _loc25_:String = null;
         var _loc26_:int = 0;
         var _loc27_:Matrix = null;
         trace("LoadAllData() ");
         if(loading_take_rest > 0)
         {
            --loading_take_rest;
         }
         _loc1_ = ".spt0";
         _loc1_ = ".spt";
         if(r.length == 0)
         {
            randomseed1 = Math.random() * 10000;
            randomseed2 = Math.random() * 10000;
            GenerateRandomNumbers();
         }
         if(World.region == null)
         {
            CountTimeStart("worldregion");
            _loc11_ = new Bg_region();
            _loc11_.x = -9999;
            _loc11_.z = -9999;
            _loc11_.w = 999999;
            _loc11_.h = 999999;
            _loc11_.x2 = 999999;
            _loc11_.z2 = 999999;
            _loc11_.near = [true,false,false,false,false,false,false,false,false,false,false,false];
            _loc11_.to1 = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
            _loc11_.to2 = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
            World.region = [_loc11_];
            Obj.region = World.region;
            CountTimeEnd("worldregion");
         }
         InitKeys();
         if(playerNames == null)
         {
            CountTimeStart("playernames");
            CreateClientList();
            CreateManList();
            try
            {
               _loc12_ = SharedObject.getLocal("heroFighterX","/");
               if(_loc12_.data.names == undefined)
               {
                  ResetPlayerNames();
               }
               else
               {
                  CopyNames(_loc12_.data.names);
                  _loc12_.flush();
               }
            }
            catch(error:Error)
            {
            }
            try
            {
               _loc12_ = SharedObject.getLocal("heroFighterX","/");
               computerName = _loc12_.data.computerName;
               location = _loc12_.data.location;
               connectionMethod = _loc12_.data.connectionMethod;
               roomIP = _loc12_.data.roomIP;
               roomPort = _loc12_.data.roomPort;
               roomIP_toConnect = _loc12_.data.roomIP;
               roomPort_toConnect = _loc12_.data.roomPort;
            }
            catch(error:Error)
            {
            }
            if(computerName == undefined)
            {
               computerName = "";
            }
            if(location == undefined)
            {
               location = "00";
            }
            if(connectionMethod == undefined)
            {
               connectionMethod = 0;
            }
            if(roomIP == undefined)
            {
               roomIP = "";
            }
            if(roomPort == undefined || roomPort == 0)
            {
               roomPort = 8888;
            }
            try
            {
               _loc12_ = SharedObject.getLocal("heroFighterX","/");
               _loc12_.data.computerName = computerName;
               _loc12_.data.location = location;
               _loc12_.data.connectionMethod = connectionMethod;
               _loc12_.data.roomIP = roomIP;
               _loc12_.data.roomPort = roomPort;
               _loc12_.flush();
            }
            catch(error:Error)
            {
            }
            NotConnectVariablesInit();
            CountTimeEnd("playernames");
         }
         var _loc4_:String = "";
         var _loc5_:int = 0;
         var _loc6_:int = getTimer();
         _loc7_ = true;
         _loc8_ = true;
         _loc9_ = 0;
         if(!globalDatLoaded)
         {
            CountTimeStart("globalDat");
            LoadGlobalDatFromCompressedBytes(new globalDat() as ByteArray);
            CountTimeEnd("globalDat");
         }
         loadpercent = 0;
         if(allSptLoaded)
         {
            loadpercent += 45;
         }
         if(allLmiLoaded)
         {
            loadpercent += 25;
         }
         if(!allSptLoaded)
         {
            _loc13_ = true;
            _loc15_ = 0;
            _loc16_ = 0;
            _loc14_ = 0;
            for(; _loc14_ < sptFiles.length; _loc14_++)
            {
               _loc10_ = sptFiles[_loc14_];
               _loc16_++;
               if(spt[_loc10_] == null)
               {
                  _loc13_ = false;
                  _loc18_ = false;
                  if(Global.SptRefList[_loc10_] != null)
                  {
                     _loc17_ = Global.SptRefList[_loc10_] as Array;
                     _loc2_ = 0;
                     while(_loc2_ < _loc17_.length)
                     {
                        if(Global.sptHash[_loc17_[_loc2_]] == null)
                        {
                           _loc19_ = false;
                           _loc3_ = 0;
                           while(_loc3_ < sptFiles.length)
                           {
                              if(sptFiles[_loc3_] == "spt_data/" + _loc17_[_loc2_] + ".spt" || sptFiles[_loc3_] == "spt_data/" + _loc17_[_loc2_] + ".spt0")
                              {
                                 _loc19_ = true;
                                 break;
                              }
                              _loc3_++;
                           }
                           if(!_loc19_)
                           {
                              sptFiles.push("spt_data/" + _loc17_[_loc2_] + _loc1_);
                           }
                           _loc18_ = true;
                           break;
                        }
                        _loc2_++;
                     }
                     if(_loc18_)
                     {
                        continue;
                     }
                  }
                  else
                  {
                     trace("WARNING!!! " + _loc10_ + " missing SptRefList[]!!!");
                  }
                  if(Global.sptFilesEmbedded[_loc10_] != null)
                  {
                     if(loading_take_rest == 0)
                     {
                        Spt.LoadFromCompressedBytes(new (Global.sptFilesEmbedded[_loc10_] as Class)() as ByteArray,_loc10_);
                        loading_take_rest = loading_take_rest0;
                     }
                  }
                  else if(Spt.loadingURL1 == null)
                  {
                     Spt.LoadFromURL1(_loc10_);
                  }
                  else if(Spt.loadingURL2 == null)
                  {
                     Spt.LoadFromURL2(_loc10_);
                  }
                  else if(Spt.loadingURL3 == null)
                  {
                     Spt.LoadFromURL3(_loc10_);
                  }
                  else if(Spt.loadingURL4 == null)
                  {
                     Spt.LoadFromURL4(_loc10_);
                  }
                  else
                  {
                     if(Spt.loadingURL5 != null)
                     {
                        continue;
                     }
                     Spt.LoadFromURL5(_loc10_);
                  }
               }
               else if(!(spt[_loc10_] is Spt))
               {
                  _loc13_ = false;
                  _loc20_ = getTimer() - startLoadTime[_loc10_];
                  _loc21_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc10_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc20_ > _loc21_)
                  {
                     if(Spt.loadingURL1 == null)
                     {
                        Spt.LoadFromURL1(_loc10_);
                     }
                     else if(Spt.loadingURL2 == null)
                     {
                        Spt.LoadFromURL2(_loc10_);
                     }
                     else if(Spt.loadingURL3 == null)
                     {
                        Spt.LoadFromURL3(_loc10_);
                     }
                     else if(Spt.loadingURL4 == null)
                     {
                        Spt.LoadFromURL4(_loc10_);
                     }
                     else
                     {
                        if(Spt.loadingURL5 != null)
                        {
                           continue;
                        }
                        Spt.LoadFromURL5(_loc10_);
                     }
                  }
               }
               else
               {
                  _loc15_++;
               }
            }
            loadpercent += _loc15_ / _loc16_ * 45;
            allSptLoaded = _loc13_;
            if(allSptLoaded)
            {
               Spt.ULMall();
               GenerateIteHash();
               _loc22_ = false;
               for each(_loc23_ in Global.spt)
               {
                  _loc14_ = 0;
                  while(_loc14_ < _loc23_.lmiFiles.length)
                  {
                     if(_loc23_.id != "model0")
                     {
                        _loc22_ = false;
                        _loc2_ = 0;
                        while(_loc2_ < lmiFiles.length)
                        {
                           if(lmiFiles[_loc2_] == _loc23_.lmiFiles[_loc14_])
                           {
                              _loc22_ = true;
                              break;
                           }
                           _loc2_++;
                        }
                        if(!_loc22_)
                        {
                           lmiFiles.push(_loc23_.lmiFiles[_loc14_]);
                        }
                     }
                     _loc14_++;
                  }
               }
               trace("lmiFiles[] has " + Global.lmiFiles.length + " files.");
               _loc14_ = 0;
               while(_loc14_ < Global.lmiFiles.length)
               {
                  trace(Global.lmiFiles[_loc14_]);
                  _loc14_++;
               }
            }
         }
         else if(!allLmiLoaded)
         {
            _loc13_ = true;
            _loc15_ = 0;
            _loc16_ = 0;
            _loc14_ = 0;
            for(; _loc14_ < lmiFiles.length; _loc14_++)
            {
               _loc10_ = lmiFiles[_loc14_];
               _loc16_++;
               if(limbInfoFile[_loc10_] == null)
               {
                  _loc13_ = false;
                  if(Global.lmiFilesEmbedded[_loc10_] != null)
                  {
                     if(loading_take_rest == 0)
                     {
                        LimbInfoFile.LoadFromCompressedBytes(new (Global.lmiFilesEmbedded[_loc10_] as Class)() as ByteArray,_loc10_);
                        loading_take_rest = loading_take_rest0;
                     }
                  }
                  else if(LimbInfoFile.loadingURL1 == null)
                  {
                     LimbInfoFile.LoadFromURL1(_loc10_);
                  }
                  else if(LimbInfoFile.loadingURL2 == null)
                  {
                     LimbInfoFile.LoadFromURL2(_loc10_);
                  }
                  else if(LimbInfoFile.loadingURL3 == null)
                  {
                     LimbInfoFile.LoadFromURL3(_loc10_);
                  }
                  else if(LimbInfoFile.loadingURL4 == null)
                  {
                     LimbInfoFile.LoadFromURL4(_loc10_);
                  }
                  else
                  {
                     if(LimbInfoFile.loadingURL5 != null)
                     {
                        continue;
                     }
                     LimbInfoFile.LoadFromURL5(_loc10_);
                  }
               }
               else if(!(limbInfoFile[_loc10_] is LimbInfoFile))
               {
                  _loc13_ = false;
                  _loc20_ = getTimer() - startLoadTime[_loc10_];
                  _loc21_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc10_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc20_ > _loc21_)
                  {
                     if(LimbInfoFile.loadingURL1 == null)
                     {
                        LimbInfoFile.LoadFromURL1(_loc10_);
                     }
                     else if(LimbInfoFile.loadingURL2 == null)
                     {
                        LimbInfoFile.LoadFromURL2(_loc10_);
                     }
                     else if(LimbInfoFile.loadingURL3 == null)
                     {
                        LimbInfoFile.LoadFromURL3(_loc10_);
                     }
                     else if(LimbInfoFile.loadingURL4 == null)
                     {
                        LimbInfoFile.LoadFromURL4(_loc10_);
                     }
                     else
                     {
                        if(LimbInfoFile.loadingURL5 != null)
                        {
                           continue;
                        }
                        LimbInfoFile.LoadFromURL5(_loc10_);
                     }
                  }
               }
               else
               {
                  _loc15_++;
               }
            }
            loadpercent += _loc15_ / _loc16_ * 25;
            allLmiLoaded = _loc13_;
            if(allLmiLoaded)
            {
               for each(_loc23_ in Global.spt)
               {
                  _loc23_.MatchSpriteLimb();
               }
            }
         }
         if(!(!allSptLoaded || !allLmiLoaded))
         {
            if(!allBgiLoaded)
            {
               CountTimeStart("bgi");
               BgInfoFile.LoadFromCompressedBytes(new bg0Bgi() as ByteArray,"bgi_data/bg0.bgi");
               allBgiLoaded = true;
               CountTimeEnd("bgi");
            }
            else
            {
               _loc7_ = false;
               _loc15_ = 0;
               _loc16_ = 0;
               _loc14_ = 0;
               while(_loc14_ < 2)
               {
                  if(_loc14_ == 0)
                  {
                     _loc24_ = "png_global/shadow.png";
                  }
                  else
                  {
                     _loc24_ = "png_global/shadowB.png";
                  }
                  if(bitmapData[_loc24_] == null)
                  {
                     _loc8_ = false;
                     LoadBitmapData(_loc24_);
                  }
                  else if(!(bitmapData[_loc24_] is BitmapData))
                  {
                     _loc8_ = false;
                     _loc20_ = getTimer() - startLoadTime[_loc24_];
                     _loc21_ = reloadTime + reloadTime * reloadTrial[_loc24_] + Math.random() * reloadTime;
                     if(_loc20_ > _loc21_)
                     {
                        LoadBitmapData(_loc24_);
                     }
                  }
                  _loc14_++;
               }
               trace("load png loop begin ");
               for(_loc24_ in pngByteArray)
               {
                  _loc16_++;
                  if(bitmapData[_loc24_] == null)
                  {
                     _loc8_ = false;
                     if(++_loc5_ <= 30)
                     {
                        _loc9_++;
                        LoadBitmapData(_loc24_);
                     }
                  }
                  else if(!(bitmapData[_loc24_] is BitmapData))
                  {
                     _loc8_ = false;
                     _loc20_ = getTimer() - startLoadTime[_loc24_];
                     _loc21_ = reloadTime + reloadTime * reloadTrial[_loc24_] + Math.random() * reloadTime;
                     _loc9_++;
                     if(_loc20_ > _loc21_)
                     {
                        if(++_loc5_ > 30)
                        {
                           continue;
                        }
                        LoadBitmapData(_loc24_);
                     }
                  }
                  else
                  {
                     _loc15_++;
                  }
               }
               loadpercent = _loc15_ / _loc16_ * 30 + 70;
               if(_loc8_)
               {
                  _loc25_ = "";
                  _loc26_ = 0;
                  for(_loc24_ in Global.sptHash)
                  {
                     _loc23_ = Global.sptHash[_loc24_] as Spt;
                     if(_loc23_.refSpt != null)
                     {
                        _loc26_ = 0;
                        _loc25_ = "";
                        _loc25_ = _loc25_ + ("SptRefList[\"" + _loc23_.id + "\"] = ");
                        _loc25_ = _loc25_ + ("SptRefList[\"" + "spt_data/" + _loc23_.id + ".spt" + "\"] = ");
                        _loc25_ = _loc25_ + ("SptRefList[\"" + "spt_data/" + _loc23_.id + ".spt0" + "\"] = ");
                        _loc25_ = _loc25_ + "[";
                        while(_loc26_ < 10 && _loc23_.refSpt != _loc23_.id && _loc23_.refSpt != null && _loc23_.refSpt != undefined && _loc23_.refSpt != "")
                        {
                           _loc25_ += " \"" + _loc23_.refSpt + "\", ";
                           _loc23_ = Global.sptHash[_loc23_.refSpt];
                           _loc26_++;
                        }
                        _loc25_ += "];";
                        trace(_loc25_);
                     }
                  }
                  beginloading = false;
                  if(shadowBm == null)
                  {
                     shadowBm = bitmapData["png_global/shadow.png"];
                     shadowBmH = new BitmapData(shadowBm.width / 2,shadowBm.height / 2,true,0);
                     _loc27_ = new Matrix();
                     _loc27_.scale(0.5,0.5);
                     shadowBmH.draw(shadowBm,_loc27_,null,null,null,true);
                  }
                  if(shadowBmB == null)
                  {
                     shadowBmB = bitmapData["png_global/shadowB.png"];
                     shadowBmBH = new BitmapData(shadowBmB.width / 2,shadowBmB.height / 2,true,0);
                     _loc27_ = new Matrix();
                     _loc27_.scale(0.5,0.5);
                     shadowBmBH.draw(shadowBmB,_loc27_,null,null,null,true);
                  }
               }
            }
         }
         loadingText = "";
         if(loadingDot == ".")
         {
            loadingDot = "..";
         }
         else if(loadingDot == "..")
         {
            loadingDot = "...";
         }
         else if(loadingDot == "...")
         {
            loadingDot = "......";
         }
         else if(loadingDot == "......")
         {
            loadingDot = ".";
         }
         if(_loc7_)
         {
            if(Global.lang == "b5")
            {
               loadingText += "資料載入中.. 請稍候.." + (Global.loadpercent > 0 && Global.loadpercent < 99 ? Global.loadpercent + "%" : "") + loadingDot + "\n" + "載入期間遊戲反應會較慢..." + loadingDot + "\n";
            }
            else
            {
               loadingText += "Loading Data.. Please Wait.." + (Global.loadpercent > 0 && Global.loadpercent < 99 ? Global.loadpercent + "%" : "") + loadingDot + "\n" + "Slow response when loading" + loadingDot + "\n";
            }
         }
         if(_loc9_ > 0)
         {
            if(Global.lang == "b5")
            {
               loadingText += "資料載入中.. 請稍候.." + (Global.loadpercent > 0 && Global.loadpercent < 99 ? Global.loadpercent + "%" : "") + loadingDot + "\n" + "載入期間遊戲反應會較慢..." + loadingDot + "\n";
            }
            else
            {
               loadingText += "Loading Data.. Please Wait.." + (Global.loadpercent > 0 && Global.loadpercent < 99 ? Global.loadpercent + "%" : "") + loadingDot + "\n" + "Slow response when loading" + loadingDot + "\n";
            }
         }
         if(!beginloading)
         {
            loadingText = "";
         }
         tf.width = 300;
         tf.height = 50;
         tf.multiline = true;
         tf.wordWrap = true;
         tfm.size = 16;
         tfm.font = "Arial Unicode MS";
         tfm.color = 16777215;
         tfm.align = TextFormatAlign.LEFT;
         tf.filters.push(new DropShadowFilter());
         tf.filters.push(new BlurFilter());
         if(loadingText != "")
         {
            tf.text = loadingText;
         }
         tf.setTextFormat(tfm);
         _loc27_ = new Matrix();
         _loc27_.translate(5,5);
      }
      
      public static function CopyKeys(param1:Array, param2:Array) : void
      {
         // method body index: 228 method index: 228
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(param1[_loc3_] == null)
            {
               param1[_loc3_] = new Array();
            }
            _loc4_ = 0;
            while(_loc4_ < 14)
            {
               param1[_loc3_][_loc4_] = param2[_loc3_][_loc4_];
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      public static function CopyNames(param1:Array) : void
      {
         // method body index: 229 method index: 229
         var _loc2_:int = 0;
         playerNames = [];
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            playerNames[_loc2_] = param1[_loc2_];
            (Global.client[Global.cid] as Client).p[_loc2_] = param1[_loc2_];
            _loc2_++;
         }
      }
      
      public static function KeysChanged() : void
      {
         // method body index: 230 method index: 230
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(keys == null)
         {
            return;
         }
         keysOccupied = new Array();
         keysOccupied[0] = new Array();
         keysOccupied[1] = new Array();
         keysOccupied[2] = new Array();
         keysOccupiedHappened = false;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = 0;
            while(_loc2_ < 8)
            {
               keysOccupied[_loc1_][_loc2_] = false;
               _loc3_ = 0;
               while(_loc3_ <= _loc1_)
               {
                  _loc4_ = 0;
                  while(_loc4_ < 8 && _loc3_ < _loc1_ || _loc4_ < _loc2_)
                  {
                     if(keys[_loc1_][_loc2_] == keys[_loc3_][_loc4_])
                     {
                        keysOccupied[_loc1_][_loc2_] = true;
                        keysOccupiedHappened = true;
                     }
                     _loc4_++;
                  }
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc1_++;
         }
         keysB = new Array(300);
         keysP = new Array(300);
         _loc1_ = 2;
         while(_loc1_ >= 0)
         {
            _loc2_ = 7;
            while(_loc2_ >= 0)
            {
               keysP[keys[_loc1_][_loc2_]] = _loc1_;
               keysB[keys[_loc1_][_loc2_]] = _loc2_;
               _loc2_--;
            }
            _loc1_--;
         }
      }
      
      public static function CropBitmap(param1:BitmapData) : BitmapData
      {
         // method body index: 231 method index: 231
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Matrix = null;
         var _loc11_:BitmapData = null;
         _loc4_ = -1;
         _loc5_ = -1;
         _loc6_ = -1;
         _loc7_ = -1;
         _loc3_ = 0;
         while(_loc3_ < param1.height)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.width)
            {
               if(param1.getPixel32(_loc2_,_loc3_) >> 24 > 20 || param1.getPixel32(_loc2_,_loc3_) >> 24 == -1)
               {
                  _loc5_ = _loc3_;
                  break;
               }
               _loc2_++;
            }
            if(_loc5_ != -1)
            {
               break;
            }
            _loc3_++;
         }
         if(_loc5_ != -1)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.width)
            {
               _loc3_ = _loc5_;
               while(_loc3_ < param1.height)
               {
                  if(param1.getPixel32(_loc2_,_loc3_) >> 24 > 20 || param1.getPixel32(_loc2_,_loc3_) >> 24 == -1)
                  {
                     _loc4_ = _loc2_;
                     break;
                  }
                  _loc3_++;
               }
               if(_loc4_ != -1)
               {
                  break;
               }
               _loc2_++;
            }
         }
         if(_loc5_ != -1)
         {
            _loc2_ = int(param1.width - 1);
            while(_loc2_ >= 0)
            {
               _loc3_ = _loc5_;
               while(_loc3_ < param1.height)
               {
                  if(param1.getPixel32(_loc2_,_loc3_) >> 24 > 20 || param1.getPixel32(_loc2_,_loc3_) >> 24 == -1)
                  {
                     _loc6_ = _loc2_;
                     break;
                  }
                  _loc3_++;
               }
               if(_loc6_ != -1)
               {
                  break;
               }
               _loc2_--;
            }
         }
         if(_loc5_ != -1)
         {
            _loc3_ = int(param1.height - 1);
            while(_loc3_ >= 0)
            {
               _loc2_ = _loc4_;
               while(_loc2_ <= _loc6_)
               {
                  if(param1.getPixel32(_loc2_,_loc3_) >> 24 > 20 || param1.getPixel32(_loc2_,_loc3_) >> 24 == -1)
                  {
                     _loc7_ = _loc3_;
                     break;
                  }
                  _loc2_++;
               }
               if(_loc7_ != -1)
               {
                  break;
               }
               _loc3_--;
            }
         }
         if(_loc4_ == -1 && _loc5_ == -1 && _loc6_ == -1 && _loc7_ == -1)
         {
            _loc4_ = 0;
            _loc5_ = 0;
            _loc6_ = 0;
            _loc7_ = 0;
         }
         cropX = _loc4_;
         cropY = _loc5_;
         _loc8_ = Math.ceil(_loc6_ - _loc4_ + 1);
         _loc9_ = Math.ceil(_loc7_ - _loc5_ + 1);
         _loc10_ = new Matrix();
         _loc11_ = new BitmapData(_loc8_,_loc9_,true,0);
         _loc10_.translate(-_loc4_,-_loc5_);
         _loc11_.draw(param1,_loc10_,null,null,new Rectangle(0,0,_loc8_,_loc9_),true);
         return _loc11_;
      }
      
      public static function LoadGlobalDat() : void
      {
         // method body index: 232 method index: 232
         var _loc1_:String = null;
         var _loc2_:URLStream = null;
         var _loc3_:URLRequest = null;
         _loc1_ = "DataFiles/global.dat";
         Global.startLoadTime[_loc1_] = getTimer();
         if(Global.reloadTrial[_loc1_] == null)
         {
            Global.reloadTrial[_loc1_] = 0;
         }
         else
         {
            ++Global.reloadTrial[_loc1_];
         }
         globalDatLoading = true;
         _loc2_ = new URLStream();
         _loc2_.removeEventListener(Event.COMPLETE,LoadGlobalDatCompleteHandler);
         _loc2_.addEventListener(Event.COMPLETE,LoadGlobalDatCompleteHandler);
         _loc3_ = new URLRequest(_loc1_);
         _loc2_.load(_loc3_);
      }
      
      private static function LoadGlobalDatCompleteHandler(param1:Event) : void
      {
         // method body index: 233 method index: 233
         var _loc2_:ByteArray = null;
         _loc2_ = param1.target.readObject() as ByteArray;
         _loc2_.uncompress();
         LoadGlobalDatFromBytes(_loc2_);
         globalDatLoading = false;
         globalDatLoaded = true;
      }
      
      public static function LoadGlobalDatFromCompressedBytes(param1:ByteArray) : void
      {
         // method body index: 234 method index: 234
         var _loc2_:ByteArray = null;
         _loc2_ = param1.readObject() as ByteArray;
         _loc2_.uncompress();
         LoadGlobalDatFromBytes(_loc2_);
         globalDatLoading = false;
         globalDatLoaded = true;
      }
      
      public static function GenerateIteHash() : void
      {
         // method body index: 235 method index: 235
         var _loc1_:Spt = null;
         var _loc2_:int = 0;
         var _loc3_:ActionGroup = null;
         _loc1_ = sptHash["item"];
         if(_loc1_ != null)
         {
            iteHash = new Array();
            _loc2_ = 0;
            while(_loc2_ < _loc1_.actionGroup.length)
            {
               _loc3_ = _loc1_.actionGroup[_loc2_] as ActionGroup;
               iteHash[_loc3_.name] = _loc3_.index;
               _loc2_++;
            }
         }
      }
      
      public static function GenerateAttackHash() : void
      {
         // method body index: 236 method index: 236
         var _loc1_:int = 0;
         var _loc2_:Attack = null;
         attackHash = new Array();
         _loc1_ = 0;
         while(_loc1_ < attack.length)
         {
            _loc2_ = attack[_loc1_] as Attack;
            if(_loc2_.name != null && _loc2_.name != "")
            {
               attackHash[_loc2_.name] = _loc1_;
               _loc2_.i = _loc1_;
            }
            _loc1_++;
         }
         if(attackHash["_canBePicked"] != null)
         {
            atk_canBePicked = attackHash["_canBePicked"];
         }
         else
         {
            atk_canBePicked = -1;
            trace(" Warning! attackHash _canBePicked not found!");
         }
         if(attackHash["_catcheeThrown"] != null)
         {
            atk_catcheeThrown = attackHash["_catcheeThrown"];
         }
         else
         {
            atk_catcheeThrown = -1;
            trace(" Warning! attackHash _catcheeThrown not found!");
         }
         if(attackHash["_catch"] != null)
         {
            atk_catch = attackHash["_catch"];
         }
         else
         {
            atk_catch = -1;
            trace(" Warning! attackHash _catch not found!");
         }
         if(attackHash["_ride"] != null)
         {
            atk_ride = attackHash["_ride"];
         }
         else
         {
            atk_ride = -1;
            trace(" Warning! attackHash _ride not found!");
         }
         if(attackHash["_pick"] != null)
         {
            atk_pick = attackHash["_pick"];
         }
         else
         {
            atk_pick = -1;
            trace(" Warning! attackHash _pick not found!");
         }
         if(attackHash["_canBeStanded"] != null)
         {
            atk_canBeStanded = attackHash["_canBeStanded"];
         }
         else
         {
            atk_canBeStanded = -1;
            trace(" Warning! attackHash _canBeStanded not found!");
         }
         if(attackHash["_burnOther"] != null)
         {
            atk_burnOther = attackHash["_burnOther"];
         }
         else
         {
            atk_burnOther = -1;
            trace(" Warning! attackHash _burnOther not found!");
         }
         if(attackHash["_shockOther"] != null)
         {
            atk_shockOther = attackHash["_shockOther"];
         }
         else
         {
            atk_shockOther = -1;
            trace(" Warning! attackHash _shockOther not found!");
         }
      }
      
      public static function GeneratePtHash() : void
      {
         // method body index: 237 method index: 237
         var _loc1_:int = 0;
         var _loc2_:PtWithName = null;
         ptHash = new Array();
         _loc1_ = 0;
         while(_loc1_ < pt.length)
         {
            _loc2_ = pt[_loc1_] as PtWithName;
            if(_loc2_.name != null && _loc2_.name != "")
            {
               ptHash[_loc2_.name] = _loc1_;
               _loc2_.i = _loc1_;
            }
            _loc1_++;
         }
      }
      
      private static function LoadGlobalDatFromBytes(param1:ByteArray) : void
      {
         // method body index: 238 method index: 238
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Attack = null;
         var _loc7_:PtWithName = null;
         _loc2_ = param1.readUTF();
         if(_loc2_ != "gdat")
         {
            throw new Error("Invalid dat file.");
         }
         AMF_util.RegisterClassAlias(Attack);
         AMF_util.RegisterClassAlias(PtWithName);
         _loc5_ = param1.readInt();
         attack = new Array();
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc6_ = AMF_util.AMFbytesToObject(param1.readObject() as ByteArray,Attack) as Attack;
            attack.push(_loc6_);
            _loc3_++;
         }
         GenerateAttackHash();
         _loc5_ = param1.readInt();
         pt = new Array();
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc7_ = AMF_util.AMFbytesToObject(param1.readObject() as ByteArray,PtWithName) as PtWithName;
            pt.push(_loc7_);
            _loc3_++;
         }
         GeneratePtHash();
      }
      
      public static function SaveGlobalDat() : void
      {
         // method body index: 239 method index: 239
         var _loc1_:File = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ByteArray = null;
         var _loc5_:FileStream = null;
         var _loc6_:Attack = null;
         var _loc7_:PtWithName = null;
         AMF_util.RegisterClassAlias(Attack);
         AMF_util.RegisterClassAlias(PtWithName);
         _loc1_ = new File(File.applicationDirectory.nativePath + "/global.dat");
         _loc4_ = new ByteArray();
         _loc4_.writeUTF("gdat");
         if(attack == null)
         {
            _loc4_.writeInt(0);
         }
         else
         {
            _loc4_.writeInt(attack.length);
         }
         _loc2_ = 0;
         while(_loc2_ < attack.length)
         {
            _loc6_ = attack[_loc2_] as Attack;
            _loc4_.writeObject(AMF_util.ObjectToAMFbytes(_loc6_,Attack));
            _loc2_++;
         }
         if(pt == null)
         {
            _loc4_.writeInt(0);
         }
         else
         {
            _loc4_.writeInt(pt.length);
         }
         _loc2_ = 0;
         while(_loc2_ < pt.length)
         {
            _loc7_ = pt[_loc2_] as PtWithName;
            _loc4_.writeObject(AMF_util.ObjectToAMFbytes(_loc7_,PtWithName));
            _loc2_++;
         }
         _loc4_.compress();
         _loc5_ = new FileStream();
         _loc5_.open(_loc1_,FileMode.WRITE);
         _loc5_.writeObject(_loc4_);
         _loc5_.close();
      }
      
      public static function goURL(param1:String, param2:String = "_blank", param3:int = 0, param4:int = 700) : void
      {
         // method body index: 240 method index: 240
      }
      
      public static function ResetPlayerNames() : void
      {
         // method body index: 241 method index: 241
         var _loc1_:SharedObject = null;
         try
         {
            _loc1_ = SharedObject.getLocal("heroFighterX","/");
            if(Global.connecting)
            {
               _loc1_.data.names = [_loc1_.data.computerName + " P1",_loc1_.data.computerName + " P2",_loc1_.data.computerName + " P3"];
            }
            else
            {
               _loc1_.data.names = ["Player 1","Player 2","Player 3"];
            }
            CopyNames(_loc1_.data.names);
            _loc1_.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      public static function SaveNetworkSetting() : void
      {
         // method body index: 242 method index: 242
         var _loc1_:SharedObject = null;
         try
         {
            _loc1_ = SharedObject.getLocal("heroFighterX","/");
            if(_loc1_.data.names[0] == "Player 1" || _loc1_.data.names[0] == _loc1_.data.computerName + " P1")
            {
               SetPlayerName(0,computerName + " P1");
            }
            if(_loc1_.data.names[1] == "Player 2" || _loc1_.data.names[1] == _loc1_.data.computerName + " P2")
            {
               SetPlayerName(1,computerName + " P2");
            }
            if(_loc1_.data.names[2] == "Player 3" || _loc1_.data.names[2] == _loc1_.data.computerName + " P3")
            {
               SetPlayerName(2,computerName + " P3");
            }
            _loc1_.data.computerName = computerName;
            _loc1_.data.location = location;
            _loc1_.data.connectionMethod = connectionMethod;
            _loc1_.data.roomIP = roomIP;
            _loc1_.data.roomPort = roomPort;
            _loc1_.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      public static function CreateClientList() : void
      {
         // method body index: 243 method index: 243
         var _loc1_:int = 0;
         if(Global.client.length == 0)
         {
            _loc1_ = 0;
            while(_loc1_ < 4)
            {
               Global.client.push(new Client("",false,"","","",false,false,"",0,"",-1));
               _loc1_++;
            }
         }
      }
      
      public static function CreateManList() : void
      {
         // method body index: 244 method index: 244
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         Global.manlist = [];
         _loc3_ = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               Global.manlist.push(new ManList(_loc3_,_loc2_,_loc1_,_loc2_,"random",true,false));
               _loc3_++;
               _loc1_++;
            }
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            Global.manlist.push(new ManList(_loc3_,-1,-1,3,"random",true,false));
            _loc3_++;
            _loc1_++;
         }
      }
      
      public static function NotConnectVariablesInit() : void
      {
         // method body index: 245 method index: 245
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SharedObject = null;
         try
         {
            _loc4_ = SharedObject.getLocal("heroFighterX","/");
            if(_loc4_.data.names[0] == _loc4_.data.computerName + " P1")
            {
               SetPlayerName(0,"Player 1");
            }
            if(_loc4_.data.names[1] == _loc4_.data.computerName + " P2")
            {
               SetPlayerName(1,"Player 2");
            }
            if(_loc4_.data.names[2] == _loc4_.data.computerName + " P3")
            {
               SetPlayerName(2,"Player 3");
            }
         }
         catch(error:Error)
         {
         }
         Global.ssf = -1;
         Global.connectionRequested = false;
         Global.connecting = false;
         Global.serverSomeonePause = false;
         Global.latency = 0;
         Global.cid = 0;
         _loc1_ = 0;
         while(_loc1_ < Global.client.length)
         {
            (Global.client[_loc1_] as Client).ClearAll();
            _loc1_++;
         }
         (Global.client[Global.cid] as Client).online = true;
         (Global.client[Global.cid] as Client).p[0] = Global.playerNames[0];
         (Global.client[Global.cid] as Client).p[1] = Global.playerNames[1];
         (Global.client[Global.cid] as Client).p[2] = Global.playerNames[2];
         _loc3_ = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               (Global.manlist[_loc2_ * 3 + _loc1_] as ManList).Init(_loc3_,_loc2_,_loc1_,_loc2_,"random",true,false,1,-1);
               _loc3_++;
               _loc1_++;
            }
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            (Global.manlist[12 + _loc1_] as ManList).Init(_loc3_,-1,-1,3,"random",true,false,1,-1);
            _loc3_++;
            _loc1_++;
         }
         (Global.manlist[Global.cid * 3 + 0] as ManList).name = Global.playerNames[0];
         (Global.manlist[Global.cid * 3 + 1] as ManList).name = Global.playerNames[1];
         (Global.manlist[Global.cid * 3 + 2] as ManList).name = Global.playerNames[2];
         Global.manlistNumChanged = true;
         Global.storyChosen_i = 0;
      }
      
      public static function SetManlistNameAccordingToClient() : void
      {
         // method body index: 246 method index: 246
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               (Global.manlist[_loc2_ * 3 + _loc1_] as ManList).name = (Global.client[_loc2_] as Client).p[_loc1_];
               _loc1_++;
            }
            _loc2_++;
         }
      }
      
      public static function GetWord(param1:String) : String
      {
         // method body index: 247 method index: 247
         if(langWords[param1] != null && langWords[param1][Global.lang] != null)
         {
            return langWords[param1][Global.lang];
         }
         return null;
      }
      
      public static function GetWordEn(param1:String) : String
      {
         // method body index: 248 method index: 248
         if(langWords[param1] != null && langWords[param1]["en"] != null)
         {
            return langWords[param1]["en"];
         }
         return null;
      }
      
      public static function GetWordSN(param1:String) : String
      {
         // method body index: 249 method index: 249
         if(param1.length > 2 && param1.substring(0,2) == "z_")
         {
            return langWords[param1][Global.lang];
         }
         if(langWords[param1 + "_s"] != null && langWords[param1 + "_s"]["en"] != null)
         {
            return langWords[param1 + "_s"]["en"];
         }
         if(langWords[param1] != null && langWords[param1]["en"] != null)
         {
            return langWords[param1]["en"];
         }
         return null;
      }
      
      public static function SortOnIz(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 250 method index: 250
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as Obj).iz + (param1[Math.round((param2 + param3) * 0.5)] as Obj).psz;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as Obj).iz + (param1[_loc4_] as Obj).psz < _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as Obj).iz + (param1[_loc5_] as Obj).psz > _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tO = param1[_loc4_] as Obj;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tO;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            SortOnIz(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            SortOnIz(param1,_loc4_,param3);
         }
      }
      
      public static function SortOnDramaIdDesc(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 251 method index: 251
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:String = null;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as Obj).dramaId;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as Obj).dramaId > _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as Obj).dramaId < _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tO = param1[_loc4_] as Obj;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tO;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            SortOnDramaIdDesc(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            SortOnDramaIdDesc(param1,_loc4_,param3);
         }
      }
      
      public static function SortOnIzDesc(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 252 method index: 252
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as Obj).iz + (param1[Math.round((param2 + param3) * 0.5)] as Obj).psz;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as Obj).iz + (param1[_loc4_] as Obj).psz > _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as Obj).iz + (param1[_loc5_] as Obj).psz < _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tO = param1[_loc4_] as Obj;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tO;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            SortOnIzDesc(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            SortOnIzDesc(param1,_loc4_,param3);
         }
      }
      
      public static function SortOnBDesc(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 253 method index: 253
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as Obj).b;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as Obj).b > _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as Obj).b < _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tO = param1[_loc4_] as Obj;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tO;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            SortOnBDesc(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            SortOnBDesc(param1,_loc4_,param3);
         }
      }
      
      public static function ObsSortOnXDesc(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 254 method index: 254
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as Bg_obs).x;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as Bg_obs).x > _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as Bg_obs).x < _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tObs = param1[_loc4_] as Bg_obs;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tObs;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            ObsSortOnXDesc(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            ObsSortOnXDesc(param1,_loc4_,param3);
         }
      }
      
      public static function AInfoSortOnX1(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 255 method index: 255
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as AttackingInfo).x1;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as AttackingInfo).x1 < _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as AttackingInfo).x1 > _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tAinfo = param1[_loc4_] as AttackingInfo;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tAinfo;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            AInfoSortOnX1(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            AInfoSortOnX1(param1,_loc4_,param3);
         }
      }
      
      public static function AInfoSortOnX2Desc(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 256 method index: 256
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = (param1[Math.round((param2 + param3) * 0.5)] as AttackingInfo).x2;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as AttackingInfo).x2 > _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as AttackingInfo).x2 < _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tAinfo = param1[_loc4_] as AttackingInfo;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tAinfo;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            AInfoSortOnX2Desc(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            AInfoSortOnX2Desc(param1,_loc4_,param3);
         }
      }
      
      public static function SortIntegerArray(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 257 method index: 257
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = param1[Math.round((param2 + param3) * 0.5)] as int;
         while(_loc4_ <= _loc5_)
         {
            while(param1[_loc4_] as int < _loc6_)
            {
               _loc4_++;
            }
            while(param1[_loc5_] as int > _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tempi = param1[_loc4_] as int;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tempi;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            SortIntegerArray(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            SortIntegerArray(param1,_loc4_,param3);
         }
      }
      
      public static function SortIntegerArrayDesc(param1:Array, param2:int, param3:int) : void
      {
         // method body index: 258 method index: 258
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = param2;
         _loc5_ = param3;
         _loc6_ = param1[Math.round((param2 + param3) * 0.5)] as int;
         while(_loc4_ <= _loc5_)
         {
            while(param1[_loc4_] as int > _loc6_)
            {
               _loc4_++;
            }
            while(param1[_loc5_] as int < _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               tempi = param1[_loc4_] as int;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = tempi;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            SortIntegerArrayDesc(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            SortIntegerArrayDesc(param1,_loc4_,param3);
         }
      }
      
      public static function RemoveItemsFromArray(param1:Array, param2:Array) : Array
      {
         // method body index: 259 method index: 259
         var _loc3_:Array = null;
         var _loc4_:* = 0;
         _loc3_ = [];
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_.push(param2[_loc4_]);
            _loc4_++;
         }
         if(_loc3_.length > 1)
         {
            Global.SortIntegerArray(_loc3_,0,_loc3_.length - 1);
         }
         _loc4_ = int(_loc3_.length - 1);
         while(_loc4_ >= 0)
         {
            param1.splice(_loc3_[_loc4_],1);
            _loc4_--;
         }
         return param1;
      }
      
      public static function StopMusic() : void
      {
         // method body index: 260 method index: 260
         if(musicC != null)
         {
            musicC.stop();
            musicC = null;
         }
      }
      
      public static function PlayMusic(param1:String) : void
      {
         // method body index: 261 method index: 261
         StopMusic();
         if(param1 == "off")
         {
            return;
         }
         Global.music = param1;
         Global.musicSoundObj = Global.bgm[param1] as Sound;
         if(Global.musicSoundObj == null)
         {
            trace("Error!  344349 bgm " + param1 + " not loaded..");
         }
         else
         {
            Global.musicT = new SoundTransform(Global.musicVol,0);
            Global.musicC = Global.musicSoundObj.play(0,99999,Global.musicT);
         }
      }
      
      public static function SetResHigh() : void
      {
         // method body index: 262 method index: 262
         Global.halfres = false;
      }
      
      public static function SetResLow() : void
      {
         // method body index: 263 method index: 263
         Global.halfres = true;
      }
      
      public static function CleanBackgroundCache() : void
      {
         // method body index: 264 method index: 264
         var _loc1_:Bg = null;
         var _loc2_:String = null;
         for(_loc2_ in Global.bg)
         {
            _loc1_ = Global.bg[_loc2_] as Bg;
            _loc1_.CleanCache();
         }
         for(_loc2_ in bitmapData)
         {
            if(bitmapData[_loc2_] != null && (_loc2_.length > 6 && _loc2_.substr(0,6) == "png_bg") && (_loc2_.length < 14 || _loc2_.substr(0,14) != "png_bg/torch/f"))
            {
               bitmapData[_loc2_] = null;
               delete startLoadTime[_loc2_];
               delete bitmapData[_loc2_];
            }
         }
      }
      
      public static function PremiumLink(param1:String) : String
      {
         // method body index: 265 method index: 265
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         if(!Global.logged_in || Global.trial)
         {
            return "";
         }
         _loc2_ = Math.floor(Math.random() * 9999);
         _loc3_ = Global.ac_id * 3 + 297 + Math.floor(_loc2_ / 5);
         _loc4_ = Global.ac_id % 300 * 71 + Global.ac_id % 181;
         _loc5_ = Global.ac_id % 100 * 47 + Global.ac_id % 269;
         _loc6_ = encodeURIComponent(Global.ac_email);
         return "http://s.herofighter.com/premium?l=" + param1 + "&check=" + _loc2_ + "&session=" + _loc3_ + "&pid=" + _loc4_ + "&t=" + _loc5_ + "&em=" + _loc6_;
      }
      
      public static function SeeIfNeedToLoadSpt(param1:String) : void
      {
         // method body index: 266 method index: 266
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         var _loc4_:Spt = null;
         var _loc5_:ManList = null;
         var _loc6_:String = null;
         if(Global.sptHash[param1] as Spt != null)
         {
            return;
         }
         _loc6_ = ".spt0";
         _loc6_ = ".spt";
         if(Global.spt_is_being_loaded[param1] == true)
         {
            return;
         }
         _loc3_ = false;
         _loc2_ = 0;
         while(_loc2_ < Global.sptFiles.length)
         {
            if(Global.sptFiles[_loc2_] == "spt_data/" + param1 + _loc6_)
            {
               _loc3_ = true;
               break;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < Global.loadingSptFiles.length)
         {
            if(Global.loadingSptFiles[_loc2_] == "spt_data/" + param1 + _loc6_)
            {
               _loc3_ = true;
               break;
            }
            _loc2_++;
         }
         if(!_loc3_)
         {
            Global.loadingSptFiles.push("spt_data/" + param1 + _loc6_);
            Global.runtimeloading = true;
            Global.spt_is_being_loaded[param1] = true;
         }
      }
      
      public static function GenNewID_64() : String
      {
         // method body index: 267 method index: 267
         var _loc1_:int = 0;
         var _loc2_:String = null;
         _loc2_ = "";
         _loc2_ = "" + (1 + Math.floor(Math.random() * 8));
         _loc1_ = 0;
         while(_loc1_ < 18)
         {
            _loc2_ += Math.floor(Math.random() * 10);
            _loc1_++;
         }
         return _loc2_;
      }
      
      public static function StartTest() : void
      {
         // method body index: 268 method index: 268
         testing = true;
      }
      
      public static function Testing() : void
      {
         // method body index: 269 method index: 269
         testing = false;
      }
      
      public static function clone(param1:Object) : *
      {
         // method body index: 270 method index: 270
         var _loc2_:ByteArray = null;
         _loc2_ = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public static function AddPrepareSptAndBgToLoadForStory() : void
      {
         // method body index: 271 method index: 271
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:StoryBar = null;
         var _loc5_:StoryObj = null;
         var _loc6_:StoryDrama = null;
         var _loc7_:DramaObj = null;
         _loc1_ = 0;
         while(_loc1_ < Global.storyChosen.bar.length)
         {
            _loc4_ = Global.storyChosen.bar[_loc1_] as StoryBar;
            if(_loc4_ != null)
            {
               if(_loc4_.bg != null && bgToLoad_hash[_loc4_.bg.bgId] == null)
               {
                  bgToLoad.push(_loc4_.bg.bgId);
                  bgToLoad_hash[_loc4_.bg.bgId] = true;
               }
               if(_loc4_.obj != null)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc4_.obj.length)
                  {
                     _loc5_ = _loc4_.obj[_loc2_] as StoryObj;
                     _loc3_ = 0;
                     while(_loc3_ < _loc5_.id.length)
                     {
                        SptFilesToLoad_push(_loc5_.id[_loc3_]);
                        _loc3_++;
                     }
                     _loc2_++;
                  }
               }
               if(_loc4_.drama != null && _loc4_.drama.o != null)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc4_.drama.o.length)
                  {
                     _loc7_ = _loc4_.drama.o[_loc2_] as DramaObj;
                     if(!(_loc7_.s == "" || _loc7_.s == null))
                     {
                        SptFilesToLoad_push(_loc7_.s);
                     }
                     _loc2_++;
                  }
               }
            }
            _loc1_++;
         }
      }
      
      public static function SptFilesToLoad_push(param1:String) : void
      {
         // method body index: 272 method index: 272
         if(sptFilesToLoad_hash[param1] == null)
         {
            param1 = "spt_data/" + param1 + exte;
            sptFilesToLoad.push(param1);
            sptFilesToLoad_hash[param1] = true;
         }
      }
      
      public static function SptFilesToLoad_push_with_app_check(param1:String) : void
      {
         // method body index: 273 method index: 273
         if(param1.length > 4 && param1.substring(param1.length - 3,param1.length - 1) == "__")
         {
            param1 = param1.substring(0,param1.length - 3);
         }
         SptFilesToLoad_push(param1);
      }
      
      public static function GenSptFilesToLoad_hash() : void
      {
         // method body index: 274 method index: 274
      }
      
      public static function StartLoad() : void
      {
         // method body index: 275 method index: 275
         var _loc1_:Bg_region = null;
         var _loc2_:SharedObject = null;
         CleanBackgroundCache();
         loadpercent = 0;
         demandLmiLoaded = false;
         demandSptLoaded = false;
         demandBmpLoaded = false;
         loading = true;
         itemAgToLoad = [];
         itemFrameToLoad = [];
         bmpFilesToLoad = [];
         lmiFilesToLoad = ["lmi_data/item.lmi","lmi_data/bg.lmi"];
         bgToLoad_hash = [];
         bgToLoad = clone(Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][7]);
         i = 0;
         while(i < bgToLoad.length)
         {
            bgToLoad_hash[bgToLoad[i] as String] = true;
            ++i;
         }
         sptFilesToLoad_hash = [];
         i = 0;
         while(i < Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5].length)
         {
            SptFilesToLoad_push_with_app_check(Global.stage_setting[Global.playing_act][Global.playing_mode][Global.playing_round][5][i]);
            ++i;
         }
         i = 0;
         while(i < gamesetup_hero.length)
         {
            SptFilesToLoad_push_with_app_check(gamesetup_hero[i]);
            ++i;
         }
         SptFilesToLoad_push("global");
         SptFilesToLoad_push("item");
         SptFilesToLoad_push("horse");
         SptFilesToLoad_push("horse_monster");
         SptFilesToLoad_push("horse_triceratops");
         if(Global.playing_mode == C.mode_battle)
         {
            SptFilesToLoad_push("z_villager01");
            SptFilesToLoad_push("z_woman01");
            SptFilesToLoad_push("z_dagger01");
            SptFilesToLoad_push("z_bandit01");
            SptFilesToLoad_push("z_cavalry01");
            SptFilesToLoad_push("z_infantry01");
            SptFilesToLoad_push("z_archer01");
            SptFilesToLoad_push("z_wrestler");
            SptFilesToLoad_push("z_sorcerer01");
            SptFilesToLoad_push("z_sickle01");
            SptFilesToLoad_push("z_swordsman01");
            SptFilesToLoad_push("z_iceman");
            SptFilesToLoad_push("z_skull");
            SptFilesToLoad_push("z_axeman");
         }
         i = 0;
         while(i < story_gen_char.length)
         {
            SptFilesToLoad_push_with_app_check(story_gen_char[i]);
            ++i;
         }
         if(World.region == null)
         {
            CountTimeStart("worldregion");
            _loc1_ = new Bg_region();
            _loc1_.x = -9999;
            _loc1_.z = -9999;
            _loc1_.w = 999999;
            _loc1_.h = 999999;
            _loc1_.x2 = 999999;
            _loc1_.z2 = 999999;
            _loc1_.near = [true,false,false,false,false,false,false,false,false,false,false,false];
            _loc1_.to1 = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
            _loc1_.to2 = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
            World.region = [_loc1_];
            Obj.region = World.region;
            CountTimeEnd("worldregion");
         }
         InitKeys();
         CreateManList();
         if(Global.client.length == 0)
         {
            CountTimeStart("playernames");
            CreateClientList();
            try
            {
               _loc2_ = SharedObject.getLocal("heroFighterX","/");
               if(_loc2_.data.names == undefined)
               {
                  ResetPlayerNames();
               }
               else
               {
                  CopyNames(_loc2_.data.names);
                  _loc2_.flush();
               }
            }
            catch(error:Error)
            {
            }
            try
            {
               _loc2_ = SharedObject.getLocal("heroFighterX","/");
               computerName = _loc2_.data.computerName;
               location = _loc2_.data.location;
               connectionMethod = _loc2_.data.connectionMethod;
               roomIP = _loc2_.data.roomIP;
               roomPort = _loc2_.data.roomPort;
               roomIP_toConnect = _loc2_.data.roomIP;
               roomPort_toConnect = _loc2_.data.roomPort;
            }
            catch(error:Error)
            {
            }
            if(computerName == undefined)
            {
               computerName = "";
            }
            if(location == undefined)
            {
               location = "00";
            }
            if(connectionMethod == undefined)
            {
               connectionMethod = 0;
            }
            if(roomIP == undefined)
            {
               roomIP = "";
            }
            if(roomPort == undefined || roomPort == 0)
            {
               roomPort = 8888;
            }
            try
            {
               _loc2_ = SharedObject.getLocal("heroFighterX","/");
               _loc2_.data.computerName = computerName;
               _loc2_.data.location = location;
               _loc2_.data.connectionMethod = connectionMethod;
               _loc2_.data.roomIP = roomIP;
               _loc2_.data.roomPort = roomPort;
               _loc2_.flush();
            }
            catch(error:Error)
            {
            }
            NotConnectVariablesInit();
            CountTimeEnd("playernames");
         }
      }
      
      public static function Loading() : void
      {
         // method body index: 276 method index: 276
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc11_:Boolean = false;
         var _loc12_:String = null;
         var _loc13_:Frame = null;
         var _loc14_:Pt = null;
         var _loc15_:Spt = null;
         var _loc16_:ActionGroup = null;
         var _loc17_:ActionGroup = null;
         var _loc18_:Action = null;
         var _loc19_:Spt = null;
         var _loc20_:String = null;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:Boolean = false;
         var _loc25_:Bg = null;
         var _loc26_:Bg_layer = null;
         var _loc27_:Bg_workspacePic = null;
         var _loc28_:BitmapData = null;
         var _loc29_:Number = NaN;
         var _loc30_:Bg_workspace = null;
         var _loc31_:Bg = null;
         var _loc32_:Bg_workspace = null;
         var _loc33_:Bg_workspacePic = null;
         var _loc34_:Array = null;
         var _loc35_:int = 0;
         var _loc36_:int = 0;
         var _loc37_:LZ = null;
         var _loc38_:SpriteLimb = null;
         var _loc39_:LimbPic = null;
         var _loc40_:Limb = null;
         var _loc41_:Array = null;
         var _loc42_:int = 0;
         var _loc43_:Matrix = null;
         if(r.length == 0)
         {
            randomseed1 = Math.random() * 10000;
            randomseed2 = Math.random() * 10000;
            GenerateRandomNumbers();
         }
         if(loading_take_rest > 0)
         {
            --loading_take_rest;
         }
         _loc6_ = false;
         _loc7_ = true;
         _loc8_ = 0;
         _loc9_ = 0;
         _loc12_ = "";
         _loc9_ = 0;
         _loc8_ = 0;
         if(!globalDatLoaded)
         {
            CountTimeStart("testLoad");
            CountTimeStart("globalDat");
            LoadGlobalDatFromCompressedBytes(new globalDat() as ByteArray);
            CountTimeEnd("globalDat");
            loading_take_rest = loading_take_rest0;
            loadpercent = 1;
            _loc7_ = false;
         }
         else if(!allBgiLoaded)
         {
            CountTimeStart("bgi");
            BgInfoFile.LoadFromCompressedBytes(new bg0Bgi() as ByteArray,"bgi_data/bg0.bgi");
            allBgiLoaded = true;
            CountTimeEnd("bgi");
            loading_take_rest = loading_take_rest0;
            loadpercent = 2;
            _loc7_ = false;
         }
         else if(!demandSptLoaded)
         {
            _loc7_ = true;
            _loc1_ = 0;
            for(; _loc1_ < sptFilesToLoad.length; _loc1_++)
            {
               _loc12_ = sptFilesToLoad[_loc1_];
               _loc9_++;
               if(spt[_loc12_] == null)
               {
                  _loc7_ = false;
                  _loc11_ = false;
                  if(Global.SptRefList[_loc12_] != null)
                  {
                     _loc10_ = Global.SptRefList[_loc12_] as Array;
                     _loc2_ = 0;
                     while(_loc2_ < _loc10_.length)
                     {
                        if(Global.sptHash[_loc10_[_loc2_]] == null)
                        {
                           _loc6_ = false;
                           _loc3_ = 0;
                           while(_loc3_ < sptFilesToLoad.length)
                           {
                              if(sptFilesToLoad[_loc3_] == "spt_data/" + _loc10_[_loc2_] + ".spt" || sptFilesToLoad[_loc3_] == "spt_data/" + _loc10_[_loc2_] + ".spt0")
                              {
                                 _loc6_ = true;
                                 break;
                              }
                              _loc3_++;
                           }
                           if(!_loc6_)
                           {
                              SptFilesToLoad_push(_loc10_[_loc2_]);
                           }
                           _loc11_ = true;
                           break;
                        }
                        _loc2_++;
                     }
                     if(_loc11_)
                     {
                        continue;
                     }
                  }
                  else
                  {
                     trace("WARNING!!! " + _loc12_ + " missing SptRefList[]!!!");
                  }
                  if(Global.sptFilesEmbedded[_loc12_] != null)
                  {
                     if(loading_take_rest == 0)
                     {
                        Spt.LoadFromCompressedBytes(new (Global.sptFilesEmbedded[_loc12_] as Class)() as ByteArray,_loc12_);
                        loading_take_rest = loading_take_rest0;
                     }
                  }
                  else if(Spt.loadingURL1 == null)
                  {
                     Spt.LoadFromURL1(_loc12_);
                  }
                  else if(Spt.loadingURL2 == null)
                  {
                     Spt.LoadFromURL2(_loc12_);
                  }
                  else if(Spt.loadingURL3 == null)
                  {
                     Spt.LoadFromURL3(_loc12_);
                  }
                  else if(Spt.loadingURL4 == null)
                  {
                     Spt.LoadFromURL4(_loc12_);
                  }
                  else
                  {
                     if(Spt.loadingURL5 != null)
                     {
                        continue;
                     }
                     Spt.LoadFromURL5(_loc12_);
                  }
               }
               else if(!(Global.spt[_loc12_] is Spt))
               {
                  _loc7_ = false;
                  _loc22_ = getTimer() - startLoadTime[_loc12_];
                  _loc23_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc12_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc22_ > _loc23_)
                  {
                     if(Spt.loadingURL1 == null)
                     {
                        Spt.LoadFromURL1(_loc12_);
                     }
                     else if(Spt.loadingURL2 == null)
                     {
                        Spt.LoadFromURL2(_loc12_);
                     }
                     else if(Spt.loadingURL3 == null)
                     {
                        Spt.LoadFromURL3(_loc12_);
                     }
                     else if(Spt.loadingURL4 == null)
                     {
                        Spt.LoadFromURL4(_loc12_);
                     }
                     else
                     {
                        if(Spt.loadingURL5 != null)
                        {
                           continue;
                        }
                        Spt.LoadFromURL5(_loc12_);
                     }
                  }
               }
               else
               {
                  _loc8_++;
               }
            }
            demandSptLoaded = _loc7_;
            if(demandSptLoaded)
            {
               CountTimeStart("afterSptLoaded");
               Spt.ULMall();
               GenerateIteHash();
               _loc15_ = Global.sptHash["item"];
               _loc24_ = false;
               for each(_loc12_ in sptFilesToLoad)
               {
                  _loc19_ = spt[_loc12_] as Spt;
                  if(_loc19_ == null)
                  {
                     trace("ERROR 234 spt is null path: " + _loc12_);
                  }
                  if(!(_loc19_.id == "model0" || _loc19_.id == "item"))
                  {
                     _loc1_ = 0;
                     while(_loc1_ < _loc19_.lmiFiles.length)
                     {
                        if(_loc19_.id != "model0")
                        {
                           _loc24_ = false;
                           _loc2_ = 0;
                           while(_loc2_ < lmiFilesToLoad.length)
                           {
                              if(lmiFilesToLoad[_loc2_] == _loc19_.lmiFiles[_loc1_])
                              {
                                 _loc24_ = true;
                                 break;
                              }
                              _loc2_++;
                           }
                           if(!_loc24_)
                           {
                              lmiFilesToLoad.push(_loc19_.lmiFiles[_loc1_]);
                           }
                        }
                        _loc1_++;
                     }
                     _loc1_ = 0;
                     while(_loc1_ < _loc19_.frame.length)
                     {
                        _loc13_ = _loc19_.frame[_loc1_] as Frame;
                        if(_loc13_.cre != null)
                        {
                           _loc2_ = 0;
                           while(_loc2_ < _loc13_.cre.length)
                           {
                              _loc14_ = _loc13_.cre[_loc2_] as Pt;
                              if(_loc14_.int2 != 4)
                              {
                                 _loc16_ = _loc15_.actionGroup[_loc14_.int1] as ActionGroup;
                                 if(itemAgToLoad[_loc16_.name] == null)
                                 {
                                    itemAgToLoad[_loc16_.name] = _loc14_.int1;
                                 }
                              }
                              _loc2_++;
                           }
                        }
                        _loc1_++;
                     }
                  }
               }
               for each(_loc12_ in bgToLoad)
               {
                  _loc25_ = Global.bg[_loc12_] as Bg;
                  _loc3_ = 0;
                  while(_loc3_ < _loc25_.group.length)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < (_loc25_.group[_loc3_] as Bg_layerGroup).layer.length)
                     {
                        _loc26_ = (_loc25_.group[_loc3_] as Bg_layerGroup).layer[_loc1_] as Bg_layer;
                        if(_loc26_.isItem)
                        {
                           if(itemAgToLoad[_loc26_.id] == null)
                           {
                              itemAgToLoad[_loc26_.id] = Global.iteHash[_loc26_.id];
                           }
                        }
                        _loc1_++;
                     }
                     _loc3_++;
                  }
                  _loc4_ = 0;
                  while(_loc4_ < _loc25_.workspace.length)
                  {
                     _loc30_ = _loc25_.workspace[_loc4_] as Bg_workspace;
                     _loc1_ = 0;
                     while(_loc1_ < _loc30_.pic.length)
                     {
                        _loc27_ = _loc30_.pic[_loc1_] as Bg_workspacePic;
                        if(_loc27_ != null)
                        {
                           if(_loc27_.bitmapPath == "" || _loc27_.bitmapPath == null)
                           {
                              if(_loc27_.pasteWS_bgId != "" && _loc27_.pasteWS_bgId != null)
                              {
                                 if(Global.bg[_loc27_.pasteWS_bgId] != null)
                                 {
                                    _loc31_ = Global.bg[_loc27_.pasteWS_bgId] as Bg;
                                    _loc32_ = null;
                                    _loc2_ = 0;
                                    while(_loc2_ < _loc31_.workspace.length)
                                    {
                                       if((_loc31_.workspace[_loc2_] as Bg_workspace).id == _loc27_.pasteWS_wsId)
                                       {
                                          _loc32_ = _loc31_.workspace[_loc2_] as Bg_workspace;
                                          break;
                                       }
                                       _loc2_++;
                                    }
                                    _loc5_ = 0;
                                    while(_loc5_ < _loc32_.pic.length)
                                    {
                                       _loc33_ = _loc32_.pic[_loc5_] as Bg_workspacePic;
                                       if(_loc33_ != null)
                                       {
                                          if(!(_loc33_.bitmapPath == "" || _loc33_.bitmapPath == null))
                                          {
                                             if(bmpFilesToLoad[_loc33_.bitmapPath] == null)
                                             {
                                                bmpFilesToLoad[_loc33_.bitmapPath] = _loc33_.bitmapPath;
                                                bmpFilesToLoad_for_bg[_loc33_.bitmapPath] = _loc33_.bitmapPath;
                                             }
                                          }
                                       }
                                       _loc5_++;
                                    }
                                 }
                              }
                           }
                           else if(bmpFilesToLoad[_loc27_.bitmapPath] == null)
                           {
                              bmpFilesToLoad[_loc27_.bitmapPath] = _loc27_.bitmapPath;
                              bmpFilesToLoad_for_bg[_loc27_.bitmapPath] = _loc27_.bitmapPath;
                           }
                        }
                        _loc1_++;
                     }
                     _loc4_++;
                  }
               }
               if(itemAgToLoad["fire_explode"] == null)
               {
                  itemAgToLoad["fire_explode"] = Global.iteHash["fire_explode"];
               }
               _loc5_ = 0;
               while(_loc5_ < 5)
               {
                  _loc34_ = clone(itemAgToLoad);
                  for each(_loc3_ in _loc34_)
                  {
                     _loc16_ = _loc15_.actionGroup[_loc3_] as ActionGroup;
                     _loc4_ = 0;
                     while(_loc4_ < _loc16_.action[0].length)
                     {
                        _loc18_ = _loc16_.action[0][_loc4_] as Action;
                        if(_loc18_ != null)
                        {
                           _loc1_ = _loc18_.frameIndex;
                           while(_loc1_ < _loc15_.frame.length)
                           {
                              _loc13_ = _loc15_.frame[_loc1_] as Frame;
                              if(_loc13_ == null)
                              {
                                 trace("WARNING f is null " + _loc1_);
                              }
                              if(itemFrameToLoad[_loc1_] == null)
                              {
                                 itemFrameToLoad[_loc1_] = _loc1_;
                              }
                              if(_loc13_ != null && _loc13_.cre != null)
                              {
                                 _loc2_ = 0;
                                 while(_loc2_ < _loc13_.cre.length)
                                 {
                                    _loc14_ = _loc13_.cre[_loc2_] as Pt;
                                    if(_loc14_.int2 != 4)
                                    {
                                       _loc17_ = _loc15_.actionGroup[_loc14_.int1] as ActionGroup;
                                       if(itemAgToLoad[_loc17_.name] == null)
                                       {
                                          itemAgToLoad[_loc17_.name] = _loc14_.int1;
                                       }
                                    }
                                    _loc2_++;
                                 }
                              }
                              if(_loc13_.last)
                              {
                                 break;
                              }
                              _loc1_++;
                           }
                        }
                        _loc4_++;
                     }
                  }
                  _loc5_++;
               }
               CountTimeEnd("afterSptLoaded");
            }
            loadpercent = _loc8_ / _loc9_ * 23 + 2;
            _loc7_ = false;
         }
         else if(!demandLmiLoaded)
         {
            _loc1_ = 0;
            for(; _loc1_ < lmiFilesToLoad.length; _loc1_++)
            {
               _loc12_ = lmiFilesToLoad[_loc1_];
               _loc9_++;
               if(limbInfoFile[_loc12_] == null)
               {
                  _loc7_ = false;
                  if(Global.lmiFilesEmbedded[_loc12_] != null)
                  {
                     if(loading_take_rest == 0)
                     {
                        LimbInfoFile.LoadFromCompressedBytes(new (Global.lmiFilesEmbedded[_loc12_] as Class)() as ByteArray,_loc12_);
                        loading_take_rest = loading_take_rest0;
                     }
                  }
                  else if(LimbInfoFile.loadingURL1 == null)
                  {
                     LimbInfoFile.LoadFromURL1(_loc12_);
                  }
                  else if(LimbInfoFile.loadingURL2 == null)
                  {
                     LimbInfoFile.LoadFromURL2(_loc12_);
                  }
                  else if(LimbInfoFile.loadingURL3 == null)
                  {
                     LimbInfoFile.LoadFromURL3(_loc12_);
                  }
                  else if(LimbInfoFile.loadingURL4 == null)
                  {
                     LimbInfoFile.LoadFromURL4(_loc12_);
                  }
                  else
                  {
                     if(LimbInfoFile.loadingURL5 != null)
                     {
                        continue;
                     }
                     LimbInfoFile.LoadFromURL5(_loc12_);
                  }
               }
               else if(!(limbInfoFile[_loc12_] is LimbInfoFile))
               {
                  _loc7_ = false;
                  _loc22_ = getTimer() - startLoadTime[_loc12_];
                  _loc23_ = reloadTimeSptLmi + reloadTimeSptLmiAdd * reloadTrial[_loc12_] + Math.random() * reloadTimeSptLmiAdd;
                  if(_loc22_ > _loc23_)
                  {
                     if(LimbInfoFile.loadingURL1 == null)
                     {
                        LimbInfoFile.LoadFromURL1(_loc12_);
                     }
                     else if(LimbInfoFile.loadingURL2 == null)
                     {
                        LimbInfoFile.LoadFromURL2(_loc12_);
                     }
                     else if(LimbInfoFile.loadingURL3 == null)
                     {
                        LimbInfoFile.LoadFromURL3(_loc12_);
                     }
                     else if(LimbInfoFile.loadingURL4 == null)
                     {
                        LimbInfoFile.LoadFromURL4(_loc12_);
                     }
                     else
                     {
                        if(LimbInfoFile.loadingURL5 != null)
                        {
                           continue;
                        }
                        LimbInfoFile.LoadFromURL5(_loc12_);
                     }
                  }
               }
               else
               {
                  _loc8_++;
               }
            }
            loadpercent = _loc8_ / _loc9_ * 45 + 25;
            demandLmiLoaded = _loc7_;
            if(demandLmiLoaded)
            {
               CountTimeStart("afterLmiLoaded");
               for each(_loc19_ in Global.spt)
               {
                  _loc19_.MatchSpriteLimb();
               }
               _loc15_ = Global.sptHash["item"];
               for each(_loc1_ in itemFrameToLoad)
               {
                  _loc13_ = _loc15_.frame[_loc1_] as Frame;
                  if(_loc13_.ref != null)
                  {
                     _loc13_ = _loc13_.ref;
                  }
                  _loc41_ = _loc13_.uz;
                  if(_loc41_ != null)
                  {
                     _loc2_ = 0;
                     while(_loc2_ < _loc41_.length)
                     {
                        _loc37_ = _loc41_[_loc2_] as LZ;
                        _loc35_ = _loc37_.i;
                        _loc38_ = _loc15_.spriteLimb[_loc35_] as SpriteLimb;
                        if(_loc38_ != null && _loc38_.limb != null)
                        {
                           _loc40_ = _loc38_.limb;
                           _loc42_ = _loc37_.p;
                           _loc39_ = _loc40_.limbPic[_loc42_] as LimbPic;
                           if(_loc39_ != null)
                           {
                              if(bmpFilesToLoad[_loc39_.filename] == null)
                              {
                                 bmpFilesToLoad[_loc39_.filename] = _loc39_.filename;
                              }
                           }
                        }
                        _loc2_++;
                     }
                  }
               }
               for each(_loc12_ in sptFilesToLoad)
               {
                  _loc19_ = spt[_loc12_] as Spt;
                  if(_loc19_ == null)
                  {
                     trace("ERROR 234 spt is null path: " + _loc12_);
                  }
                  if(!(_loc19_.id == "model0" || _loc19_.id == "item"))
                  {
                     _loc35_ = 0;
                     while(_loc35_ < _loc19_.spriteLimb.length)
                     {
                        _loc38_ = _loc19_.spriteLimb[_loc35_] as SpriteLimb;
                        if(_loc38_ != null && _loc38_.limb != null)
                        {
                           _loc40_ = _loc38_.limb;
                           _loc36_ = 0;
                           while(_loc36_ < _loc40_.limbPic.length)
                           {
                              _loc39_ = _loc40_.limbPic[_loc36_] as LimbPic;
                              if(!(_loc39_ == null || _loc39_.disabled))
                              {
                                 if(bmpFilesToLoad[_loc39_.filename] == null)
                                 {
                                    bmpFilesToLoad[_loc39_.filename] = _loc39_.filename;
                                    if(_loc19_ != Spt.globalSpt)
                                    {
                                       bmp_need_halved[_loc39_.filename] = true;
                                    }
                                 }
                              }
                              _loc36_++;
                           }
                           for(_loc20_ in _loc38_.limbs)
                           {
                              _loc40_ = _loc38_.limbs[_loc20_];
                              if(_loc40_ != null)
                              {
                                 _loc36_ = 0;
                                 while(_loc36_ < _loc40_.limbPic.length)
                                 {
                                    _loc39_ = _loc40_.limbPic[_loc36_] as LimbPic;
                                    if(!(_loc39_ == null || _loc39_.disabled))
                                    {
                                       if(bmpFilesToLoad[_loc39_.filename] == null)
                                       {
                                          bmpFilesToLoad[_loc39_.filename] = _loc39_.filename;
                                          if(_loc19_ != Spt.globalSpt)
                                          {
                                             bmp_need_halved[_loc39_.filename] = true;
                                          }
                                       }
                                    }
                                    _loc36_++;
                                 }
                              }
                           }
                        }
                        _loc35_++;
                     }
                  }
               }
               CountTimeEnd("afterLmiLoaded");
               CountTimeStart("demandBmpLoad");
            }
            _loc7_ = false;
         }
         else if(!demandBmpLoaded)
         {
            _loc1_ = 0;
            while(_loc1_ < 2)
            {
               if(_loc1_ == 0)
               {
                  _loc20_ = "png_global/shadow.png";
               }
               else
               {
                  _loc20_ = "png_global/shadowB.png";
               }
               if(bitmapData[_loc20_] == null)
               {
                  _loc7_ = false;
                  LoadBitmapData(_loc20_);
               }
               else if(!(bitmapData[_loc20_] is BitmapData))
               {
                  _loc7_ = false;
                  _loc22_ = getTimer() - startLoadTime[_loc20_];
                  _loc23_ = reloadTime + reloadTime * reloadTrial[_loc20_] + Math.random() * reloadTime;
                  if(_loc22_ > _loc23_)
                  {
                     LoadBitmapData(_loc20_);
                  }
               }
               _loc1_++;
            }
            for(_loc20_ in bmpFilesToLoad)
            {
               _loc9_++;
               if(bitmapData[_loc20_] == null || bitmapData[_loc20_] == true)
               {
                  _loc7_ = false;
                  if(++_loc21_ <= 30)
                  {
                     LoadBitmapData(_loc20_);
                  }
               }
               else if(!(bitmapData[_loc20_] is BitmapData))
               {
                  _loc7_ = false;
                  _loc22_ = getTimer() - startLoadTime[_loc20_];
                  _loc23_ = reloadTime + reloadTime * reloadTrial[_loc20_] + Math.random() * reloadTime;
                  if(_loc22_ > _loc23_)
                  {
                     if(++_loc21_ > 30)
                     {
                        continue;
                     }
                     LoadBitmapData(_loc20_);
                  }
               }
               else
               {
                  _loc8_++;
               }
            }
            loadpercent = _loc8_ / _loc9_ * 30 + 70;
            demandBmpLoaded = _loc7_;
            if(demandBmpLoaded)
            {
               if(shadowBm == null)
               {
                  shadowBm = bitmapData["png_global/shadow.png"];
                  shadowBmH = new BitmapData(shadowBm.width / 2,shadowBm.height / 2,true,0);
                  _loc43_ = new Matrix();
                  _loc43_.scale(0.5,0.5);
                  shadowBmH.draw(shadowBm,_loc43_,null,null,null,true);
               }
               if(shadowBmB == null)
               {
                  shadowBmB = bitmapData["png_global/shadowB.png"];
                  shadowBmBH = new BitmapData(shadowBmB.width / 2,shadowBmB.height / 2,true,0);
                  _loc43_ = new Matrix();
                  _loc43_.scale(0.5,0.5);
                  shadowBmBH.draw(shadowBmB,_loc43_,null,null,null,true);
               }
               CountTimeEnd("demandBmpLoad");
            }
         }
         if(_loc7_)
         {
            loading = false;
            CountTimeEnd("testLoad");
         }
      }
      
      public static function LevelAddForChar(param1:String) : int
      {
         // method body index: 277 method index: 277
         var _loc2_:String = null;
         _loc2_ = param1;
         var _loc3_:String = null;
         if(_loc2_.length > 4 && _loc2_.substring(_loc2_.length - 3,_loc2_.length) == "__3")
         {
            _loc2_ = _loc2_.substring(0,_loc2_.length - 3);
            _loc3_ = "d";
         }
         else if(_loc2_.length > 4 && _loc2_.substring(_loc2_.length - 3,_loc2_.length) == "__0")
         {
            _loc2_ = _loc2_.substring(0,_loc2_.length - 3);
            _loc3_ = "a";
         }
         else
         {
            _loc3_ = null;
         }
         return 0;
      }
      
      public static function LevelString(param1:int, param2:int, param3:int, param4:Boolean) : String
      {
         // method body index: 278 method index: 278
         if(param4)
         {
            return "" + Math.floor(GetStageLevel(param1,param2,param3) / 10) / 100 + " @" + Math.round(Global.lv_adjust * 100) / 100;
         }
         return "" + Math.floor(GetStageLevel(param1,param2,param3) / 1000);
      }
      
      public static function CharRelationSetup() : void
      {
         // method body index: 279 method index: 279
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         cr = [];
         _loc1_ = 0;
         while(_loc1_ < crt.length)
         {
            _loc3_ = crt[_loc1_][0];
            cr[_loc3_] = [];
            _loc2_ = 1;
            while(_loc2_ < crt[_loc1_].length)
            {
               cr[_loc3_][crt[_loc1_][_loc2_]] = true;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public static function LoadGameSaveData(param1:SharedObject) : void
      {
         // method body index: 280 method index: 280
         var _loc2_:Boolean = false;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc8_:String = null;
         _loc2_ = false;
         if(param1.data["full_version"] == undefined)
         {
            param1.data["full_version"] = full_version;
            _loc2_ = true;
         }
         else
         {
            full_version = param1.data["full_version"];
         }
         if(param1.data["training_date"] == undefined)
         {
            training_date = new Date(1980,0,1,0,0,0);
            param1.data["training_date"] = training_date;
            _loc2_ = true;
         }
         else
         {
            training_date = param1.data["training_date"];
         }
         if(param1.data["energy_date"] == undefined)
         {
            energy_date = new Date(1980,0,1,0,0,0);
            param1.data["energy_date"] = energy_date;
            _loc2_ = true;
         }
         else
         {
            energy_date = param1.data["energy_date"];
         }
         if(param1.data["next_ad_date"] == undefined)
         {
            next_ad_date = new Date();
            next_ad_date.seconds += 3600;
            param1.data["next_ad_date"] = next_ad_date;
            _loc2_ = true;
         }
         else
         {
            next_ad_date = param1.data["next_ad_date"];
         }
         if(param1.data["isAdmin"] == undefined)
         {
            isAdmin = false;
            param1.data["isAdmin"] = isAdmin;
            _loc2_ = true;
         }
         else
         {
            isAdmin = param1.data["isAdmin"];
         }
         if(param1.data["act_reached"] == undefined)
         {
            act_reached = 0;
            param1.data["act_reached"] = act_reached;
            _loc2_ = true;
         }
         else
         {
            act_reached = param1.data["act_reached"];
         }
         if(param1.data["op_key"] == undefined)
         {
            param1.data["op_key"] = op_key;
            _loc2_ = true;
         }
         else
         {
            op_key = param1.data["op_key"];
         }
         if(param1.data["saved_hold"] == undefined)
         {
            param1.data["saved_hold"] = saved_hold;
            _loc2_ = true;
         }
         else
         {
            saved_hold = param1.data["saved_hold"];
         }
         if(param1.data["need_hard_beat"] == undefined)
         {
            param1.data["need_hard_beat"] = need_hard_beat;
            _loc2_ = true;
         }
         else
         {
            need_hard_beat = param1.data["need_hard_beat"];
         }
         if(param1.data["player_id"] == undefined)
         {
            trace("generate player_id");
            player_id = GenNewID_64();
            param1.data["player_id"] = player_id;
            _loc2_ = true;
         }
         else
         {
            player_id = param1.data["player_id"];
         }
         _loc3_ = [];
         _loc4_ = [];
         if(param1.data["pow_c"] == undefined)
         {
            _loc3_[0] = 1000;
            _loc5_ = 1;
            while(_loc5_ < 100)
            {
               _loc3_[_loc5_] = 1;
               _loc5_++;
            }
            param1.data["pow_c"] = _loc3_;
            _loc2_ = true;
         }
         else
         {
            _loc3_ = param1.data["pow_c"];
         }
         var _loc7_:int = 0;
         for(_loc8_ in pow)
         {
            _loc6_ = pow[_loc8_];
            if(_loc6_.i != null && _loc3_[_loc6_.i - 1] != null)
            {
               _loc5_ = _loc6_.i - 1;
               if(_loc3_[_loc5_] > 0)
               {
                  _loc6_.c = _loc3_[_loc5_];
                  _loc6_.lv = Math.floor(_loc3_[_loc5_] / 1000);
                  _loc6_.lc = _loc6_.lv;
                  _loc6_.state = "a";
                  _loc6_.state = "a";
               }
               else
               {
                  _loc6_.c = 0;
                  _loc6_.lv = 0;
                  _loc6_.lc = lc_start;
                  _loc6_.state = "l";
               }
            }
         }
         CountHeroNo();
         if(param1.data["pow_lc"] == undefined)
         {
            _loc4_[0] = -1;
            _loc5_ = 1;
            while(_loc5_ < 100)
            {
               _loc4_[_loc5_] = 10;
               _loc5_++;
            }
            param1.data["pow_lc"] = _loc4_;
            _loc2_ = true;
         }
         else
         {
            _loc4_ = param1.data["pow_lc"];
         }
         trace("Global 0 pow_lc " + _loc4_);
         for(_loc8_ in pow)
         {
            _loc6_ = pow[_loc8_];
            if(_loc6_.i != null && _loc4_[_loc6_.i - 1] != null)
            {
               _loc5_ = _loc6_.i - 1;
               _loc6_.lc = _loc4_[_loc5_];
               if(!full_version && _loc6_.lc > 0 && _loc6_.c > _loc6_.lc * 1000)
               {
                  trace("Global pow_lc " + _loc8_ + " " + _loc6_.c + " " + _loc6_.lc);
                  _loc6_.c = _loc6_.lc * 1000;
               }
            }
         }
         if(param1.data["cards_num"] == undefined)
         {
            param1.data["cards_num"] = cards_num;
            _loc2_ = true;
         }
         else
         {
            cards_num = param1.data["cards_num"];
            if(cards_num != null && cards_num.length > 0)
            {
               temphack = false;
               _loc5_ = 0;
               while(_loc5_ < cards_num.length)
               {
                  if(cards_num[_loc5_] > 999)
                  {
                     temphack = true;
                     break;
                  }
                  _loc5_++;
               }
               if(temphack)
               {
                  _loc5_ = 0;
                  while(_loc5_ < cards_num.length)
                  {
                     cards_num[_loc5_] = 0;
                     _loc5_++;
                  }
                  param1.data["cards_num"] = cards_num;
                  _loc2_ = true;
               }
            }
         }
         if(param1.data["stages"] == undefined)
         {
            param1.data["stages"] = stages;
            _loc2_ = true;
         }
         else
         {
            stages = param1.data["stages"];
         }
         _loc5_ = 0;
         while(_loc5_ < stages.length && _loc5_ <= act_max)
         {
            trace("stages[" + _loc5_ + "]: " + stages[_loc5_]);
            _loc5_++;
         }
         if(param1.data["stage_lv"] == undefined)
         {
            param1.data["stage_lv"] = stage_lv;
            _loc2_ = true;
         }
         else
         {
            stage_lv = param1.data["stage_lv"];
         }
         _loc5_ = 0;
         while(_loc5_ < stage_lv.length)
         {
            trace("stage_lv[" + _loc5_ + "]: " + stage_lv[_loc5_]);
            _loc5_++;
         }
         if(param1.data["lv_adjust"] == undefined)
         {
            param1.data["lv_adjust"] = lv_adjust;
            _loc2_ = true;
         }
         else
         {
            lv_adjust = param1.data["lv_adjust"];
         }
         if(param1.data["lv_last_adjust"] == undefined)
         {
            param1.data["lv_last_adjust"] = lv_last_adjust;
            _loc2_ = true;
         }
         else
         {
            lv_last_adjust = param1.data["lv_last_adjust"];
         }
         if(param1.data["last_lv"] == undefined)
         {
            param1.data["last_lv"] = last_lv;
            _loc2_ = true;
         }
         else
         {
            last_lv = param1.data["last_lv"];
         }
         if(param1.data["crazy"] == undefined)
         {
            param1.data["crazy"] = crazy;
            _loc2_ = true;
         }
         else
         {
            crazy = param1.data["crazy"];
         }
         if(param1.data["invite_code"] == undefined)
         {
            param1.data["invite_code"] = invite_code;
            param1.flush();
         }
         else
         {
            invite_code = param1.data["invite_code"];
         }
         trace("invite_code: " + invite_code);
         if(param1.data["get_card_sequence"] == undefined)
         {
            GenFirstTimeCardSequence(param1);
         }
         else
         {
            get_card_sequence = param1.data["get_card_sequence"];
         }
         LoadEnergy();
         LoadGem();
         if(param1.data["by_code"] == undefined)
         {
            param1.data["by_code"] = by_code;
            _loc2_ = true;
         }
         else
         {
            by_code = param1.data["by_code"];
         }
         if(param1.data["total_min"] == undefined)
         {
            param1.data["total_min"] = total_min;
            _loc2_ = true;
         }
         else
         {
            total_min = param1.data["total_min"];
         }
         if(param1.data["total_day"] == undefined)
         {
            param1.data["total_day"] = total_day;
            _loc2_ = true;
         }
         else
         {
            total_day = param1.data["total_day"];
         }
         if(param1.data["total_training"] == undefined)
         {
            param1.data["total_training"] = total_training;
            _loc2_ = true;
         }
         else
         {
            total_training = param1.data["total_training"];
         }
         if(param1.data["total_win"] == undefined)
         {
            param1.data["total_win"] = total_win;
            _loc2_ = true;
         }
         else
         {
            total_win = param1.data["total_win"];
         }
         if(param1.data["total_lose"] == undefined)
         {
            param1.data["total_lose"] = total_lose;
            _loc2_ = true;
         }
         else
         {
            total_lose = param1.data["total_lose"];
         }
         if(param1.data["player_name"] == undefined)
         {
            param1.data["player_name"] = player_name;
            _loc2_ = true;
         }
         else
         {
            player_name = param1.data["player_name"];
         }
         if(param1.data["last_play_date"] == undefined)
         {
            last_play_date = new Date(1980,0,1,0,0,0);
            param1.data["last_play_date"] = last_play_date;
            _loc2_ = true;
         }
         else
         {
            last_play_date = param1.data["last_play_date"];
         }
         if(param1.data["name_changed"] == undefined)
         {
            param1.data["name_changed"] = name_changed;
            _loc2_ = true;
         }
         else
         {
            name_changed = param1.data["name_changed"];
         }
         if(param1.data["all_referral_u"] == undefined)
         {
            param1.data["all_referral_u"] = all_referral_u;
            _loc2_ = true;
         }
         else
         {
            all_referral_u = param1.data["all_referral_u"];
         }
         if(param1.data["gained_3_star_by_entercode"] == undefined)
         {
            param1.data["gained_3_star_by_entercode"] = gained_3_star_by_entercode;
            _loc2_ = true;
         }
         else
         {
            gained_3_star_by_entercode = param1.data["gained_3_star_by_entercode"];
         }
         if(param1.data["referral_num"] == undefined)
         {
            param1.data["referral_num"] = referral_num;
            _loc2_ = true;
         }
         else
         {
            referral_num = param1.data["referral_num"];
         }
         if(param1.data["referrals"] == undefined)
         {
            param1.data["referrals"] = referrals;
            _loc2_ = true;
         }
         else
         {
            referrals = param1.data["referrals"];
         }
         if(param1.data["update_u"] == undefined)
         {
            param1.data["update_u"] = update_u;
            _loc2_ = true;
         }
         else
         {
            update_u = param1.data["update_u"];
         }
         if(param1.data["intro_done"] == undefined)
         {
            param1.data["intro_done"] = intro_done;
            _loc2_ = true;
         }
         else
         {
            intro_done = param1.data["intro_done"];
         }
         if(param1.data["tutorial_done"] == undefined)
         {
            param1.data["tutorial_done"] = tutorial_done;
            _loc2_ = true;
         }
         else
         {
            tutorial_done = param1.data["tutorial_done"];
         }
         if(param1.data["mode_to_choose"] == undefined)
         {
            param1.data["mode_to_choose"] = mode_to_choose;
            _loc2_ = true;
         }
         else
         {
            mode_to_choose = param1.data["mode_to_choose"];
         }
         if(param1.data["stage_to_choose"] == undefined)
         {
            param1.data["stage_to_choose"] = stage_to_choose;
            _loc2_ = true;
         }
         else
         {
            stage_to_choose = param1.data["stage_to_choose"];
         }
         if(param1.data["dir_s"] == undefined)
         {
            param1.data["dir_s"] = dir_s;
            param1.data["dir_x"] = dir_x;
            param1.data["dir_y"] = dir_y;
            param1.data["buttons_s"] = buttons_s;
            param1.data["buttons_x"] = buttons_x;
            param1.data["buttons_y"] = buttons_y;
            param1.data["command_x"] = command_x;
            param1.data["command_y"] = command_y;
            _loc2_ = true;
         }
         else
         {
            dir_s = param1.data["dir_s"];
            dir_x = param1.data["dir_x"];
            dir_y = param1.data["dir_y"];
            buttons_s = param1.data["buttons_s"];
            buttons_x = param1.data["buttons_x"];
            buttons_y = param1.data["buttons_y"];
            command_x = param1.data["command_x"];
            command_y = param1.data["command_y"];
         }
         if(_loc2_)
         {
            param1.flush();
         }
         if(invite_code == "")
         {
            HTTP.Send(HTTP.request_invite_code);
         }
      }
      
      public static function CountHeroNo() : void
      {
         // method body index: 281 method index: 281
         var _loc1_:Object = null;
         hero_no = 0;
         for each(_loc1_ in pow)
         {
            if(_loc1_.state == "a")
            {
               ++hero_no;
            }
         }
         _loc1_ = null;
      }
      
      public static function CheckHeroLeft_star(param1:int) : Boolean
      {
         // method body index: 282 method index: 282
         var _loc2_:Object = null;
         for each(_loc2_ in pow)
         {
            if(_loc2_.state != "a" && _loc2_.stars == param1)
            {
               _loc2_ = null;
               return true;
            }
         }
         _loc2_ = null;
         return false;
      }
      
      public static function SaveStageLevel(param1:SharedObject) : void
      {
         // method body index: 283 method index: 283
         param1.data["stage_lv"] = stage_lv;
         param1.data["last_lv"] = last_lv;
         param1.flush();
      }
      
      public static function SaveCrazy(param1:SharedObject) : void
      {
         // method body index: 284 method index: 284
         param1.data["crazy"] = crazy;
         param1.flush();
      }
      
      public static function SaveStageLevelAdjust(param1:SharedObject) : void
      {
         // method body index: 285 method index: 285
         param1.data["lv_last_adjust"] = lv_last_adjust;
         param1.data["lv_adjust"] = lv_adjust;
         param1.flush();
      }
      
      public static function SaveStages(param1:SharedObject) : void
      {
         // method body index: 286 method index: 286
         param1.data["stages"] = stages;
         param1.data["act_reached"] = act_reached;
         param1.flush();
      }
      
      public static function SaveHardBeat() : void
      {
         // method body index: 287 method index: 287
         so.data["need_hard_beat"] = need_hard_beat;
         so.flush();
      }
      
      public static function SaveOpKey() : void
      {
         // method body index: 288 method index: 288
         so.data["op_key"] = op_key;
         so.flush();
      }
      
      public static function SaveSavedHold() : void
      {
         // method body index: 289 method index: 289
         so.data["saved_hold"] = saved_hold;
         so.flush();
      }
      
      public static function LoadCardNum(param1:SharedObject) : void
      {
         // method body index: 290 method index: 290
         cards_num = param1.data["cards_num"];
         if(cards_num != null && cards_num.length > 0)
         {
            temphack = true;
            tempi = 0;
            while(tempi < cards_num.length)
            {
               if(cards_num[tempi] > 999)
               {
                  temphack = true;
                  break;
               }
               ++tempi;
            }
            if(temphack)
            {
               tempi = 0;
               while(tempi < cards_num.length)
               {
                  cards_num[tempi] = 127;
                  ++tempi;
               }
               param1.data["cards_num"] = cards_num;
               param1.flush();
            }
         }
      }
      
      public static function SaveCardNum(param1:SharedObject) : void
      {
         // method body index: 291 method index: 291
         param1.data["cards_num"] = cards_num;
         param1.flush();
      }
      
      public static function SaveTrainingTime(param1:SharedObject) : void
      {
         // method body index: 292 method index: 292
         param1.data["training_date"] = training_date;
         param1.flush();
      }
      
      public static function SaveEnergyTime() : void
      {
         // method body index: 293 method index: 293
         so.data["energy_date"] = energy_date;
         so.flush();
      }
      
      public static function SaveNextAdTime() : void
      {
         // method body index: 294 method index: 294
         so.data["next_ad_date"] = next_ad_date;
         so.flush();
      }
      
      public static function SaveIsAdmin() : void
      {
         // method body index: 295 method index: 295
         so.data["isAdmin"] = isAdmin;
         so.flush();
      }
      
      public static function DeductEnergy() : void
      {
         // method body index: 296 method index: 296
         if(energy > 4)
         {
            energy = 4;
         }
         if(energy == 4)
         {
            energy_date = new Date();
            energy_interval = 900;
            energy_date.seconds += energy_interval;
            so.data["energy_date"] = energy_date;
         }
         if(energy > 0)
         {
            --energy;
         }
         so.data["energy"] = energy;
         so.flush();
      }
      
      public static function HasEnergy() : Boolean
      {
         // method body index: 297 method index: 297
         LoadEnergy();
         if(energy >= 4)
         {
            energy = 4;
            so.data["energy"] = energy;
            energy_date = new Date(1980,0,1,0,0,0);
            so.data["energy_date"] = energy_date;
            so.flush();
            energy_wait_sec = 0;
            return true;
         }
         if(Global.energy < 4)
         {
            Global.GetNowTime();
            energy_interval = 900;
            while(Global.energy < 4 && Math.floor((Global.energy_date.valueOf() - Global.now_date.valueOf()) / 1000) <= 0)
            {
               ++energy;
               so.data["energy"] = energy;
               Global.energy_date.seconds += energy_interval;
               so.data["energy_date"] = energy_date;
               so.flush();
               trace("Global.as  wait and gained energy!!!");
            }
            if(Global.energy < 4)
            {
               energy_wait_sec = Math.floor((Global.energy_date.valueOf() - Global.now_date.valueOf()) / 1000);
               if(Global.energy < 3)
               {
                  energy_wait_sec += energy_interval * (3 - Global.energy);
               }
            }
            else
            {
               energy_wait_sec = 0;
            }
         }
         if(Global.energy > 0)
         {
            return true;
         }
         return false;
      }
      
      public static function SavePow_C(param1:SharedObject) : void
      {
         // method body index: 298 method index: 298
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         _loc2_ = [];
         for(_loc5_ in pow)
         {
            _loc4_ = pow[_loc5_];
            if(_loc4_.i != null && _loc4_.state == "a")
            {
               _loc2_[_loc4_.i - 1] = _loc4_.c;
            }
         }
         param1.data["pow_c"] = _loc2_;
         param1.flush();
      }
      
      public static function SavePow_C_All50(param1:SharedObject) : void
      {
         // method body index: 299 method index: 299
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         _loc2_ = [];
         for(_loc5_ in pow)
         {
            _loc4_ = pow[_loc5_];
            if(_loc4_.i != null)
            {
               if(_loc5_ == "azrael")
               {
                  _loc2_[_loc4_.i - 1] = 0;
               }
               else
               {
                  _loc2_[_loc4_.i - 1] = 50000;
               }
            }
         }
         param1.data["pow_c"] = _loc2_;
         param1.flush();
      }
      
      public static function SaveGameSaveData(param1:SharedObject) : void
      {
         // method body index: 300 method index: 300
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         _loc2_ = [];
         for(_loc4_ in pow)
         {
            _loc3_ = pow[_loc4_];
            if(_loc3_.i != null && _loc3_.state == "a")
            {
               _loc2_[_loc3_.i - 1] = _loc3_.c;
            }
         }
         param1.data["pow_c"] = _loc2_;
         param1.data["training_date"] = training_date;
         param1.data["energy_date"] = energy_date;
         param1.data["player_id"] = player_id;
         param1.data["act_reached"] = act_reached;
         param1.data["cards_num"] = cards_num;
         param1.data["stages"] = stages;
         param1.data["invite_code"] = invite_code;
         param1.flush();
      }
      
      public static function GetNowTime() : void
      {
         // method body index: 301 method index: 301
         now_date = new Date();
      }
      
      public static function GenFirstTimeCardSequence(param1:SharedObject) : void
      {
         // method body index: 302 method index: 302
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         get_card_sequence = [];
         _loc6_ = int(get_card_sequence.length);
         _loc2_ = 0;
         while(_loc2_ < card_random_num.length)
         {
            get_card_sequence.push(_loc2_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < card_random_num.length)
         {
            _loc4_ = Math.floor(card_random_num[_loc2_] / 2);
            if(_loc4_ < 1)
            {
               _loc4_ = 1;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               get_card_sequence.push(_loc2_);
               _loc3_++;
            }
            _loc2_++;
         }
         _loc7_ = int(get_card_sequence.length);
         _loc5_ = 0;
         while(_loc5_ < 300)
         {
            _loc2_ = _loc6_;
            while(_loc2_ < _loc7_)
            {
               _loc4_ = Math.floor(Math.random() * (_loc7_ - _loc6_)) + _loc6_;
               _loc8_ = int(get_card_sequence[_loc2_]);
               get_card_sequence[_loc2_] = get_card_sequence[_loc4_];
               get_card_sequence[_loc4_] = _loc8_;
               _loc2_++;
            }
            _loc5_++;
         }
         _loc6_ = int(get_card_sequence.length);
         _loc2_ = 0;
         while(_loc2_ < card_random_num.length)
         {
            _loc4_ = int(card_random_num[_loc2_]);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               get_card_sequence.push(_loc2_);
               _loc3_++;
            }
            _loc2_++;
         }
         _loc7_ = int(get_card_sequence.length);
         _loc5_ = 0;
         while(_loc5_ < 300)
         {
            _loc2_ = _loc6_;
            while(_loc2_ < _loc7_)
            {
               _loc4_ = Math.floor(Math.random() * (_loc7_ - _loc6_)) + _loc6_;
               _loc8_ = int(get_card_sequence[_loc2_]);
               get_card_sequence[_loc2_] = get_card_sequence[_loc4_];
               get_card_sequence[_loc4_] = _loc8_;
               _loc2_++;
            }
            _loc5_++;
         }
         param1.data["get_card_sequence"] = get_card_sequence;
         param1.flush();
      }
      
      public static function GenCardSequence(param1:SharedObject) : void
      {
         // method body index: 303 method index: 303
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         _loc6_ = int(get_card_sequence.length);
         _loc2_ = 0;
         while(_loc2_ < card_random_num.length)
         {
            _loc4_ = int(card_random_num[_loc2_]);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               get_card_sequence.push(_loc2_);
               _loc3_++;
            }
            _loc2_++;
         }
         _loc7_ = int(get_card_sequence.length);
         _loc5_ = 0;
         while(_loc5_ < 300)
         {
            _loc2_ = _loc6_;
            while(_loc2_ < _loc7_)
            {
               _loc4_ = Math.floor(Math.random() * (_loc7_ - _loc6_)) + _loc6_;
               _loc8_ = int(get_card_sequence[_loc2_]);
               get_card_sequence[_loc2_] = get_card_sequence[_loc4_];
               get_card_sequence[_loc4_] = _loc8_;
               _loc2_++;
            }
            _loc5_++;
         }
         param1.data["get_card_sequence"] = get_card_sequence;
         param1.flush();
      }
      
      public static function GetACard(param1:SharedObject) : int
      {
         // method body index: 304 method index: 304
         var _loc2_:int = 0;
         if(get_card_sequence == null)
         {
            GenFirstTimeCardSequence(param1);
         }
         if(get_card_sequence.length == 0)
         {
            GenCardSequence(param1);
         }
         _loc2_ = 0;
         _loc2_ = int(get_card_sequence[0]);
         LoadCardNum(param1);
         ++cards_num[_loc2_];
         if(cards_num[_loc2_] > 999)
         {
            cards_num[_loc2_] = 999;
         }
         param1.data["cards_num"] = cards_num;
         get_card_sequence.shift();
         if(get_card_sequence.length == 0)
         {
            GenCardSequence(param1);
         }
         param1.data["get_card_sequence"] = get_card_sequence;
         param1.flush();
         return _loc2_;
      }
      
      public static function GetLevelCap(param1:int) : int
      {
         // method body index: 305 method index: 305
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         if(_loc2_ < 5)
         {
            _loc2_ = param1 + 4;
         }
         else if(_loc2_ < 15)
         {
            _loc2_ = param1 + 3;
         }
         else
         {
            _loc2_ = param1 + 2;
         }
         if(_loc2_ < lc_start)
         {
            _loc2_ = lc_start;
         }
         var _loc4_:Array = [];
         for(_loc6_ in pow)
         {
            _loc5_ = pow[_loc6_];
            if(_loc5_.i != null && _loc5_.state == "a" && _loc5_.lc != -1 && _loc5_.lc > 0)
            {
               if(_loc5_.lc + 1 > _loc2_)
               {
                  _loc2_ = _loc5_.lc + 1;
               }
            }
         }
         return _loc2_;
      }
      
      public static function GetHeroWithId(param1:String, param2:int = 1) : void
      {
         // method body index: 306 method index: 306
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         if(pow[param1].state != "a")
         {
            _loc3_ = param1;
            pow[_loc3_].c = param2 * 1000;
            pow[_loc3_].lv = param2;
            pow[_loc3_].lc = GetLevelCap(param2);
            pow[_loc3_].state = "a";
            _loc4_ = so.data["pow_c"];
            _loc4_[pow[_loc3_].i - 1] = pow[_loc3_].c;
            so.data["pow_c"] = _loc4_;
            _loc5_ = so.data["pow_lc"];
            _loc5_[pow[_loc3_].i - 1] = pow[_loc3_].lc;
            so.data["pow_lc"] = _loc5_;
            so.flush();
            CountHeroNo();
         }
      }
      
      public static function GetHeroWithStar(param1:int, param2:SharedObject, param3:Boolean, param4:int) : String
      {
         // method body index: 307 method index: 307
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc11_:Array = null;
         if(param4 < 2)
         {
            param4 = 2;
         }
         if(param1 == 5)
         {
            if(pow["yaga"].state != "a")
            {
               _loc9_ = "yaga";
               pow[_loc9_].c = param4 * 1000;
               pow[_loc9_].lv = param4;
               pow[_loc9_].lc = GetLevelCap(param4);
               pow[_loc9_].state = "a";
               _loc10_ = param2.data["pow_c"];
               _loc10_[pow[_loc9_].i - 1] = pow[_loc9_].c;
               param2.data["pow_c"] = _loc10_;
               _loc11_ = param2.data["pow_lc"];
               _loc11_[pow[_loc9_].i - 1] = pow[_loc9_].lc;
               param2.data["pow_lc"] = _loc11_;
               trace("Global 1 pow_lc " + _loc11_);
               param2.flush();
               CountHeroNo();
               return "yaga";
            }
            if(pow["iczzy"].state != "a" && pow["raye"].state != "a" && pow["heater"].state != "a")
            {
               _loc8_ = get_hero_5star_3;
               _loc7_ = 0;
               while(_loc7_ < 200)
               {
                  _loc5_ = Math.floor(Math.random() * _loc8_.length);
                  _loc6_ = Math.floor(Math.random() * _loc8_.length);
                  _loc9_ = _loc8_[_loc5_];
                  _loc8_[_loc5_] = _loc8_[_loc6_];
                  _loc8_[_loc6_] = _loc9_;
                  _loc7_++;
               }
            }
            else
            {
               if(pow["livermore"].state != "a" && (pow["iczzy"].state == "a" || pow["raye"].state == "a" || pow["heater"].state == "a"))
               {
                  _loc9_ = "livermore";
                  pow[_loc9_].c = param4 * 1000;
                  pow[_loc9_].lv = param4;
                  pow[_loc9_].lc = GetLevelCap(param4);
                  pow[_loc9_].state = "a";
                  _loc10_ = param2.data["pow_c"];
                  _loc10_[pow[_loc9_].i - 1] = pow[_loc9_].c;
                  param2.data["pow_c"] = _loc10_;
                  _loc11_ = param2.data["pow_lc"];
                  _loc11_[pow[_loc9_].i - 1] = pow[_loc9_].lc;
                  param2.data["pow_lc"] = _loc11_;
                  trace("Global 2 pow_lc " + _loc11_);
                  param2.flush();
                  CountHeroNo();
                  return "livermore";
               }
               _loc8_ = get_hero_5star;
               _loc7_ = 0;
               while(_loc7_ < 200)
               {
                  _loc5_ = Math.floor(Math.random() * 5);
                  _loc6_ = Math.floor(Math.random() * 5);
                  _loc9_ = _loc8_[_loc5_];
                  _loc8_[_loc5_] = _loc8_[_loc6_];
                  _loc8_[_loc6_] = _loc9_;
                  _loc7_++;
               }
            }
            _loc5_ = 0;
            while(_loc5_ < _loc8_.length)
            {
               if(pow[_loc8_[_loc5_]].state != "a" && pow[_loc8_[_loc5_]].stars == param1)
               {
                  pow[_loc8_[_loc5_]].c = param4 * 1000;
                  pow[_loc8_[_loc5_]].lv = param4;
                  pow[_loc8_[_loc5_]].lc = GetLevelCap(param4);
                  pow[_loc8_[_loc5_]].state = "a";
                  _loc10_ = param2.data["pow_c"];
                  _loc10_[pow[_loc8_[_loc5_]].i - 1] = pow[_loc8_[_loc5_]].c;
                  param2.data["pow_c"] = _loc10_;
                  _loc11_ = param2.data["pow_lc"];
                  _loc11_[pow[_loc8_[_loc5_]].i - 1] = pow[_loc8_[_loc5_]].lc;
                  param2.data["pow_lc"] = _loc11_;
                  trace("Global 3 pow_lc " + _loc11_);
                  param2.flush();
                  CountHeroNo();
                  return _loc8_[_loc5_] as String;
               }
               _loc5_++;
            }
            return "lucas";
         }
         _loc7_ = 0;
         loop0:
         while(_loc7_ < 2)
         {
            if(_loc7_ == 0 && param3 || _loc7_ == 1 && !param3)
            {
               _loc8_ = get_hero_sequence_by_ref;
            }
            else
            {
               _loc8_ = get_hero_sequence;
            }
            _loc5_ = 0;
            while(true)
            {
               if(_loc5_ >= _loc8_.length)
               {
                  _loc7_++;
                  continue loop0;
               }
               if(pow[_loc8_[_loc5_]].state != "a" && pow[_loc8_[_loc5_]].stars == param1)
               {
                  break;
               }
               _loc5_++;
            }
            pow[_loc8_[_loc5_]].c = param4 * 1000;
            pow[_loc8_[_loc5_]].lv = param4;
            pow[_loc8_[_loc5_]].lc = GetLevelCap(param4);
            pow[_loc8_[_loc5_]].state = "a";
            _loc10_ = param2.data["pow_c"];
            _loc10_[pow[_loc8_[_loc5_]].i - 1] = pow[_loc8_[_loc5_]].c;
            param2.data["pow_c"] = _loc10_;
            _loc11_ = param2.data["pow_lc"];
            _loc11_[pow[_loc8_[_loc5_]].i - 1] = pow[_loc8_[_loc5_]].lc;
            param2.data["pow_lc"] = _loc11_;
            trace("Global 4 pow_lc " + _loc11_);
            param2.flush();
            CountHeroNo();
            return _loc8_[_loc5_] as String;
         }
         return "lucas";
      }
      
      public static function GainedHeroByEnterCode() : void
      {
         // method body index: 308 method index: 308
         gained_3_star_by_entercode = true;
         so.data["gained_3_star_by_entercode"] = gained_3_star_by_entercode;
         so.flush();
      }
      
      public static function CheckIfThisIsAnotherDay(param1:SharedObject) : void
      {
         // method body index: 309 method index: 309
         GetNowTime();
         if(now_date.fullYear != last_play_date.fullYear || now_date.month != last_play_date.month || now_date.date != last_play_date.date)
         {
            last_play_date = new Date();
            param1.data["last_play_date"] = last_play_date;
            ++total_day;
            param1.data["total_day"] = total_day;
            param1.flush();
            Global.need_hard_beat = 2;
            Global.SaveHardBeat();
            Global.SetNextBeatTime(0);
         }
      }
      
      public static function Win_add_one(param1:SharedObject) : void
      {
         // method body index: 310 method index: 310
         ++total_win;
         param1.data["total_win"] = total_win;
         param1.flush();
      }
      
      public static function Lose_add_one(param1:SharedObject) : void
      {
         // method body index: 311 method index: 311
         ++total_lose;
         param1.data["total_lose"] = total_lose;
         param1.flush();
      }
      
      public static function Training_add_one(param1:SharedObject) : void
      {
         // method body index: 312 method index: 312
         ++total_training;
         param1.data["total_training"] = total_training;
         param1.flush();
      }
      
      public static function Add_Total_min(param1:int, param2:SharedObject) : void
      {
         // method body index: 313 method index: 313
         total_min += param1 / 33 / 60;
         param2.data["total_min"] = total_min;
         param2.flush();
      }
      
      public static function SaveGem(param1:int) : void
      {
         // method body index: 314 method index: 314
         gem = -param1 / 3;
         so.data["gem"] = gem;
         so.flush();
         if(gem % 2 == 0)
         {
            ham = gem + 9777;
         }
         else
         {
            ham = gem * 4;
         }
         so.data["ham"] = ham;
         so.flush();
      }
      
      public static function LoadGem() : int
      {
         // method body index: 315 method index: 315
         if(so.data["gem"] == undefined)
         {
            so.data["gem"] = gem;
            so.flush();
         }
         else
         {
            gem = so.data["gem"];
         }
         if(so.data["ham"] == undefined)
         {
            so.data["ham"] = ham;
            so.flush();
         }
         else
         {
            ham = so.data["ham"];
         }
         if(ham % 2 == 1)
         {
            gem = ham - 9777;
         }
         else
         {
            gem = ham / 4;
         }
         return -gem * 3;
      }
      
      public static function SaveEnergy() : void
      {
         // method body index: 316 method index: 316
         so.data["energy"] = energy;
         so.flush();
      }
      
      public static function LoadEnergy() : void
      {
         // method body index: 317 method index: 317
         if(so.data["energy"] == undefined)
         {
            so.data["energy"] = energy;
            so.flush();
         }
         else
         {
            energy = so.data["energy"];
         }
      }
      
      public static function SetInviteCode(param1:String) : void
      {
         // method body index: 318 method index: 318
         invite_code = param1;
         so.data["invite_code"] = invite_code;
         so.flush();
      }
      
      public static function NameReceivedByServer() : void
      {
         // method body index: 319 method index: 319
         name_changed = false;
         so.data["name_changed"] = name_changed;
         so.flush();
      }
      
      public static function SetAllReferralU() : void
      {
         // method body index: 320 method index: 320
         all_referral_u = false;
         so.data["all_referral_u"] = all_referral_u;
         so.flush();
      }
      
      public static function SetFullVersion() : void
      {
         // method body index: 321 method index: 321
         full_version = true;
         so.data["full_version"] = full_version;
         so.flush();
      }
      
      public static function SaveFullVersion(param1:Boolean) : void
      {
         // method body index: 322 method index: 322
         full_version = param1;
         so.data["full_version"] = param1;
         so.flush();
      }
      
      public static function SetName(param1:String, param2:SharedObject) : void
      {
         // method body index: 323 method index: 323
         player_name = param1;
         param2.data["player_name"] = player_name;
         name_changed = true;
         param2.data["name_changed"] = name_changed;
         param2.flush();
         if(Math.floor((Global.now_date.valueOf() - Global.last_namechange_time.valueOf()) / 1000) > 900)
         {
            HTTP.Send(HTTP.request_name_change);
            last_namechange_time = new Date();
         }
      }
      
      public static function ReferralCodeSubmitted(param1:String) : void
      {
         // method body index: 324 method index: 324
         by_code_submitting = "";
         by_code_failed_reason = "";
         by_code = param1;
         so.data["by_code"] = by_code;
         so.flush();
      }
      
      public static function ReferralCodeSubmitFailed(param1:String) : void
      {
         // method body index: 325 method index: 325
         by_code_submitting = "";
         by_code_failed_reason = param1;
      }
      
      public static function SetUpdate_u(param1:int) : void
      {
         // method body index: 326 method index: 326
         update_u = param1;
         so.data["update_u"] = update_u;
         so.flush();
      }
      
      public static function SetTutorial_done(param1:int) : void
      {
         // method body index: 327 method index: 327
         tutorial_done = param1;
         so.data["tutorial_done"] = tutorial_done;
         so.flush();
      }
      
      public static function SetIntro_done() : void
      {
         // method body index: 328 method index: 328
         intro_done = true;
         so.data["intro_done"] = intro_done;
         so.flush();
      }
      
      public static function SetModeAndStage(param1:int, param2:int) : void
      {
         // method body index: 329 method index: 329
         mode_to_choose = param1;
         so.data["mode_to_choose"] = mode_to_choose;
         stage_to_choose = param2;
         so.data["stage_to_choose"] = stage_to_choose;
         so.flush();
      }
      
      public static function ResetGamePadPosition() : void
      {
         // method body index: 330 method index: 330
         dir_s = 1;
         dir_x = 0;
         dir_y = 0;
         buttons_s = 1;
         buttons_x = 0;
         buttons_y = 0;
         command_x = 0;
         command_y = 0;
         SetGamePadPosition();
      }
      
      public static function SetGamePadPosition() : void
      {
         // method body index: 331 method index: 331
         so.data["dir_s"] = dir_s;
         so.data["dir_x"] = dir_x;
         so.data["dir_y"] = dir_y;
         so.data["buttons_s"] = buttons_s;
         so.data["buttons_x"] = buttons_x;
         so.data["buttons_y"] = buttons_y;
         so.data["command_x"] = command_x;
         so.data["command_y"] = command_y;
         so.flush();
      }
      
      public static function SetGlobalReferrals(param1:Array) : void
      {
         // method body index: 332 method index: 332
         var _loc2_:Object = null;
         var _loc3_:String = null;
         referrals = param1;
         so.data["referrals"] = referrals;
         referral_num = 0;
         for(_loc3_ in referrals)
         {
            ++referral_num;
            _loc2_ = referrals[_loc3_];
            if(all_referral_u)
            {
               _loc2_.u = _loc2_.a;
               trace("Global referrals: [" + _loc3_ + "] " + _loc2_.n + " " + _loc2_.a + " " + _loc2_.c + " " + _loc2_.u);
            }
         }
         so.data["referral_num"] = referral_num;
         if(all_referral_u)
         {
            SetAllReferralU();
         }
         so.flush();
      }
      
      public static function SaveReferrals() : void
      {
         // method body index: 333 method index: 333
         so.data["referrals"] = referrals;
         so.data["referral_num"] = referral_num;
         so.flush();
      }
      
      public static function GetReferralArray() : Array
      {
         // method body index: 334 method index: 334
         var _loc1_:Object = null;
         var _loc2_:* = undefined;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         _loc2_ = 0;
         _loc3_ = [];
         for(_loc4_ in referrals)
         {
            _loc3_[_loc2_] = referrals[_loc4_];
            _loc2_++;
         }
         return _loc3_;
      }
      
      public static function SetNextBeatTime(param1:int = 1800) : void
      {
         // method body index: 335 method index: 335
         next_beat_time = new Date();
         next_beat_time.seconds += param1;
      }
      
      public static function NewHeroLevel() : int
      {
         // method body index: 336 method index: 336
         var _loc1_:int = 0;
         _loc1_ = AverageLevel();
         if(act_reached == 3)
         {
            _loc1_--;
         }
         if(act_reached == 4)
         {
            _loc1_--;
         }
         if(act_reached == 5)
         {
            _loc1_ -= 2;
         }
         if(act_reached >= 6)
         {
            _loc1_ -= 4;
         }
         if(_loc1_ < 2)
         {
            _loc1_ = 2;
         }
         return _loc1_;
      }
      
      public static function AverageLevel() : int
      {
         // method body index: 337 method index: 337
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         _loc2_ = [];
         for(_loc4_ in pow)
         {
            _loc3_ = pow[_loc4_];
            if(_loc3_.i != null && _loc3_.state == "a" && (_loc3_.lc == -1 || Global.full_version))
            {
               _loc2_.push(_loc3_.c);
            }
         }
         SortIntegerArrayDesc(_loc2_,0,_loc2_.length - 1);
         _loc5_ = 0;
         _loc6_ = 0;
         _loc1_ = 0;
         while(_loc1_ < _loc2_.length && _loc1_ < 6)
         {
            _loc5_ += _loc2_[_loc1_];
            _loc6_++;
            _loc1_++;
         }
         _loc5_ /= _loc6_;
         return Math.round(_loc5_ / 1000);
      }
      
      public static function GetStageLevel(param1:int, param2:int, param3:int) : int
      {
         // method body index: 338 method index: 338
         var _loc4_:Boolean = false;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         _loc4_ = false;
         if(stage_lv[param1] == null)
         {
            stage_lv[param1] = [];
            _loc4_ = true;
         }
         if(stage_lv[param1][param2] == null)
         {
            stage_lv[param1][param2] = [];
            _loc4_ = true;
         }
         if(stage_lv[param1][param2][param3] == null || stage_lv[param1][param2][param3] == 0)
         {
            stage_lv[param1][param2][param3] = CalcStageLevel(param1,param2,param3);
            if(param2 == C.mode_story && param1 > 0)
            {
               _loc5_ = int(param1 - 1);
               while(_loc5_ >= 0)
               {
                  if(stage_lv[_loc5_] == null)
                  {
                     stage_lv[_loc5_] = [];
                  }
                  if(stage_lv[_loc5_][param2] == null)
                  {
                     stage_lv[_loc5_][param2] = [];
                  }
                  if(stage_lv[_loc5_][param2][param3] == null || stage_lv[_loc5_][param2][param3] < stage_lv[param1][param2][param3] - 300 * (param1 - _loc5_))
                  {
                     stage_lv[_loc5_][param2][param3] = stage_lv[param1][param2][param3] - 300 * (param1 - _loc5_);
                  }
                  _loc5_--;
               }
            }
            _loc4_ = true;
         }
         if(stage_lv[param1][param2][param3] < last_lv - 4000)
         {
            stage_lv[param1][param2][param3] = last_lv - 4000;
            _loc4_ = true;
         }
         if(_loc4_)
         {
            SaveStageLevel(so);
         }
         return stage_lv[param1][param2][param3];
      }
      
      public static function ClearAllSptBitmapCache() : void
      {
         // method body index: 339 method index: 339
         var _loc1_:String = null;
         for(_loc1_ in Global.sptHash)
         {
            (Global.sptHash[_loc1_] as Spt).ClearBitmapCache();
         }
      }
      
      public static function RemoveLevelCapFor(param1:String) : void
      {
         // method body index: 340 method index: 340
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         _loc2_ = [];
         _loc4_ = pow[param1];
         if(_loc4_ == null)
         {
            trace("Global RemoveLevelCapFor error null id");
            return;
         }
         _loc4_.lc = -1;
         for(_loc5_ in pow)
         {
            _loc4_ = pow[_loc5_];
            if(_loc4_.i != null && _loc4_.state == "a")
            {
               _loc2_[_loc4_.i - 1] = _loc4_.lc;
            }
         }
         so.data["pow_lc"] = _loc2_;
         so.flush();
      }
      
      public static function CalcStageLevel(param1:int, param2:int, param3:int) : int
      {
         // method body index: 341 method index: 341
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         _loc5_ = [];
         for(_loc7_ in pow)
         {
            _loc6_ = pow[_loc7_];
            if(_loc6_.i != null && _loc6_.state == "a" && (_loc6_.lc == -1 || Global.full_version))
            {
               _loc5_.push(_loc6_.c);
            }
         }
         SortIntegerArrayDesc(_loc5_,0,_loc5_.length - 1);
         _loc8_ = 0;
         _loc9_ = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_loc4_ < 5)
            {
               _loc8_ += _loc5_[_loc4_];
               _loc9_ += 1;
            }
            else if(_loc4_ < 10)
            {
               if(_loc4_ == 5)
               {
                  _loc8_ += _loc5_[_loc4_] * 0.6;
                  _loc9_ += 0.6;
               }
               if(_loc4_ == 6)
               {
                  _loc8_ += _loc5_[_loc4_] * 0.4;
                  _loc9_ += 0.4;
               }
               if(_loc4_ == 7)
               {
                  _loc8_ += _loc5_[_loc4_] * 0.3;
                  _loc9_ += 0.3;
               }
               if(_loc4_ == 8)
               {
                  _loc8_ += _loc5_[_loc4_] * 0.2;
                  _loc9_ += 0.2;
               }
               if(_loc4_ == 9)
               {
                  _loc8_ += _loc5_[_loc4_] * 0.1;
                  _loc9_ += 0.1;
               }
            }
            _loc4_++;
         }
         _loc8_ /= _loc9_;
         _loc10_ = param1 / 15 * 1000;
         if(_loc10_ > 400)
         {
            _loc10_ = 400;
         }
         _loc11_ = _loc8_;
         _loc8_ = (_loc8_ * 2 + (last_lv + _loc10_) * 1) / 3;
         if(_loc8_ < _loc11_ - 5000)
         {
            _loc8_ = _loc11_ - 5000;
         }
         _loc12_ = 1;
         _loc13_ = 2;
         if(param1 <= 1)
         {
            _loc12_ = 1;
            _loc13_ = 2;
         }
         else if(param1 == 2)
         {
            _loc12_ = 1;
            _loc13_ = 2;
         }
         else if(param1 == 3)
         {
            _loc12_ = 0.8;
            _loc13_ = 2;
         }
         else if(param1 == 4)
         {
            _loc12_ = 0.7;
            _loc13_ = 2;
         }
         else if(param1 == 5)
         {
            _loc12_ = 0.65;
            _loc13_ = 2;
         }
         else if(param1 >= 6)
         {
            _loc12_ = 0.6;
            _loc13_ = 2;
         }
         if(Global.lv_last_adjust > _loc12_)
         {
            Global.lv_adjust += (Global.lv_last_adjust - _loc12_) / _loc13_;
         }
         Global.lv_last_adjust = 0;
         if(Global.lv_adjust > 0)
         {
            Global.lv_adjust = 0;
         }
         if(param2 == C.mode_duel && param3 == 0)
         {
            if(param1 == 2 && Global.lv_adjust > -0.5)
            {
               Global.lv_adjust = -0.5;
            }
            if(param1 == 3 && Global.lv_adjust > -1)
            {
               Global.lv_adjust = -1;
            }
            if(param1 == 4 && Global.lv_adjust > -1.5)
            {
               Global.lv_adjust = -1.5;
            }
            if(param1 == 5 && Global.lv_adjust > -2)
            {
               Global.lv_adjust = -2;
            }
            if(param1 >= 6 && Global.lv_adjust > -2)
            {
               Global.lv_adjust = -2;
            }
         }
         if(_loc8_ < last_lv)
         {
            _loc8_ = last_lv;
         }
         if(param2 == C.mode_tournament)
         {
            if(param1 < 2)
            {
               _loc8_ += 300;
            }
            else if(param1 == 2)
            {
               _loc8_ += 500;
            }
            else if(param1 == 3)
            {
               _loc8_ += 750;
            }
            else if(param1 == 4)
            {
               _loc8_ += 1000;
            }
            else if(param1 == 5)
            {
               _loc8_ += 1500;
            }
            else if(param1 >= 6)
            {
               _loc8_ += 2000;
            }
         }
         else if(param2 == C.mode_story)
         {
            if(param1 == 0)
            {
               _loc8_ += 200;
            }
            else if(param1 == 1 || param1 == 2)
            {
               _loc8_ += 1000;
            }
            else if(param1 == 3)
            {
               _loc8_ += 1500;
            }
            else if(param1 == 4)
            {
               _loc8_ += 2000;
            }
            else if(param1 == 5)
            {
               _loc8_ += 3000;
            }
            else if(param1 >= 6)
            {
               _loc8_ += 4000;
            }
         }
         else if(param2 == C.mode_duel)
         {
            if(param1 == 0)
            {
               _loc8_ += 0;
            }
            if(param1 == 1)
            {
               _loc8_ += 30;
            }
            if(param1 == 2)
            {
               _loc8_ += 50;
            }
            if(param1 == 3)
            {
               _loc8_ += 60;
            }
            if(param1 == 4)
            {
               _loc8_ += 70;
            }
            if(param1 == 5)
            {
               _loc8_ += 80;
            }
            if(param1 >= 6)
            {
               _loc8_ += 100;
            }
         }
         else
         {
            if(param1 == 0)
            {
               _loc8_ += 0;
            }
            if(param1 == 1)
            {
               _loc8_ += 15;
            }
            if(param1 == 2)
            {
               _loc8_ += 25;
            }
            if(param1 == 3)
            {
               _loc8_ += 30;
            }
            if(param1 == 4)
            {
               _loc8_ += 35;
            }
            if(param1 == 5)
            {
               _loc8_ += 40;
            }
            if(param1 >= 6)
            {
               _loc8_ += 50;
            }
         }
         last_lv = _loc8_;
         Global.SaveStageLevelAdjust(so);
         return Math.round(_loc8_);
      }
      
      public static function HTTPSaveString() : String
      {
         // method body index: 342 method index: 342
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         _loc1_ = "";
         _loc3_ = 0;
         _loc1_ = _loc1_ + "&act=" + so.data["act_reached"];
         _loc2_ = 1;
         while(_loc2_ <= 9)
         {
            _loc1_ = _loc1_ + "&stg" + _loc2_ + "=" + Global.stages[Global.act_reached][_loc2_];
            _loc2_++;
         }
         _loc4_ = so.data["pow_c"];
         _loc2_ = 0;
         while(_loc2_ < 30)
         {
            _loc5_ = _loc4_[_loc2_] != undefined ? int(_loc4_[_loc2_]) : 0;
            _loc1_ = _loc1_ + "&lv" + _loc2_ + "=" + _loc5_;
            _loc3_ += _loc5_ * (_loc2_ % 5);
            _loc2_++;
         }
         _loc6_ = so.data["pow_lc"];
         _loc2_ = 0;
         while(_loc2_ < 30)
         {
            _loc5_ = _loc6_[_loc2_] != undefined ? int(_loc6_[_loc2_]) : 5;
            _loc1_ = _loc1_ + "&lc" + _loc2_ + "=" + _loc5_;
            _loc3_ += _loc5_ * (6 - _loc2_ % 6);
            _loc2_++;
         }
         cards_num = so.data["cards_num"];
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            _loc1_ = _loc1_ + "&card" + _loc2_ + "=" + cards_num[_loc2_];
            _loc3_ += cards_num[_loc2_] * (3 - _loc2_ % 3);
            _loc2_++;
         }
         _loc1_ = _loc1_ + "&last_lv=" + so.data["last_lv"];
         _loc1_ = _loc1_ + "&min=" + Math.round(so.data["total_min"]);
         _loc1_ = _loc1_ + "&day=" + so.data["total_day"];
         _loc1_ = _loc1_ + "&train=" + so.data["total_training"];
         _loc1_ = _loc1_ + "&win=" + so.data["total_win"];
         _loc1_ = _loc1_ + "&lose=" + so.data["total_lose"];
         _loc1_ = _loc1_ + "&gems=" + LoadGem() / -3;
         _loc1_ = _loc1_ + "&full=" + (so.data["full_version"] == true ? 1 : 0);
         _loc3_ += op_key;
         _loc3_ += LoadGem() / -3 * 59;
         if(so.data["full_version"])
         {
            _loc3_ += 643;
         }
         _loc3_ %= 983;
         return _loc1_ + "&cc=" + _loc3_;
      }
      
      public static function ReplaceGameProgress(param1:String, param2:int, param3:Array, param4:Array, param5:Array, param6:Array, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:int, param14:int, param15:int) : void
      {
         // method body index: 343 method index: 343
         var _loc16_:Array = null;
         var _loc17_:Array = null;
         var _loc18_:int = 0;
         var _loc19_:Object = null;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         player_id = param1;
         so.data["player_id"] = param1;
         act_reached = param2;
         so.data["act_reached"] = act_reached;
         _loc16_ = [];
         _loc17_ = [];
         _loc18_ = 0;
         while(_loc18_ < 100)
         {
            if(param4[_loc18_] != undefined)
            {
               _loc16_[_loc18_] = param4[_loc18_];
            }
            else
            {
               _loc16_[_loc18_] = 0;
            }
            _loc18_++;
         }
         so.data["pow_c"] = _loc16_;
         _loc20_ = 0;
         for(param1 in pow)
         {
            _loc19_ = pow[param1];
            if(_loc19_.i != null && _loc16_[_loc19_.i - 1] != null)
            {
               _loc18_ = _loc19_.i - 1;
               if(_loc16_[_loc18_] > 0)
               {
                  _loc19_.c = _loc16_[_loc18_];
                  _loc19_.lv = Math.floor(_loc16_[_loc18_] / 1000);
                  _loc19_.lc = _loc19_.lv;
                  _loc19_.state = "a";
               }
               else
               {
                  _loc19_.c = 0;
                  _loc19_.lv = 0;
                  _loc19_.lc = 5;
                  _loc19_.state = "l";
               }
            }
         }
         CountHeroNo();
         _loc18_ = 0;
         while(_loc18_ < 100)
         {
            if(param5[_loc18_] != undefined)
            {
               _loc17_[_loc18_] = param5[_loc18_];
            }
            else
            {
               _loc17_[_loc18_] = Global.lc_start;
            }
            _loc18_++;
         }
         so.data["pow_lc"] = _loc17_;
         for(param1 in pow)
         {
            _loc19_ = pow[param1];
            if(_loc19_.i != null && _loc17_[_loc19_.i - 1] != null)
            {
               _loc18_ = _loc19_.i - 1;
               _loc19_.lc = _loc17_[_loc18_];
               if(!full_version && _loc19_.lc > 0 && _loc19_.c > _loc19_.lc * 1000)
               {
                  _loc19_.c = _loc19_.lc * 1000;
               }
            }
         }
         cards_num = param6;
         so.data["cards_num"] = cards_num;
         stages = [];
         stage_lv = [];
         last_lv = param7;
         so.data["last_lv"] = last_lv;
         trace("act_reached: " + act_reached);
         _loc18_ = 0;
         while(_loc18_ < 40)
         {
            stages[_loc18_] = new Array();
            stage_lv[_loc18_] = new Array();
            if(_loc18_ < act_reached)
            {
               _loc20_ = 0;
               while(_loc20_ < 16)
               {
                  stages[_loc18_][_loc20_] = 17;
                  stage_lv[_loc18_][_loc20_] = [];
                  _loc21_ = 0;
                  while(_loc21_ < stages[_loc18_][_loc20_])
                  {
                     stage_lv[_loc18_][_loc20_][_loc21_] = last_lv;
                     _loc21_++;
                  }
                  _loc20_++;
               }
            }
            else
            {
               _loc20_ = 0;
               while(_loc20_ < 16)
               {
                  stages[_loc18_][_loc20_] = 0;
                  _loc20_++;
               }
               if(_loc18_ == act_reached)
               {
                  _loc20_ = 0;
                  while(_loc20_ < 16)
                  {
                     if(param3[_loc20_] != undefined)
                     {
                        stages[_loc18_][_loc20_] = param3[_loc20_];
                        if(stages[_loc18_][_loc20_] > 1)
                        {
                           stage_lv[_loc18_][_loc20_] = [];
                           _loc21_ = 0;
                           while(_loc21_ < stages[_loc18_][_loc20_] - 1)
                           {
                              stage_lv[_loc18_][_loc20_][_loc21_] = last_lv;
                              _loc21_++;
                           }
                        }
                     }
                     _loc20_++;
                  }
               }
            }
            _loc18_++;
         }
         so.data["stages"] = stages;
         so.data["stage_lv"] = stage_lv;
         mode_to_choose = -1;
         stage_to_choose = -1;
         so.data["mode_to_choose"] = mode_to_choose;
         so.data["stage_to_choose"] = stage_to_choose;
         invite_code = "" + param15;
         so.data["invite_code"] = invite_code;
         trace("invite_code: " + invite_code);
         Global.SaveGem(param13 * -3);
         total_min = param10;
         so.data["total_min"] = total_min;
         total_day = param11;
         so.data["total_day"] = total_day;
         total_training = param12;
         so.data["total_training"] = total_training;
         total_win = param8;
         so.data["total_win"] = total_win;
         total_lose = param9;
         so.data["total_lose"] = total_lose;
         full_version = param14 == 1;
         so.data["full_version"] = full_version;
         referrals = [];
         so.data["referrals"] = referrals;
         referral_num = 0;
         referral_num = so.data["referral_num"];
         all_referral_u = true;
         so.data["all_referral_u"] = all_referral_u;
         lv_adjust = -2;
         so.data["lv_adjust"] = lv_adjust;
         by_code = "1";
         so.data["by_code"] = by_code;
         gained_3_star_by_entercode = true;
         so.data["gained_3_star_by_entercode"] = gained_3_star_by_entercode;
         so.flush();
         Global.need_hard_beat = 2;
         Global.SaveHardBeat();
         Global.SetUpdate_u(Math.floor(Math.random() * 9999999));
         Global.SetNextBeatTime(0);
      }
      
      public static function EarnGameProgress(param1:int, param2:Array, param3:Array, param4:Array, param5:int) : void
      {
         // method body index: 344 method index: 344
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         if(param1 > act_reached || param1 == act_reached && (param2[1] > stages[param1][1] || param2[2] > stages[param1][2] || param2[3] > stages[param1][3] || param2[4] > stages[param1][4] || param2[5] > stages[param1][5] || param2[6] > stages[param1][6]))
         {
            act_reached = param1;
            so.data["act_reached"] = act_reached;
            stages = [];
            stage_lv = [];
            trace("act_reached: " + act_reached);
            _loc8_ = 0;
            while(_loc8_ < 40)
            {
               stages[_loc8_] = new Array();
               stage_lv[_loc8_] = new Array();
               if(_loc8_ < act_reached)
               {
                  _loc10_ = 0;
                  while(_loc10_ < 16)
                  {
                     stages[_loc8_][_loc10_] = 17;
                     stage_lv[_loc8_][_loc10_] = [];
                     _loc12_ = 0;
                     while(_loc12_ < stages[_loc8_][_loc10_])
                     {
                        stage_lv[_loc8_][_loc10_][_loc12_] = last_lv;
                        _loc12_++;
                     }
                     _loc10_++;
                  }
               }
               else
               {
                  _loc10_ = 0;
                  while(_loc10_ < 16)
                  {
                     stages[_loc8_][_loc10_] = 0;
                     _loc10_++;
                  }
                  if(_loc8_ == act_reached)
                  {
                     _loc10_ = 0;
                     while(_loc10_ < 16)
                     {
                        if(param2[_loc10_] != undefined)
                        {
                           stages[_loc8_][_loc10_] = param2[_loc10_];
                           if(stages[_loc8_][_loc10_] > 1)
                           {
                              stage_lv[_loc8_][_loc10_] = [];
                              _loc12_ = 0;
                              while(_loc12_ < stages[_loc8_][_loc10_] - 1)
                              {
                                 stage_lv[_loc8_][_loc10_][_loc12_] = last_lv;
                                 _loc12_++;
                              }
                           }
                        }
                        _loc10_++;
                     }
                  }
               }
               _loc8_++;
            }
            so.data["stages"] = stages;
            so.data["stage_lv"] = stage_lv;
            mode_to_choose = -1;
            stage_to_choose = -1;
            so.data["mode_to_choose"] = mode_to_choose;
            so.data["stage_to_choose"] = stage_to_choose;
            lv_adjust = -2;
            so.data["lv_adjust"] = lv_adjust;
         }
         _loc6_ = [];
         _loc7_ = [];
         _loc6_ = so.data["pow_c"];
         _loc7_ = so.data["pow_lc"];
         _loc10_ = 0;
         for(_loc11_ in pow)
         {
            _loc9_ = pow[_loc11_];
            if(_loc9_.i != null)
            {
               _loc8_ = _loc9_.i - 1;
               if((_loc6_[_loc8_] == 0 || _loc6_[_loc8_] == null) && param3[_loc8_] != undefined && param3[_loc8_] > 0)
               {
                  _loc6_[_loc8_] = last_lv;
                  _loc9_.c = _loc6_[_loc8_];
                  _loc9_.lv = Math.floor(_loc6_[_loc8_] / 1000);
                  _loc9_.lc = _loc9_.lv;
                  _loc9_.state = "a";
                  if(param4[_loc8_] == 0)
                  {
                     _loc7_[_loc8_] = GetLevelCap(_loc9_.lv);
                     _loc9_.lc = _loc7_[_loc8_];
                  }
                  else
                  {
                     _loc7_[_loc8_] = -1;
                     _loc9_.lc = _loc7_[_loc8_];
                  }
                  earnedHero.push(_loc11_);
               }
               else if(_loc7_[_loc8_] != null && _loc7_[_loc8_] > 0 && param4[_loc8_] != undefined && param4[_loc8_] > 0)
               {
                  _loc7_[_loc8_] = -1;
                  _loc9_.lc = _loc7_[_loc8_];
               }
            }
         }
         so.data["pow_c"] = _loc6_;
         so.data["pow_lc"] = _loc7_;
         CountHeroNo();
         if(!full_version && param5 == 1)
         {
            full_version = param5 == 1;
            so.data["full_version"] = full_version;
         }
         if(act_reached >= 1 && total_win < 10)
         {
            total_win = 10;
         }
         if(act_reached >= 2 && total_win < 32)
         {
            total_win = 32;
         }
         if(act_reached >= 3 && total_win < 70)
         {
            total_win = 70;
         }
         if(act_reached >= 4 && total_win < 124)
         {
            total_win = 124;
         }
         if(act_reached >= 4 && total_win < 179)
         {
            total_win = 179;
         }
         if(act_reached >= 6 && total_win < 237)
         {
            total_win = 237;
         }
         if(act_reached >= 7 && total_win < 303)
         {
            total_win = 303;
         }
         so.data["total_win"] = total_win;
         so.flush();
      }
   }
}

