package _common
{
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class Announcement
   {
      
      public static var so:SharedObject;
      
      // method body index: 367 method index: 367
      public static var ver:int = // method body index: 367 method index: 367
      0;
      
      public static var texts:Array = // method body index: 367 method index: 367
      [];
      
      public static var links:Array = // method body index: 367 method index: 367
      [];
      
      public static var land_URLs:Array = // method body index: 367 method index: 367
      [];
      
      public static var isAvailable:Boolean = // method body index: 367 method index: 367
      false;
      
      public static var show_i:int = // method body index: 367 method index: 367
      0;
      
      public function Announcement()
      {
         // method body index: 374 method index: 374
         super();
      }
      
      public static function init(param1:SharedObject) : void
      {
         // method body index: 368 method index: 368
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         so = param1;
         _loc2_ = so.data["ann"] as Array;
         if(so.data["ann"] != undefined)
         {
            _loc3_ = 2;
            while(_loc3_ < _loc2_.length)
            {
               texts[Math.floor((_loc3_ - 2) / 3)] = _loc2_[_loc3_].toString();
               links[Math.floor((_loc3_ - 2) / 3)] = _loc2_[_loc3_ + 1].toString();
               land_URLs[Math.floor((_loc3_ - 2) / 3)] = _loc2_[_loc3_ + 2].toString();
               _loc3_ += 3;
            }
            if(_loc2_[0] != null)
            {
               show_i = _loc2_[0];
            }
            else
            {
               show_i = 0;
            }
            if(_loc2_[1] != null)
            {
               ver = _loc2_[1];
            }
         }
         if(texts.length > 0)
         {
            isAvailable = true;
         }
      }
      
      public static function ClearVer() : void
      {
         // method body index: 369 method index: 369
         var _loc1_:Array = null;
         _loc1_ = so.data["ann"] as Array;
         if(so.data["ann"] != undefined)
         {
            _loc1_[1] = 0;
            so.data["ann"] = _loc1_;
            so.flush();
         }
         if(_loc1_ != null)
         {
            ver = _loc1_[1];
         }
      }
      
      public static function Save() : void
      {
         // method body index: 370 method index: 370
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         _loc2_ = [];
         _loc2_[0] = show_i;
         _loc2_[1] = ver;
         _loc1_ = 0;
         while(_loc1_ < texts.length)
         {
            _loc2_.push(texts[_loc1_] as String);
            _loc2_.push(links[_loc1_] as String);
            _loc2_.push(land_URLs[_loc1_] as String);
            _loc1_++;
         }
         so.data["ann"] = _loc2_;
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
      
      public static function Next() : void
      {
         // method body index: 371 method index: 371
         ++show_i;
         Save();
      }
      
      public static function GetLink() : String
      {
         // method body index: 372 method index: 372
         return land_URLs[show_i] as String;
      }
      
      public static function Click() : void
      {
         // method body index: 373 method index: 373
         var _loc1_:URLRequest = new URLRequest(land_URLs[show_i] as String);
         navigateToURL(_loc1_);
      }
   }
}

