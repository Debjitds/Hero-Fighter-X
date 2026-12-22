package _common
{
   import Data.Global;
   import flash.utils.getTimer;
   import mx.rpc.events.FaultEvent;
   import mx.rpc.events.ResultEvent;
   import mx.rpc.http.HTTPService;
   
   public class HTTP
   {
      
      internal static var tempxml:XML;
      
      public static var temp_date:Date;
      
      public static var i:int;
      
      public static var tt:uint;
      
      public static var mx:int;
      
      public static var temp_min:int;
      
      public static var tempObj:Object;
      
      // method body index: 347 method index: 347
      public static var SYS_maintain:Boolean = // method body index: 347 method index: 347
      false;
      
      public static var SYS_upgrade:Boolean = // method body index: 347 method index: 347
      false;
      
      public static var urlbase:String = // method body index: 347 method index: 347
      "http://herofighterx.com/1.05/";
      
      public static const timeoutvalue:uint = // method body index: 347 method index: 347
      30000;
      
      public static var retrial:int = // method body index: 347 method index: 347
      0;
      
      public static const retrial_MAX:int = // method body index: 347 method index: 347
      3;
      
      public static var create_ac_send_time:uint = // method body index: 347 method index: 347
      0;
      
      public static var heartbeat_send_time:uint = // method body index: 347 method index: 347
      0;
      
      public static var wanted_cancel_save:Boolean = // method body index: 347 method index: 347
      false;
      
      public static var log_no:int = // method body index: 347 method index: 347
      0;
      
      public static var connecting:Array = // method body index: 347 method index: 347
      [];
      
      public static var error:Array = // method body index: 347 method index: 347
      [];
      
      public static var send_time:Array = // method body index: 347 method index: 347
      [];
      
      public static var trial:Array = // method body index: 347 method index: 347
      [];
      
      public static const request_invite_code:int = // method body index: 347 method index: 347
      1;
      
      public static const request_name_change:int = // method body index: 347 method index: 347
      2;
      
      public static const submit_by_code:int = // method body index: 347 method index: 347
      3;
      
      public static const heart_beat:int = // method body index: 347 method index: 347
      4;
      
      public static const op_code:int = // method body index: 347 method index: 347
      5;
      
      public static const op_save:int = // method body index: 347 method index: 347
      6;
      
      public static const op_load:int = // method body index: 347 method index: 347
      7;
      
      public static var tempArray:Array = // method body index: 347 method index: 347
      [];
      
      public function HTTP()
      {
         // method body index: 365 method index: 365
         super();
      }
      
      public static function log(param1:String) : void
      {
         // method body index: 348 method index: 348
      }
      
      public static function Check_Resend(param1:int) : void
      {
         // method body index: 349 method index: 349
         tt = timeoutvalue;
         if(param1 == heart_beat)
         {
            tt *= 30;
         }
         mx = 30;
         if(error[param1])
         {
            if(getTimer() > send_time[param1] + tt * trial[param1] || getTimer() > send_time[param1] + tt * mx)
            {
               Send(param1);
            }
         }
         else if(connecting[param1] == true)
         {
            if(getTimer() > send_time[param1] + tt * trial[param1] || getTimer() > send_time[param1] + tt * mx)
            {
               connecting[param1] = false;
               Send(param1);
            }
         }
         else if(connecting[param1] == null || !connecting[param1])
         {
            Send(param1);
         }
      }
      
      public static function Send(param1:int) : void
      {
         // method body index: 350 method index: 350
         var _loc4_:int = 0;
         var _loc5_:HTTPService = null;
         if(Global.invite_code == "" && param1 != request_invite_code)
         {
            return;
         }
         if(connecting[param1] == true && error[param1] == false)
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         connecting[param1] = true;
         if(trial[param1] == null)
         {
            trial[param1] = 1;
         }
         else
         {
            ++trial[param1];
         }
         error[param1] = false;
         _loc5_ = new HTTPService();
         _loc5_.method = "POST";
         _loc5_.resultFormat = "xml";
         if(param1 == request_invite_code)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Invite_Code_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Invite_Code_Fault);
            _loc3_ = Math.floor(100000 + Math.random() * 99999);
            _loc4_ = 0;
            i = 0;
            while(i < Global.player_id.length - 1)
            {
               _loc4_ += new int(Global.player_id.substr(i,3)) * (20 - i);
               i += 3;
            }
            _loc4_ += _loc3_;
            _loc5_.url = urlbase + "create.php?id=" + Global.player_id + "&o=" + (Global.android_version ? "a" : "i") + "&v=1&dv=" + Global.dv + "&r=" + _loc3_ + (_loc4_ % 20479).toString(16) + "&rr=" + Math.floor(Math.random() * 99999999);
            _loc5_.send();
         }
         else if(param1 == request_name_change)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Name_Change_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Name_Change_Fault);
            _loc3_ = Math.floor(100000 + Math.random() * 99999);
            _loc4_ = 0;
            i = 0;
            while(i < Global.player_id.length - 1)
            {
               _loc4_ += new int(Global.player_id.substr(i,3)) * (23 - i);
               i += 3;
            }
            _loc4_ += _loc3_;
            _loc5_.url = urlbase + "name.php?id=" + Global.player_id + "&n=" + encodeURIComponent(Global.player_name) + "&r=" + _loc3_ + (_loc4_ % 37061).toString(16) + "&rr=" + Math.floor(Math.random() * 99999999);
            _loc5_.send();
         }
         else if(param1 == submit_by_code)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Submit_By_Code_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Submit_By_Code_Fault);
            _loc3_ = Math.floor(100000 + Math.random() * 99999);
            _loc4_ = 0;
            i = 0;
            while(i < Global.player_id.length - 1)
            {
               _loc4_ += new int(Global.player_id.substr(i,3)) * (22 - i);
               i += 3;
            }
            _loc4_ += _loc3_;
            _loc4_ = _loc4_ + parseInt(Global.by_code_submitting,10) * 1;
            _loc5_.url = urlbase + "by.php?l=" + Global.lang + "&id=" + Global.player_id + "&c=" + Global.by_code_submitting + "&r=" + _loc3_ + (_loc4_ % 36709).toString(16) + "&rr=" + Math.floor(Math.random() * 99999999);
            _loc5_.send();
         }
         else if(param1 == heart_beat)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Heart_Beat_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Heart_Beat_Fault);
            _loc3_ = Math.floor(100000 + Math.random() * 99999);
            _loc4_ = 0;
            i = 0;
            while(i < Global.player_id.length - 1)
            {
               _loc4_ += new int(Global.player_id.substr(i,3)) * (21 - i);
               i += 3;
            }
            _loc4_ += _loc3_;
            temp_min = Math.round(Global.total_min);
            _loc4_ += temp_min * 3;
            _loc4_ = _loc4_ + Global.total_day * 827;
            _loc4_ = _loc4_ + Global.total_training * 557;
            _loc4_ = _loc4_ + Global.total_win * 379;
            _loc4_ = _loc4_ + Global.total_lose * 373;
            _loc4_ = _loc4_ + Global.act_reached * 449;
            _loc4_ = _loc4_ + Global.update_u % 359 * 7;
            _loc5_.url = urlbase + "beat.php?l=" + Global.lang + "&id=" + Global.player_id + "&m=" + temp_min + "&td=" + Global.total_day + "&tt=" + Global.total_training + "&tw=" + Global.total_win + "&tl=" + Global.total_lose + "&actr=" + Global.act_reached + "&hard=" + Global.need_hard_beat + "&u=" + Global.update_u + "&r=" + _loc3_ + (_loc4_ % 36637).toString(16) + "&rr=" + Math.floor(Math.random() * 99999999) + "&av=" + InHouseAd.ver + "&an=" + Announcement.ver + "&os=" + (Global.android_version ? "0" : "1");
            _loc5_.send();
         }
         else if(param1 == op_code)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Op_Code_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Op_Code_Fault);
            _loc5_.url = urlbase + "op.php?l=" + Global.lang + "&id=" + Global.player_id + "&k=" + Global.op_key + "&c=" + Global.invite_code + (wanted_cancel_save ? "&wc=1" : "") + "&op=check";
            wanted_cancel_save = false;
            Global.op_failed_reason = "";
            _loc5_.send();
         }
         else if(param1 == op_save)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Op_Save_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Op_Save_Fault);
            _loc5_.url = urlbase + "op.php?l=" + Global.lang + "&id=" + Global.player_id + "&k=" + Global.op_key + "&c=" + Global.invite_code + "&op=save" + Global.HTTPSaveString();
            Global.op_failed_reason = "";
            _loc5_.send();
         }
         else if(param1 == op_load)
         {
            _loc5_.addEventListener(ResultEvent.RESULT,Op_Load_Result);
            _loc5_.addEventListener(FaultEvent.FAULT,Op_Load_Fault);
            _loc5_.url = urlbase + "op.php?l=" + Global.lang + "&id=" + Global.player_id + "&k=" + Global.op_key + "&c=" + Global.invite_code + "&op=load";
            Global.op_failed_reason = "";
            _loc5_.send();
         }
         temp_date = new Date();
         send_time[param1] = getTimer();
      }
      
      internal static function Heart_Beat_Result(param1:ResultEvent) : void
      {
         // method body index: 351 method index: 351
         var _id:String = null;
         var event:ResultEvent = param1;
         temp_date = new Date();
         var t:int = heart_beat;
         connecting[t] = false;
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.av != undefined)
            {
               InHouseAd.ver = int(tempxml.av);
               InHouseAd.bmp_URLs = [];
               InHouseAd.land_URLs = [];
               if(tempxml.ad != undefined)
               {
                  i = 0;
                  while(i < tempxml.ad.length())
                  {
                     if(tempxml.ad[i] != undefined)
                     {
                        InHouseAd.bmp_URLs[i] = tempxml.ad[i].b.toString();
                        InHouseAd.land_URLs[i] = tempxml.ad[i].l.toString();
                     }
                     ++i;
                  }
               }
               InHouseAd.show_i = Math.floor(Math.random() * InHouseAd.land_URLs.length);
               InHouseAd.Save();
            }
            if(tempxml.nv != undefined)
            {
               Announcement.ver = int(tempxml.nv);
               Announcement.texts = [];
               Announcement.links = [];
               Announcement.land_URLs = [];
               if(tempxml.an != undefined)
               {
                  i = 0;
                  while(i < tempxml.an.length())
                  {
                     if(tempxml.an[i] != undefined)
                     {
                        Announcement.texts[i] = tempxml.an[i].t.toString();
                        Announcement.links[i] = tempxml.an[i].n.toString();
                        Announcement.land_URLs[i] = tempxml.an[i].l.toString();
                     }
                     ++i;
                  }
               }
               Announcement.show_i = 0;
               Announcement.Save();
            }
            if(tempxml.succ != undefined)
            {
               if(tempxml.v != undefined)
               {
                  Global.get_ver = new int(tempxml.v);
               }
               if(tempxml.hard != undefined)
               {
                  Global.need_hard_beat = 0;
                  Global.SaveHardBeat();
               }
               if(tempxml.rf != undefined)
               {
                  tempArray = [];
                  i = 0;
                  while(i < tempxml.rf.length())
                  {
                     tempObj = {
                        "n":tempxml.rf[i].n.toString(),
                        "a":new int(tempxml.rf[i].a),
                        "c":new int(tempxml.rf[i].c),
                        "u":0
                     };
                     if(Global.referrals["c" + tempObj.c] != null)
                     {
                        tempObj.u = Global.referrals["c" + tempObj.c].u;
                     }
                     tempArray["c" + tempObj.c] = tempObj;
                     ++i;
                  }
                  for(_id in tempArray)
                  {
                     tempObj = tempArray[_id];
                  }
                  Global.SetGlobalReferrals(tempArray);
                  Global.referral_list_updated = true;
               }
               Global.heart_beat_failed_reason = "";
               trial[t] = 0;
               Global.SetUpdate_u(new int(tempxml.u));
               Global.SetNextBeatTime();
            }
            else if(tempxml.fail != undefined)
            {
               Global.heart_beat_failed_reason = tempxml.fail.toString();
               Global.SetNextBeatTime();
            }
            else
            {
               Heart_Beat_Fault(null);
               Global.SetNextBeatTime();
            }
         }
         catch(error:Error)
         {
            Heart_Beat_Fault(null);
         }
      }
      
      internal static function Heart_Beat_Fault(param1:FaultEvent) : void
      {
         // method body index: 352 method index: 352
         temp_date = new Date();
         var _loc2_:int = heart_beat;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Invite_Code_Result(param1:ResultEvent) : void
      {
         // method body index: 353 method index: 353
         var event:ResultEvent = param1;
         temp_date = new Date();
         var t:int = request_invite_code;
         connecting[t] = false;
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.succ != undefined)
            {
               trial[t] = 0;
               Global.SetUpdate_u(new int(tempxml.u));
               Global.SetNextBeatTime();
               Global.SetInviteCode(tempxml.c.toString());
            }
            else
            {
               Invite_Code_Fault(null);
            }
         }
         catch(error:Error)
         {
            Invite_Code_Fault(null);
         }
      }
      
      internal static function Invite_Code_Fault(param1:FaultEvent) : void
      {
         // method body index: 354 method index: 354
         temp_date = new Date();
         var _loc2_:int = request_invite_code;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Name_Change_Result(param1:ResultEvent) : void
      {
         // method body index: 355 method index: 355
         var event:ResultEvent = param1;
         var t:int = request_name_change;
         connecting[t] = false;
         temp_date = new Date();
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.succ != undefined)
            {
               trial[t] = 0;
               Global.NameReceivedByServer();
            }
            else
            {
               Name_Change_Fault(null);
            }
         }
         catch(error:Error)
         {
            Name_Change_Fault(null);
         }
      }
      
      internal static function Name_Change_Fault(param1:FaultEvent) : void
      {
         // method body index: 356 method index: 356
         temp_date = new Date();
         var _loc2_:int = request_name_change;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Submit_By_Code_Result(param1:ResultEvent) : void
      {
         // method body index: 357 method index: 357
         var event:ResultEvent = param1;
         var t:int = submit_by_code;
         connecting[t] = false;
         temp_date = new Date();
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.succ != undefined)
            {
               trial[t] = 0;
               Global.ReferralCodeSubmitted(tempxml.c.toString());
            }
            else if(tempxml.fail != undefined)
            {
               Global.ReferralCodeSubmitFailed(tempxml.fail.toString());
            }
            else
            {
               Submit_By_Code_Fault(null);
            }
         }
         catch(error:Error)
         {
            Submit_By_Code_Fault(null);
         }
      }
      
      internal static function Submit_By_Code_Fault(param1:FaultEvent) : void
      {
         // method body index: 358 method index: 358
         temp_date = new Date();
         var _loc2_:int = submit_by_code;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Op_Code_Fault(param1:FaultEvent) : void
      {
         // method body index: 359 method index: 359
         temp_date = new Date();
         var _loc2_:int = op_code;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Op_Save_Fault(param1:FaultEvent) : void
      {
         // method body index: 360 method index: 360
         temp_date = new Date();
         var _loc2_:int = op_save;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Op_Code_Result(param1:ResultEvent) : void
      {
         // method body index: 361 method index: 361
         var _cc:int = 0;
         var _code:int = 0;
         var _act:int = 0;
         var i:int = 0;
         var _stg:Array = null;
         var _lv:Array = null;
         var _lc:Array = null;
         var _full:int = 0;
         var _cc0:int = 0;
         var event:ResultEvent = param1;
         temp_date = new Date();
         var t:int = op_code;
         connecting[t] = false;
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.succ != undefined)
            {
               Global.op_failed_reason = "";
               trial[t] = 0;
               if(tempxml.a != undefined)
               {
                  Global.server_op_state = tempxml.a;
                  if((tempxml.a == "tosave" || tempxml.a == "saved" || tempxml.a == "x_save") && !Global.saved_hold)
                  {
                     HTTP.Send(HTTP.op_save);
                     Global.server_op_state = "tosave";
                  }
                  else if(tempxml.a == "x_save" && Global.saved_hold)
                  {
                     Global.saved_hold = false;
                     Global.SaveSavedHold();
                  }
                  else if(tempxml.a == "toload")
                  {
                     Global.toload = 1;
                  }
                  else if(tempxml.a == "toearn")
                  {
                     _cc = 0;
                     _code = new int(tempxml.code);
                     _cc += _code * 463;
                     _act = new int(tempxml.act);
                     _stg = [];
                     i = 0;
                     while(i < tempxml.stg.length())
                     {
                        _stg[i + 1] = new int(tempxml.stg[i]);
                        i++;
                     }
                     _lv = [];
                     i = 0;
                     while(i < tempxml.lv.length())
                     {
                        _lv[i] = new int(tempxml.lv[i]);
                        _cc += _lv[i] * (i % 5);
                        i++;
                     }
                     _lc = [];
                     i = 0;
                     while(i < tempxml.lc.length())
                     {
                        _lc[i] = new int(tempxml.lc[i]);
                        _cc += _lc[i] * (6 - i % 6);
                        i++;
                     }
                     _full = int(tempxml.full);
                     _cc += _full * 643;
                     _cc %= 983;
                     _cc0 = int(tempxml.cc);
                     if(_cc0 != _cc)
                     {
                        Global.server_op_state = "";
                        Global.op_failed_reason = "Error code #93";
                        Op_Code_Fault(null);
                     }
                     else
                     {
                        if(_full == 4096)
                        {
                           _full = 0;
                           Global.isAdmin = true;
                           Global.SaveIsAdmin();
                        }
                        Global.EarnGameProgress(_act,_stg,_lv,_lc,_full);
                     }
                  }
               }
            }
            else if(tempxml.fail != undefined)
            {
               Global.op_failed_reason = tempxml.fail.toString();
               Op_Code_Fault(null);
            }
            else
            {
               Op_Code_Fault(null);
            }
         }
         catch(error:Error)
         {
            Op_Code_Fault(null);
         }
      }
      
      internal static function Op_Save_Result(param1:ResultEvent) : void
      {
         // method body index: 362 method index: 362
         var event:ResultEvent = param1;
         temp_date = new Date();
         var t:int = op_save;
         connecting[t] = false;
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.succ != undefined)
            {
               if(tempxml.a == "saved")
               {
                  Global.SaveOpKey();
                  Global.saved_hold = true;
                  Global.SaveSavedHold();
               }
               Global.op_failed_reason = "";
               trial[t] = 0;
            }
            else if(tempxml.fail != undefined)
            {
               Global.op_failed_reason = tempxml.fail.toString();
               Op_Save_Fault(null);
            }
            else
            {
               Op_Save_Fault(null);
            }
         }
         catch(error:Error)
         {
            Op_Save_Fault(null);
         }
      }
      
      internal static function Op_Load_Fault(param1:FaultEvent) : void
      {
         // method body index: 363 method index: 363
         temp_date = new Date();
         var _loc2_:int = op_load;
         error[_loc2_] = true;
         connecting[_loc2_] = false;
      }
      
      internal static function Op_Load_Result(param1:ResultEvent) : void
      {
         // method body index: 364 method index: 364
         var _cc:int = 0;
         var _code:int = 0;
         var _id:String = null;
         var _act:int = 0;
         var _key:int = 0;
         var i:int = 0;
         var _stg:Array = null;
         var _lv:Array = null;
         var _lc:Array = null;
         var _card:Array = null;
         var _last_lv:int = 0;
         var _win:int = 0;
         var _lose:int = 0;
         var _min:int = 0;
         var _day:int = 0;
         var _train:int = 0;
         var _gems:int = 0;
         var _full:int = 0;
         var _cc0:int = 0;
         var event:ResultEvent = param1;
         temp_date = new Date();
         var t:int = op_load;
         connecting[t] = false;
         try
         {
            tempxml = new XML(event.result.toString());
            if(tempxml.succ != undefined)
            {
               Global.op_failed_reason = "";
               if(tempxml.a == "loaded")
               {
                  if(tempxml.full == 1 && !Global.full_version)
                  {
                     if(Global.lang == "b5")
                     {
                        Global.op_failed_reason = "抱歉，載入進度失敗，完全版的進度必須\n在「已升級完全版」的裝置上才能被載入。";
                     }
                     else
                     {
                        Global.op_failed_reason = "Sorry. Game progress import failed.\nYou need a \'full version upgraded\' device to import a \'full version\' game progress.";
                     }
                     Op_Load_Fault(null);
                  }
                  else
                  {
                     Global.server_op_state = tempxml.a;
                     _cc = 0;
                     _code = new int(tempxml.code);
                     _cc += _code * 463;
                     _id = tempxml.id;
                     _act = new int(tempxml.act);
                     _key = new int(tempxml.k);
                     _stg = [];
                     i = 0;
                     while(i < tempxml.stg.length())
                     {
                        _stg[i + 1] = new int(tempxml.stg[i]);
                        i++;
                     }
                     _lv = [];
                     i = 0;
                     while(i < tempxml.lv.length())
                     {
                        _lv[i] = new int(tempxml.lv[i]);
                        _cc += _lv[i] * (i % 5);
                        i++;
                     }
                     _lc = [];
                     i = 0;
                     while(i < tempxml.lc.length())
                     {
                        _lc[i] = new int(tempxml.lc[i]);
                        _cc += _lc[i] * (6 - i % 6);
                        i++;
                     }
                     _card = [];
                     i = 0;
                     while(i < tempxml.cd.length())
                     {
                        _card[i] = new int(tempxml.cd[i]);
                        _cc += _card[i] * (3 - i % 3);
                        i++;
                     }
                     _last_lv = int(tempxml.last_lv);
                     _win = int(tempxml.win);
                     _lose = int(tempxml.lose);
                     _min = int(tempxml.min);
                     _day = int(tempxml.day);
                     _train = int(tempxml.train);
                     _gems = int(tempxml.gems);
                     _full = int(tempxml.full);
                     _cc += _gems * 59;
                     _cc += _full * 643;
                     _cc += _key;
                     _cc %= 983;
                     _cc0 = int(tempxml.cc);
                     if(_cc0 != _cc)
                     {
                        Global.server_op_state = "";
                        Global.op_failed_reason = "Error code #92";
                        Op_Load_Fault(null);
                     }
                     else
                     {
                        if(_full == 4096)
                        {
                           _full = 0;
                           Global.isAdmin = true;
                           Global.SaveIsAdmin();
                        }
                        Global.ReplaceGameProgress(_id,_act,_stg,_lv,_lc,_card,_last_lv,_win,_lose,_min,_day,_train,_gems,_full,_code);
                     }
                  }
               }
               trial[t] = 0;
            }
            else if(tempxml.fail != undefined)
            {
               Global.op_failed_reason = tempxml.fail.toString();
               Op_Load_Fault(null);
            }
            else
            {
               Op_Load_Fault(null);
            }
         }
         catch(error:Error)
         {
            Op_Load_Fault(null);
         }
      }
   }
}

