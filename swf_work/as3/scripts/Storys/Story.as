package Storys
{
   import Data.AMF_util;
   
   public class Story
   {
      
      public var storyid:String;
      
      public var level:int;
      
      public var bgid:String;
      
      public var storyname:Array = null;
      
      public var bodyLoaded:Boolean = false;
      
      public var bar:Array = [];
      
      public var lang:Array = [];
      
      public function Story()
      {
         super();
      }
      
      public static function RegisterRequiredClasses() : void
      {
         AMF_util.RegisterClassAlias(Story);
         AMF_util.RegisterClassAlias(DramaA);
         AMF_util.RegisterClassAlias(DramaAction);
         AMF_util.RegisterClassAlias(DramaObj);
         AMF_util.RegisterClassAlias(DramaTalk);
         AMF_util.RegisterClassAlias(StoryBar);
         AMF_util.RegisterClassAlias(StoryBg);
         AMF_util.RegisterClassAlias(StoryDrama);
         AMF_util.RegisterClassAlias(StoryObj);
      }
      
      public function LoadStoryHeader(param1:XML) : void
      {
         var _loc2_:XML = null;
         this.storyid = param1.storyid;
         this.bgid = param1.bgid;
         this.storyname = new Array();
         var _loc3_:XML = new XML(param1.child("storyname"));
         for each(_loc2_ in _loc3_.children())
         {
            this.storyname[_loc2_.name().toString()] = _loc2_.toString();
         }
      }
      
      public function LoadStoryBody(param1:XML) : void
      {
         var _loc2_:StoryBar = null;
         var _loc3_:XML = null;
         if(this.bodyLoaded)
         {
            return;
         }
         this.bodyLoaded = true;
         this.bar = new Array();
         if(param1.storylevel.length() > 0)
         {
            this.level = new int(param1.storylevel);
         }
         for each(_loc3_ in param1.children())
         {
            if(_loc3_.name().toString() == "storyid")
            {
               if(_loc3_.toString() != this.storyid)
               {
                  trace("warning 1443.  header " + this.storyid + " is loading body " + _loc3_.toString());
               }
            }
            if(_loc3_.name() == "bar")
            {
               _loc2_ = new StoryBar();
               _loc2_.LoadBar(_loc3_);
               this.bar.push(_loc2_);
            }
         }
      }
      
      public function LoadStoryLang(param1:XML, param2:String) : void
      {
         var _loc3_:XML = null;
         if(this.lang[param2] == null)
         {
            this.lang[param2] = [];
         }
         for each(_loc3_ in param1.children())
         {
            this.lang[param2][new int(_loc3_.i)] = _loc3_.t.toString();
         }
      }
   }
}

