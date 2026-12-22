package mx.managers
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import mx.core.IChildList;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class SystemRawChildrenList implements IChildList
   {
      
      // method body index: 1799 method index: 2190
      mx_internal static const VERSION:String = // method body index: 1799 method index: 2190
      "4.6.0.23201";
      
      private var owner:SystemManager;
      
      public function SystemRawChildrenList(param1:SystemManager)
      {
         // method body index: 1800 method index: 2191
         super();
         this.owner = param1;
      }
      
      public function get numChildren() : int
      {
         // method body index: 1801 method index: 2192
         return this.owner.$numChildren;
      }
      
      public function getChildAt(param1:int) : DisplayObject
      {
         // method body index: 1802 method index: 2193
         return this.owner.rawChildren_getChildAt(param1);
      }
      
      public function addChild(param1:DisplayObject) : DisplayObject
      {
         // method body index: 1803 method index: 2194
         return this.owner.rawChildren_addChild(param1);
      }
      
      public function addChildAt(param1:DisplayObject, param2:int) : DisplayObject
      {
         // method body index: 1804 method index: 2195
         return this.owner.rawChildren_addChildAt(param1,param2);
      }
      
      public function removeChild(param1:DisplayObject) : DisplayObject
      {
         // method body index: 1805 method index: 2196
         return this.owner.rawChildren_removeChild(param1);
      }
      
      public function removeChildAt(param1:int) : DisplayObject
      {
         // method body index: 1806 method index: 2197
         return this.owner.rawChildren_removeChildAt(param1);
      }
      
      public function getChildByName(param1:String) : DisplayObject
      {
         // method body index: 1807 method index: 2198
         return this.owner.rawChildren_getChildByName(param1);
      }
      
      public function getChildIndex(param1:DisplayObject) : int
      {
         // method body index: 1808 method index: 2199
         return this.owner.rawChildren_getChildIndex(param1);
      }
      
      public function setChildIndex(param1:DisplayObject, param2:int) : void
      {
         // method body index: 1809 method index: 2200
         this.owner.rawChildren_setChildIndex(param1,param2);
      }
      
      public function getObjectsUnderPoint(param1:Point) : Array
      {
         // method body index: 1810 method index: 2201
         return this.owner.rawChildren_getObjectsUnderPoint(param1);
      }
      
      public function contains(param1:DisplayObject) : Boolean
      {
         // method body index: 1811 method index: 2202
         return this.owner.rawChildren_contains(param1);
      }
   }
}

