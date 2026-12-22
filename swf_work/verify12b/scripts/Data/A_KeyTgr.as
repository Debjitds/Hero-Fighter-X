package Data
{
   public class A_KeyTgr
   {
      
      public var k:String = "";
      
      public var kr:String = "";
      
      public var kl:int = 0;
      
      public var ai:int = 0;
      
      public var ati:int = 0;
      
      public var agi:int = 0;
      
      public var mp:int = 0;
      
      public var hp:int = 0;
      
      public var pollhp:int = 0;
      
      public var rkt:Boolean = false;
      
      public var atf:Boolean = false;
      
      public function A_KeyTgr()
      {
         // method body index: 591 method index: 596
         super();
      }
      
      public function SetAttributes(param1:String, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int, param9:Boolean, param10:Boolean) : void
      {
         // method body index: 592 method index: 597
         var _loc11_:int = 0;
         var _loc12_:String = null;
         this.k = param1;
         this.kl = param2;
         this.ai = param3;
         this.ati = param4;
         this.agi = param5;
         this.mp = param6;
         this.hp = param7;
         this.pollhp = param8;
         this.rkt = param9;
         this.atf = param10;
         this.kr = "";
         _loc11_ = 0;
         while(_loc11_ < this.k.length)
         {
            _loc12_ = this.k.charAt(_loc11_);
            if(_loc12_ == "r")
            {
               _loc12_ = "l";
            }
            else if(_loc12_ == "l")
            {
               _loc12_ = "r";
            }
            this.kr += _loc12_;
            _loc11_++;
         }
      }
   }
}

