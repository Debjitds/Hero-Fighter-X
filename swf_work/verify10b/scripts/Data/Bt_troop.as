package Data
{
   public class Bt_troop
   {
      
      public var id:int = -1;
      
      public var spt_id:String = null;
      
      public var spt:Spt = null;
      
      public var num:int = 0;
      
      public var reserved:int = 0;
      
      public var obj_list:Array = null;
      
      public var selected:Boolean = false;
      
      public var refill:Boolean = false;
      
      public var born_time:int = 0;
      
      public var reborn_period:int = 0;
      
      public var con:int = -1;
      
      public var cid:int = -1;
      
      public var merge_count:int = 1;
      
      public var refill_price:int = 0;
      
      public var troop_type:int;
      
      public var displayName:String;
      
      public var draw_in_red:Boolean = false;
      
      public var h:String = null;
      
      public function Bt_troop(param1:String)
      {
         // method body index: 110 method index: 110
         super();
         this.spt_id = param1;
         this.spt = Global.sptHash[this.spt_id];
         if(this.spt == null)
         {
            trace("Error! Spt:\'" + this.spt_id + "\' not found.");
         }
         this.num = 0;
         this.reserved = 0;
         this.obj_list = [];
         this.selected = true;
         this.refill = true;
         this.born_time = 0;
      }
      
      public function ReleaseAll() : *
      {
         // method body index: 111 method index: 111
         this.spt = null;
         this.obj_list = null;
      }
   }
}

