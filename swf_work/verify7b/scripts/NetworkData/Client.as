package NetworkData
{
   public class Client
   {
      
      public var name:String = "";
      
      public var p:Array = // method body index: 765 method index: 811
      ["","",""];
      
      public var online:Boolean = false;
      
      public var hasplayer:Boolean = false;
      
      public var pausegame:Boolean = false;
      
      public var page:String = "";
      
      public var leave_f:int = 0;
      
      public var latency:int = 0;
      
      public var cc:String = "";
      
      public function Client(param1:String, param2:Boolean, param3:String, param4:String, param5:String, param6:Boolean, param7:Boolean, param8:String, param9:int, param10:String, param11:int)
      {
         // method body index: 765 method index: 811
         super();
         this.name = param1;
         this.online = param2;
         this.p[0] = param3;
         this.p[1] = param4;
         this.p[2] = param5;
         this.hasplayer = param6;
         this.pausegame = param7;
         this.page = param8;
         this.latency = param9;
         this.cc = param10;
         this.leave_f = param11;
      }
      
      public function ClearAll() : void
      {
         // method body index: 766 method index: 812
         this.p[0] = this.p[1] = this.p[2] = "";
         this.name = this.page = "";
         this.online = false;
      }
   }
}

