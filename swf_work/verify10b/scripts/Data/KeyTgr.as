package Data
{
   public class KeyTgr
   {
      
      // method body index: 150 method index: 150
      public static var fromActionFlagNames:Array = // method body index: 150 method index: 150
      ["land","land - Run","land - BasicGuard/Catch","land - BasicGuard/Catch - Run","land + Landing","land + Landing - Run","jump + dash_back + dash(+air)","jump + dash_back","dash(+air)","land + Attack1,2,3,4","land + Attack1,2,3,4 - Run","lie","Attack1,2,3,4"];
      
      public var fromGroupFlag:String = "";
      
      public var fromActionFlag:int = -1;
      
      public var fromActionName:String = "";
      
      public var toGroupFlag:String = "";
      
      public var toActionName:String = "";
      
      public var keys:String = "";
      
      public var reqKeyTgr:Boolean = false;
      
      public var autoTurnFace:Boolean = false;
      
      public var mp:int;
      
      public var hp:int;
      
      public var pollhp:int = 0;
      
      public function KeyTgr()
      {
         // method body index: 151 method index: 151
         super();
      }
      
      public function get fromActionFlagName() : String
      {
         // method body index: 152 method index: 152
         if(Global.nowSaving)
         {
            return null;
         }
         if(this.fromActionFlag >= 0 && this.fromActionFlag < fromActionFlagNames.length)
         {
            return fromActionFlagNames[this.fromActionFlag];
         }
         return "";
      }
      
      public function set fromActionFlagName(param1:String) : void
      {
         // method body index: 153 method index: 153
      }
   }
}

