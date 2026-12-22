package Data
{
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Rectangle;
   
   public class MapGadget
   {
      
      // method body index: 508 method index: 508
      public static const this_width:int = // method body index: 508 method index: 508
      340;
      
      public static const this_height:int = // method body index: 508 method index: 508
      120;
      
      public static const this_height_25:int = // method body index: 508 method index: 508
      this_height * 0.25;
      
      public static const this_height_75:int = // method body index: 508 method index: 508
      this_height * 0.75;
      
      public static var bm:BitmapData = // method body index: 508 method index: 508
      null;
      
      public static var bm0:BitmapData = // method body index: 508 method index: 508
      null;
      
      public static var bmNew:BitmapData = // method body index: 508 method index: 508
      null;
      
      public static var r1:Rectangle = // method body index: 508 method index: 508
      new Rectangle(0,0,this_width,this_height);
      
      public static var r2:Rectangle = // method body index: 508 method index: 508
      new Rectangle(1,1,this_width - 1,this_height - 1);
      
      public function MapGadget()
      {
         // method body index: 513 method index: 513
         super();
      }
      
      public static function OnLoad() : void
      {
         // method body index: 509 method index: 509
         bm = new BitmapData(this_width,this_height,true,0);
         bmNew = new BitmapData(this_width,this_height,true,0);
         bm0 = new BitmapData(this_width,this_height,true,0);
         ClearMap();
      }
      
      public static function ClearMap() : void
      {
         // method body index: 510 method index: 510
         bm0.fillRect(r1,0);
         bm0.fillRect(r1,2583691263);
         bm0.fillRect(r2,858993459);
         bm.fillRect(r1,0);
         bm.draw(bm0);
         bmNew.fillRect(r1,0);
         bmNew.draw(bm0);
      }
      
      public static function ClearMap0() : void
      {
         // method body index: 511 method index: 511
         bm.fillRect(r1,0);
         bm.draw(bmNew);
         bmNew.fillRect(r1,0);
         bmNew.draw(bm0);
      }
      
      public static function InitMiniMapBg(param1:Bg) : void
      {
         // method body index: 512 method index: 512
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Bg_obs = null;
         var _loc9_:Bg_obsPt = null;
         var _loc10_:Shape = null;
         var _loc11_:Bg_layer = null;
         bm0.fillRect(r1,858993459);
         if(param1.id.substr(0,7) == "battle2")
         {
            bm0.fillRect(new Rectangle(0,0,this_width,Math.ceil(this_height * 0.35)),2904892709);
            bm0.fillRect(new Rectangle(0,this_height * 0.97,this_width,Math.ceil(this_height * 0.03)),2904892709);
         }
         else if(param1.obsCam != null && param1.obsCam.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.obsCam.length)
            {
               _loc8_ = param1.obsCam[_loc2_] as Bg_obs;
               if(!_loc8_.stand)
               {
                  _loc10_ = new Shape();
                  _loc10_.graphics.beginFill(2434341,0.6);
                  _loc3_ = 0;
                  while(_loc3_ < _loc8_.pt.length)
                  {
                     _loc9_ = _loc8_.pt[_loc3_] as Bg_obsPt;
                     _loc4_ = _loc9_.x;
                     _loc5_ = _loc9_.y;
                     if(_loc9_.t == 7 || _loc9_.t == 4 || _loc9_.t == 1)
                     {
                        _loc4_ -= 480 + 30;
                     }
                     else if(_loc9_.t == 9 || _loc9_.t == 6 || _loc9_.t == 3)
                     {
                        _loc4_ += 480 + 30;
                     }
                     if(_loc9_.t == 7 || _loc9_.t == 8 || _loc9_.t == 9)
                     {
                        _loc5_ -= 270 + 30;
                     }
                     else if(_loc9_.t == 1 || _loc9_.t == 2 || _loc9_.t == 3)
                     {
                        _loc5_ += 270 + 30;
                     }
                     _loc6_ = _loc4_ / (param1.w * 2) * this_width;
                     _loc7_ = _loc5_ / (param1.h * 2) * this_height_75 + this_height_25;
                     if(_loc3_ == 0)
                     {
                        _loc10_.graphics.moveTo(_loc6_,_loc7_);
                     }
                     else
                     {
                        _loc10_.graphics.lineTo(_loc6_,_loc7_);
                     }
                     _loc3_++;
                  }
                  _loc10_.graphics.endFill();
                  bm0.draw(_loc10_);
               }
               _loc2_++;
            }
         }
         _loc2_ = 0;
         while(_loc2_ < param1.layer.length)
         {
            _loc11_ = param1.layer[_loc2_] as Bg_layer;
            if(_loc11_.isItem && (_loc11_.id == "gate" || _loc11_.id == "fence"))
            {
               _loc6_ = _loc11_.x / param1.w * this_width;
               _loc7_ = _loc11_.z / param1.botY * this_height_75 + this_height_25;
               bm0.fillRect(new Rectangle(_loc6_ - 4,_loc7_ - 1,8,2),4283902208);
               bm0.fillRect(new Rectangle(_loc6_ - 1,_loc7_ - 4,2,8),4283902208);
            }
            else if(_loc11_.isItem && _loc11_.id == "goldmine")
            {
               _loc6_ = _loc11_.x / param1.w * this_width;
               _loc7_ = _loc11_.z / param1.botY * this_height_75 + this_height_25;
               bm0.fillRect(new Rectangle(_loc6_ - 4,_loc7_ - 8 * (param1.h / 2296) - 3,12,9),4294967040);
            }
            else if(_loc11_.isItem && _loc11_.id == "camp")
            {
               _loc6_ = _loc11_.x / param1.w * this_width;
               _loc7_ = _loc11_.z / param1.botY * this_height_75 + this_height_25;
               bm0.fillRect(new Rectangle(_loc6_ - 4,_loc7_ - 8 * (param1.h / 2296) - 3,12,9),4294937851);
            }
            else if(_loc11_.isItem && _loc11_.id == "castle")
            {
               _loc6_ = _loc11_.x / param1.w * this_width;
               _loc7_ = _loc11_.z / param1.botY * this_height_75 + this_height_25;
               bm0.fillRect(new Rectangle(_loc6_ - 6,_loc7_ - 2 * (param1.h / 2296),20,16),4288914339);
            }
            _loc2_++;
         }
         bm0.fillRect(new Rectangle(0,0,this_width,Math.ceil(this_height_25)),2904892709);
         _loc10_ = new Shape();
         _loc10_.graphics.lineStyle(1,16777215,0.56);
         _loc10_.graphics.drawRect(0,0,this_width - 1,this_height - 1);
         bm0.draw(_loc10_);
         bm.fillRect(r1,0);
         bm.draw(bm0);
         bmNew.fillRect(r1,0);
         bmNew.draw(bm0);
      }
   }
}

