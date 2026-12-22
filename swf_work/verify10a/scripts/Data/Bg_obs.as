package Data
{
   public class Bg_obs
   {
      
      public var pt:Array = // method body index: 629 method index: 634
      new Array();
      
      public var x:int;
      
      public var x2:int;
      
      public var y:int;
      
      public var y2:int;
      
      public var stand:Boolean = false;
      
      public var h:int = 9999;
      
      public var id:String = "";
      
      public function Bg_obs()
      {
         // method body index: 629 method index: 634
         super();
      }
      
      public function SetAttributes(param1:Bg_obsEdit, param2:int, param3:Array) : void
      {
         // method body index: 630 method index: 635
         var _loc4_:int = 0;
         var _loc8_:Bg_obsPt = null;
         var _loc9_:Bg_obsPt = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Bg_layerGroup = null;
         this.id = param1.id;
         _loc4_ = 0;
         while(_loc4_ < param3.length)
         {
            if(param1.groupId == (param3[_loc4_] as Bg_layerGroup).id)
            {
               _loc7_ = param3[_loc4_] as Bg_layerGroup;
               _loc5_ = _loc7_.x;
               _loc6_ = _loc7_.y;
               break;
            }
            _loc4_++;
         }
         this.x = (param1.bx1 + param2 + _loc5_) * 2;
         this.y = (param1.by1 + _loc6_) * 2;
         this.x2 = (param1.bx2 + param2 + _loc5_) * 2;
         this.y2 = (param1.by2 + _loc6_) * 2;
         this.h = param1.h * 2;
         this.stand = param1.stand;
         _loc4_ = 0;
         while(_loc4_ < param1.pt.length)
         {
            _loc8_ = param1.pt[_loc4_] as Bg_obsPt;
            _loc9_ = new Bg_obsPt();
            _loc9_.x = (_loc8_.x + param2 + _loc5_) * 2;
            _loc9_.y = (_loc8_.y + _loc6_) * 2;
            _loc9_.t = _loc8_.t;
            _loc9_.xro = _loc8_.xro;
            this.AddPt(_loc9_);
            _loc4_++;
         }
      }
      
      public function AddPt(param1:Bg_obsPt) : void
      {
         // method body index: 631 method index: 636
         var _loc2_:Bg_obsPt = null;
         var _loc3_:Number = NaN;
         if(this.pt == null)
         {
            this.pt = new Array();
         }
         this.pt.push(param1);
         if(this.pt.length > 1)
         {
            _loc2_ = this.pt[this.pt.length - 2] as Bg_obsPt;
            _loc3_ = Math.sqrt((param1.y - _loc2_.y) * (param1.y - _loc2_.y) + (_loc2_.x - param1.x) * (_loc2_.x - param1.x));
            param1.a = (param1.y - _loc2_.y) / _loc3_;
            param1.b = (_loc2_.x - param1.x) / _loc3_;
            param1.c = (_loc2_.y * param1.x - _loc2_.x * param1.y) / _loc3_;
            if(!param1.xro)
            {
               param1.ra = param1.a;
               param1.rb = param1.b;
            }
            else
            {
               param1.ra = param1.a + param1.b * param1.b / param1.a;
               param1.rb = 0;
            }
         }
      }
   }
}

