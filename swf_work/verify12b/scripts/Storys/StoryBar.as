package Storys
{
   public class StoryBar
   {
      
      public var bg:StoryBg = null;
      
      public var left:int = -1234;
      
      public var right:int = -1234;
      
      public var bot:int = -1234;
      
      public var script:StoryScript = null;
      
      public var bgm:String = null;
      
      public var obj:Array = null;
      
      public var walk:String = null;
      
      public var effect:String = null;
      
      public var drama:StoryDrama = null;
      
      public function StoryBar()
      {
         // method body index: 114 method index: 114
         super();
      }
      
      public function LoadBar(param1:XML) : void
      {
         // method body index: 115 method index: 115
         var _loc2_:int = 0;
         var _loc3_:StoryObj = null;
         if(param1.left.length() > 0)
         {
            this.left = new int(param1.left);
         }
         if(param1.right.length() > 0)
         {
            this.right = new int(param1.right);
         }
         if(param1.bot.length() > 0)
         {
            this.bot = new int(param1.bot);
         }
         if(param1.bgm.length() > 0)
         {
            this.bgm = param1.bgm.toString();
         }
         if(param1.bg.length() > 0)
         {
            this.bg = new StoryBg();
            this.bg.LoadBg(new XML(param1.bg));
         }
         if(param1.drama.length() > 0)
         {
            this.drama = new StoryDrama();
            this.drama.LoadDrama(new XML(param1.drama));
         }
         if(param1.walk.length() > 0)
         {
            this.walk = param1.walk.toString();
         }
         if(param1.effect.length() > 0)
         {
            this.effect = param1.effect.toString();
         }
         _loc2_ = 0;
         while(_loc2_ < param1.obj.length())
         {
            _loc3_ = new StoryObj();
            _loc3_.LoadObj(new XML(param1.obj[_loc2_]));
            if(this.obj == null)
            {
               this.obj = new Array();
            }
            this.obj.push(_loc3_);
            _loc2_++;
         }
      }
   }
}

