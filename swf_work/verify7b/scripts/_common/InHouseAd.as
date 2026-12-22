package _common
{
   import flash.display.BitmapData;
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class InHouseAd
   {
      
      public static var so:SharedObject;
      
      // method body index: 531 method index: 531
      public static var ver:int = // method body index: 531 method index: 531
      0;
      
      public static var bmp_URLs:Array = // method body index: 531 method index: 531
      [];
      
      public static var land_URLs:Array = // method body index: 531 method index: 531
      [];
      
      public static var isAvailable:Boolean = // method body index: 531 method index: 531
      false;
      
      public static var show_i:int = // method body index: 531 method index: 531
      0;
      
      public function InHouseAd()
      {
         // method body index: 542 method index: 542
         super();
      }
      
      public static function init(param1:SharedObject) : void
      {
         // method body index: 532 method index: 532
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         so = param1;
         _loc2_ = so.data["iha"] as Array;
         if(so.data["iha"] != undefined)
         {
            _loc3_ = 2;
            while(_loc3_ < _loc2_.length)
            {
               bmp_URLs[Math.floor((_loc3_ - 2) / 2)] = _loc2_[_loc3_].toString();
               land_URLs[Math.floor((_loc3_ - 2) / 2)] = _loc2_[_loc3_ + 1].toString();
               _loc3_ += 2;
            }
            if(_loc2_[0] != null)
            {
               show_i = _loc2_[0];
            }
            else
            {
               show_i = Math.floor(Math.random() * land_URLs.length);
            }
            if(_loc2_[1] != null)
            {
               ver = _loc2_[1];
            }
         }
         if(land_URLs.length > 0)
         {
            isAvailable = true;
         }
      }
      
      public static function ClearVer() : void
      {
         // method body index: 533 method index: 533
         var _loc1_:Array = null;
         _loc1_ = so.data["iha"] as Array;
         if(so.data["iha"] != undefined)
         {
            _loc1_[1] = 0;
            so.data["iha"] = _loc1_;
            so.flush();
         }
         if(_loc1_ != null)
         {
            ver = _loc1_[1];
         }
      }
      
      public static function Save() : void
      {
         // method body index: 534 method index: 534
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         _loc2_ = [];
         _loc2_[0] = show_i;
         _loc2_[1] = ver;
         _loc1_ = 0;
         while(_loc1_ < bmp_URLs.length)
         {
            _loc2_.push(bmp_URLs[_loc1_] as String);
            _loc2_.push(land_URLs[_loc1_] as String);
            _loc1_++;
         }
         so.data["iha"] = _loc2_;
         so.flush();
         if(land_URLs.length > 0)
         {
            isAvailable = true;
         }
         else
         {
            isAvailable = false;
         }
      }
      
      public static function PrepareNextAd() : void
      {
         // method body index: 535 method index: 535
         ++show_i;
         if(show_i >= land_URLs.length)
         {
            show_i = 0;
         }
         Save();
         PicLoad.Load(bmp_URLs[show_i]);
      }
      
      public static function CurrentAdReady() : Boolean
      {
         // method body index: 536 method index: 536
         if(!isAvailable)
         {
            return false;
         }
         if(bmp_URLs[show_i] == null)
         {
            return false;
         }
         if(PicLoad.bmp[bmp_URLs[show_i] as String] as BitmapData != null)
         {
            return true;
         }
         if(!(PicLoad.bmp[bmp_URLs[show_i] as String] == "error" || PicLoad.bmp[bmp_URLs[show_i] as String] == "loading"))
         {
            PicLoad.Load(bmp_URLs[show_i]);
         }
         return false;
      }
      
      public static function CurrentError() : Boolean
      {
         // method body index: 537 method index: 537
         if(bmp_URLs[show_i] != null && PicLoad.bmp[bmp_URLs[show_i] as String] == "error")
         {
            PicLoad.bmp[bmp_URLs[show_i] as String] = null;
            return true;
         }
         return false;
      }
      
      public static function GetPicIfLoaded() : BitmapData
      {
         // method body index: 538 method index: 538
         var _loc1_:BitmapData = null;
         if(PicLoad.bmp[bmp_URLs[show_i] as String] as BitmapData != null)
         {
            _loc1_ = PicLoad.bmp[bmp_URLs[show_i] as String] as BitmapData;
            PicLoad.bmp[bmp_URLs[show_i] as String] = null;
            return _loc1_;
         }
         return null;
      }
      
      public static function GetLink() : String
      {
         // method body index: 539 method index: 539
         return land_URLs[show_i] as String;
      }
      
      public static function PicLoadError() : Boolean
      {
         // method body index: 540 method index: 540
         if(PicLoad.bmp[bmp_URLs[show_i] as String] is String && PicLoad.bmp[bmp_URLs[show_i] as String] as String == "error")
         {
            return true;
         }
         return false;
      }
      
      public static function ClickAd() : void
      {
         // method body index: 541 method index: 541
         var _loc1_:URLRequest = new URLRequest(land_URLs[show_i] as String);
         navigateToURL(_loc1_);
      }
   }
}

