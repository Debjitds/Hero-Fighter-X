package NetworkData
{
   import Game.ObjH;
   
   public class ManList
   {
      
      // method body index: 144 method index: 144
      public static var sbm:Array = // method body index: 144 method index: 144
      [];
      
      public static var sbmd:Array = // method body index: 144 method index: 144
      [];
      
      public var i:int = -1;
      
      public var cid:int = -1;
      
      public var con:int = -1;
      
      public var team:int = 0;
      
      public var charid:String = "";
      
      public var rand:Boolean = false;
      
      public var exist:Boolean = false;
      
      public var die:Boolean = false;
      
      public var shownUp:Boolean = false;
      
      public var id_string:String = null;
      
      public var time:int = 0;
      
      public var eff_time:int = 0;
      
      public var exp:int = 0;
      
      public var level:int = 1;
      
      public var lvup:int = 0;
      
      public var butpress:int = 0;
      
      public var number:int = 1;
      
      public var reserved:int = 0;
      
      public var commander:int = -1;
      
      public var reserved_remain:int = 0;
      
      public var ks:Array;
      
      public var kp:Array;
      
      public var kf:Array;
      
      public var km:Array;
      
      public var kn:Array;
      
      public var ki:Array;
      
      public var rpCheck:Array;
      
      public var klen:int;
      
      public var read:int;
      
      public var name:String = "";
      
      public var mlo:ObjH = null;
      
      public var mlos:Array = // method body index: 145 method index: 145
      [];
      
      public var herokill:int = 0;
      
      public var soldierkill:int = 0;
      
      public var hpattack:int = 0;
      
      public var lost:int = 0;
      
      public var newly_take_over:Boolean = false;
      
      public function ManList(param1:int, param2:int, param3:int, param4:int, param5:String, param6:Boolean, param7:Boolean, param8:int = -1, param9:int = 4, param10:int = 8)
      {
         // method body index: 145 method index: 145
         super();
         this.Init(param1,param2,param3,param4,param5,param6,param7,param8);
         this.number = param9;
         this.reserved = param10;
         this.ResetKey();
      }
      
      public function ResetKey() : void
      {
         // method body index: 146 method index: 146
         this.ks = [];
         this.kp = [];
         this.kf = [];
         this.km = [];
         this.kn = [];
         this.ki = [];
         this.rpCheck = [];
      }
      
      public function Init(param1:int, param2:int, param3:int, param4:int, param5:String, param6:Boolean, param7:Boolean, param8:int = 1, param9:int = -1) : void
      {
         // method body index: 147 method index: 147
         this.i = param1;
         this.cid = param2;
         this.con = param3;
         this.team = param4;
         this.charid = param5;
         this.rand = param6;
         this.exist = param7;
         this.level = param8;
         this.commander = param9;
         this.mlo = null;
         this.mlos = [];
         this.klen = 0;
         this.read = 0;
         this.name = "";
         this.number = 1;
         this.reserved = 0;
         this.rpCheck = [];
      }
      
      public function ReleaseAll() : void
      {
         // method body index: 148 method index: 148
         this.ks = null;
         this.kp = null;
         this.kf = null;
         this.km = null;
         this.kn = null;
         this.ki = null;
         this.name = null;
      }
   }
}

