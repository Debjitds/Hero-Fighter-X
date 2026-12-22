package mx.managers
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import mx.core.IChildList;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class SystemChildrenList implements IChildList
   {
      
      // method body index: 1785 method index: 2176
      mx_internal static const VERSION:String = // method body index: 1785 method index: 2176
      "4.6.0.23201";
      
      private var owner:SystemManager;
      
      private var lowerBoundReference:QName;
      
      private var upperBoundReference:QName;
      
      public function SystemChildrenList(param1:SystemManager, param2:QName, param3:QName)
      {
         // method body index: 1786 method index: 2177
         super();
         this.owner = param1;
         this.lowerBoundReference = param2;
         this.upperBoundReference = param3;
      }
      
      public function get numChildren() : int
      {
         // method body index: 1787 method index: 2178
         return this.owner[this.upperBoundReference] - this.owner[this.lowerBoundReference];
      }
      
      public function addChild(param1:DisplayObject) : DisplayObject
      {
         // method body index: 1788 method index: 2179
         this.owner.rawChildren_addChildAt(param1,this.owner[this.upperBoundReference]);
         ++this.owner[this.upperBoundReference];
         return param1;
      }
      
      public function addChildAt(param1:DisplayObject, param2:int) : DisplayObject
      {
         // method body index: 1789 method index: 2180
         this.owner.rawChildren_addChildAt(param1,this.owner[this.lowerBoundReference] + param2);
         ++this.owner[this.upperBoundReference];
         return param1;
      }
      
      public function removeChild(param1:DisplayObject) : DisplayObject
      {
         // method body index: 1790 method index: 2181
         var _loc2_:int = this.owner.rawChildren_getChildIndex(param1);
         if(this.owner[this.lowerBoundReference] <= _loc2_ && _loc2_ < this.owner[this.upperBoundReference])
         {
            this.owner.rawChildren_removeChild(param1);
            --this.owner[this.upperBoundReference];
         }
         return param1;
      }
      
      public function removeChildAt(param1:int) : DisplayObject
      {
         // method body index: 1791 method index: 2182
         var _loc2_:DisplayObject = this.owner.rawChildren_removeChildAt(param1 + this.owner[this.lowerBoundReference]);
         --this.owner[this.upperBoundReference];
         return _loc2_;
      }
      
      public function getChildAt(param1:int) : DisplayObject
      {
         // method body index: 1792 method index: 2183
         return this.owner.rawChildren_getChildAt(this.owner[this.lowerBoundReference] + param1);
      }
      
      public function getChildByName(param1:String) : DisplayObject
      {
         // method body index: 1793 method index: 2184
         return this.owner.rawChildren_getChildByName(param1);
      }
      
      public function getChildIndex(param1:DisplayObject) : int
      {
         // method body index: 1794 method index: 2185
         var _loc2_:int = this.owner.rawChildren_getChildIndex(param1);
         return int(_loc2_ - this.owner[this.lowerBoundReference]);
      }
      
      public function setChildIndex(param1:DisplayObject, param2:int) : void
      {
         // method body index: 1795 method index: 2186
         this.owner.rawChildren_setChildIndex(param1,this.owner[this.lowerBoundReference] + param2);
      }
      
      public function getObjectsUnderPoint(param1:Point) : Array
      {
         // method body index: 1796 method index: 2187
         return this.owner.rawChildren_getObjectsUnderPoint(param1);
      }
      
      public function contains(param1:DisplayObject) : Boolean
      {
         // method body index: 1797 method index: 2188
         var _loc2_:int = 0;
         if(param1 != this.owner && this.owner.rawChildren_contains(param1))
         {
            while(param1.parent != this.owner)
            {
               param1 = param1.parent;
            }
            _loc2_ = this.owner.rawChildren_getChildIndex(param1);
            if(_loc2_ >= this.owner[this.lowerBoundReference] && _loc2_ < this.owner[this.upperBoundReference])
            {
               return true;
            }
         }
         return false;
      }
   }
}

