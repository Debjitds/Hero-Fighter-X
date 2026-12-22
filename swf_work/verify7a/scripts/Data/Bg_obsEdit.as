package Data
{
   public class Bg_obsEdit
   {
      
      public var id:String;
      
      public var xDiv:int;
      
      public var xEnd:int;
      
      public var xRepeatNo:int = 0;
      
      public var pt:Array = // method body index: 793 method index: 839
      new Array();
      
      public var bPt:Array = // method body index: 793 method index: 839
      new Array();
      
      public var bx1:int;
      
      public var bx2:int;
      
      public var by1:int;
      
      public var by2:int;
      
      public var stand:Boolean = false;
      
      public var h:int = 9999;
      
      public var groupId:String = "0";
      
      public var forCamera:Boolean = false;
      
      public function Bg_obsEdit()
      {
         // method body index: 793 method index: 839
         super();
      }
      
      public function AddPt(param1:Bg_obsPt) : void
      {
         // method body index: 794 method index: 840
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
         }
         this.MeasureBB();
      }
      
      public function AddBPt(param1:Bg_obsPt) : void
      {
         // method body index: 795 method index: 841
         if(this.bPt == null)
         {
            this.bPt = new Array();
         }
         this.bPt.push(param1);
         this.MeasureBB();
      }
      
      public function MeasureBB() : void
      {
         // method body index: 796 method index: 842
         var _loc1_:int = 0;
         var _loc2_:Bg_obsPt = null;
         var _loc3_:Bg_obsPt = null;
         var _loc4_:Number = NaN;
         if(this.pt.length > 0 || this.bPt.length > 0)
         {
            if(this.pt.length > 0)
            {
               this.bx1 = (this.pt[0] as Bg_obsPt).x;
               this.bx2 = (this.pt[0] as Bg_obsPt).x;
               this.by1 = (this.pt[0] as Bg_obsPt).y;
               this.by2 = (this.pt[0] as Bg_obsPt).y;
            }
            else if(this.bPt.length > 0)
            {
               this.bx1 = (this.bPt[0] as Bg_obsPt).x;
               this.bx2 = (this.bPt[0] as Bg_obsPt).x;
               this.by1 = (this.bPt[0] as Bg_obsPt).y;
               this.by2 = (this.bPt[0] as Bg_obsPt).y;
            }
            if(this.pt.length > 1)
            {
               _loc1_ = 1;
               while(_loc1_ < this.pt.length)
               {
                  _loc2_ = this.pt[_loc1_] as Bg_obsPt;
                  if(_loc2_.x > this.bx2)
                  {
                     this.bx2 = _loc2_.x;
                  }
                  if(_loc2_.x < this.bx1)
                  {
                     this.bx1 = _loc2_.x;
                  }
                  if(_loc2_.y > this.by2)
                  {
                     this.by2 = _loc2_.y;
                  }
                  if(_loc2_.y < this.by1)
                  {
                     this.by1 = _loc2_.y;
                  }
                  _loc3_ = this.pt[_loc1_ - 1] as Bg_obsPt;
                  _loc4_ = Math.sqrt((_loc2_.y - _loc3_.y) * (_loc2_.y - _loc3_.y) + (_loc3_.x - _loc2_.x) * (_loc3_.x - _loc2_.x));
                  _loc2_.a = (_loc2_.y - _loc3_.y) / _loc4_;
                  _loc2_.b = (_loc3_.x - _loc2_.x) / _loc4_;
                  _loc2_.c = (_loc3_.y * _loc2_.x - _loc3_.x * _loc2_.y) / _loc4_;
                  _loc1_++;
               }
            }
            if(this.bPt.length > 0)
            {
               _loc1_ = 0;
               while(_loc1_ < this.bPt.length)
               {
                  _loc2_ = this.bPt[_loc1_] as Bg_obsPt;
                  if(_loc2_.x > this.bx2)
                  {
                     this.bx2 = _loc2_.x;
                  }
                  if(_loc2_.x < this.bx1)
                  {
                     this.bx1 = _loc2_.x;
                  }
                  if(_loc2_.y > this.by2)
                  {
                     this.by2 = _loc2_.y;
                  }
                  if(_loc2_.y < this.by1)
                  {
                     this.by1 = _loc2_.y;
                  }
                  _loc1_++;
               }
            }
         }
         else
         {
            this.bx1 = this.bx2 = this.by1 = this.by2 = -1;
         }
      }
   }
}

