package Game
{
   import Data.G;
   import flash.media.Sound;
   import flash.media.SoundTransform;
   
   public class Sfx
   {
      
      public var t:Array = // method body index: 406 method index: 406
      new Array();
      
      public var s:Array = // method body index: 406 method index: 406
      new Array();
      
      public var total:int = 3;
      
      public var cur:int = 0;
      
      private var st:SoundTransform;
      
      public function Sfx(param1:Class, param2:int = 5)
      {
         // method body index: 406 method index: 406
         var _loc3_:int = 0;
         super();
         this.total = param2;
         _loc3_ = 0;
         while(_loc3_ < this.total)
         {
            this.s[_loc3_] = new param1() as Sound;
            this.t[_loc3_] = new SoundTransform(1,0);
            _loc3_++;
         }
      }
      
      public function Play(param1:Number = 1, param2:Number = 0) : void
      {
         // method body index: 407 method index: 407
         if(!G.sfx_on)
         {
            return;
         }
         this.st = this.t[this.cur] as SoundTransform;
         this.st.volume = param1;
         this.st.pan = param2;
         (this.s[this.cur] as Sound).play(0,0,this.st);
         ++this.cur;
         if(this.cur >= this.total)
         {
            this.cur = 0;
         }
      }
   }
}

