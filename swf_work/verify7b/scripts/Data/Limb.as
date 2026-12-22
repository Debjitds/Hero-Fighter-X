package Data
{
   public class Limb
   {
      
      public var index:int;
      
      public var name:String;
      
      public var limbType:int;
      
      public var limbPic:Array;
      
      public var limbPicIndex:Array;
      
      public function Limb()
      {
         // method body index: 570 method index: 575
         super();
         this.index = -1;
         this.name = "untitled";
         this.limbType = -1;
         this.limbPic = [];
         this.limbPicIndex = [];
      }
      
      public static function LimbIsUpperBody(param1:int) : Boolean
      {
         // method body index: 567 method index: 572
         switch(param1)
         {
            case 0:
               return true;
            case 1:
               return true;
            case 2:
               return true;
            case 4:
               return true;
            case 5:
               return true;
            case 6:
               return true;
            case 7:
               return true;
            case 8:
               return true;
            case 9:
               return true;
            case 10:
               return true;
            case 11:
               return true;
            case 12:
               return true;
            case 13:
               return true;
            case 20:
               return true;
            case 21:
               return true;
            case 22:
               return true;
            case 23:
               return true;
            case 24:
               return true;
            case 25:
               return true;
            case 26:
               return true;
            case 27:
               return true;
            case 28:
               return true;
            case 30:
               return true;
            case 31:
               return true;
            case 32:
               return true;
            case 33:
               return true;
            case 35:
               return true;
            case 36:
               return true;
            case 41:
               return true;
            case 42:
               return true;
            case 43:
               return true;
            case 44:
               return true;
            case 3:
               return false;
            case 14:
               return false;
            case 15:
               return false;
            case 16:
               return false;
            case 17:
               return false;
            case 18:
               return false;
            case 19:
               return false;
            case 29:
               return false;
            case 34:
               return false;
            case 37:
               return false;
            case 38:
               return false;
            case 39:
               return false;
            case 40:
               return false;
            default:
               return false;
         }
      }
      
      public static function TypeIDToTypeName(param1:int, param2:int = 1) : String
      {
         // method body index: 568 method index: 573
         var _loc3_:String = param1.toString();
         while(_loc3_.length < 2)
         {
            _loc3_ = "0" + _loc3_;
         }
         if(param2 == Spt.HUMAN)
         {
            switch(param1)
            {
               case 0:
                  return _loc3_ + " head";
               case 1:
                  return _loc3_ + " chest";
               case 2:
                  return _loc3_ + " belly(reserved)";
               case 3:
                  return _loc3_ + " hips";
               case 4:
                  return _loc3_ + " left shoulder";
               case 5:
                  return _loc3_ + " left upper arm";
               case 6:
                  return _loc3_ + " left lower arm";
               case 7:
                  return _loc3_ + " left fist";
               case 8:
                  return _loc3_ + " left fist cover";
               case 9:
                  return _loc3_ + " right shoulder";
               case 10:
                  return _loc3_ + " right upper arm";
               case 11:
                  return _loc3_ + " right lower arm";
               case 12:
                  return _loc3_ + " right fist";
               case 13:
                  return _loc3_ + " right fist cover";
               case 14:
                  return _loc3_ + " left upper leg";
               case 15:
                  return _loc3_ + " left lower leg";
               case 16:
                  return _loc3_ + " left foot";
               case 17:
                  return _loc3_ + " right upper leg";
               case 18:
                  return _loc3_ + " right lower leg";
               case 19:
                  return _loc3_ + " right foot";
               case 20:
                  return _loc3_ + " left weapon1";
               case 21:
                  return _loc3_ + " left weapon2";
               case 22:
                  return _loc3_ + " icefire1";
               case 23:
                  return _loc3_ + " collar";
               case 24:
                  return _loc3_ + " right weapon1";
               case 25:
                  return _loc3_ + " right weapon2";
               case 26:
                  return _loc3_ + " icefire2";
               case 27:
                  return _loc3_ + " cape2";
               case 28:
                  return _loc3_ + " cape";
               case 29:
                  return _loc3_ + " skirt";
               case 30:
                  return _loc3_ + " hair braid";
               case 31:
                  return _loc3_ + " hair front";
               case 32:
                  return _loc3_ + " helmet";
               case 33:
                  return _loc3_ + " chest guard";
               case 34:
                  return _loc3_ + " hip guard";
               case 35:
                  return _loc3_ + " left wrist guard";
               case 36:
                  return _loc3_ + " right wrist guard";
               case 37:
                  return _loc3_ + " left leg guard";
               case 38:
                  return _loc3_ + " right leg guard";
               case 39:
                  return _loc3_ + " left shoe";
               case 40:
                  return _loc3_ + " right shoe";
               case 41:
                  return _loc3_ + " left weapon1 cover";
               case 42:
                  return _loc3_ + " right weapon1 cover";
               case 43:
                  return _loc3_ + " weapon effect1";
               case 44:
                  return _loc3_ + " weapon effect2";
            }
         }
         return param1 + " unknown";
      }
      
      public static function NumType(param1:int = 1) : int
      {
         // method body index: 569 method index: 574
         if(param1 == Spt.HUMAN)
         {
            return 45;
         }
         if(param1 == Spt.HORSE)
         {
            return 29;
         }
         return 1;
      }
      
      public function get limbTypeName() : String
      {
         // method body index: 571 method index: 576
         if(Global.nowSaving)
         {
            return null;
         }
         return TypeIDToTypeName(this.limbType);
      }
      
      public function set limbTypeName(param1:String) : void
      {
         // method body index: 572 method index: 577
      }
   }
}

