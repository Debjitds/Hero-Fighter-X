package mx.collections
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import mx.collections.errors.SortError;
   import mx.core.mx_internal;
   import mx.resources.IResourceManager;
   import mx.resources.ResourceManager;
   import mx.utils.ObjectUtil;
   
   use namespace mx_internal;
   
   public class SortField extends EventDispatcher implements ISortField
   {
      
      // method body index: 2118 method index: 2537
      mx_internal static const VERSION:String = // method body index: 2118 method index: 2537
      "4.6.0.23201";
      
      private var resourceManager:IResourceManager = // method body index: 2119 method index: 2538
      ResourceManager.getInstance();
      
      private var _caseInsensitive:Boolean;
      
      private var _compareFunction:Function;
      
      private var _descending:Boolean;
      
      private var _name:String;
      
      private var _numeric:Object;
      
      private var _usingCustomCompareFunction:Boolean;
      
      public function SortField(param1:String = null, param2:Boolean = false, param3:Boolean = false, param4:Object = null)
      {
         // method body index: 2119 method index: 2538
         super();
         this._name = param1;
         this._caseInsensitive = param2;
         this._descending = param3;
         this._numeric = param4;
         this._compareFunction = this.stringCompare;
      }
      
      public function get arraySortOnOptions() : int
      {
         // method body index: 2120 method index: 2539
         if(this.usingCustomCompareFunction || this.name == null || this._compareFunction == this.xmlCompare || this._compareFunction == this.dateCompare)
         {
            return -1;
         }
         var _loc1_:int = 0;
         if(this.caseInsensitive)
         {
            _loc1_ |= Array.CASEINSENSITIVE;
         }
         if(this.descending)
         {
            _loc1_ |= Array.DESCENDING;
         }
         if(this.numeric == true || this._compareFunction == this.numericCompare)
         {
            _loc1_ |= Array.NUMERIC;
         }
         return _loc1_;
      }
      
      public function get caseInsensitive() : Boolean
      {
         // method body index: 2121 method index: 2540
         return this._caseInsensitive;
      }
      
      public function set caseInsensitive(param1:Boolean) : void
      {
         // method body index: 2122 method index: 2541
         if(param1 != this._caseInsensitive)
         {
            this._caseInsensitive = param1;
            dispatchEvent(new Event("caseInsensitiveChanged"));
         }
      }
      
      public function get compareFunction() : Function
      {
         // method body index: 2123 method index: 2542
         return this._compareFunction;
      }
      
      public function set compareFunction(param1:Function) : void
      {
         // method body index: 2124 method index: 2543
         this._compareFunction = param1;
         this._usingCustomCompareFunction = param1 != null;
      }
      
      public function get descending() : Boolean
      {
         // method body index: 2125 method index: 2544
         return this._descending;
      }
      
      public function set descending(param1:Boolean) : void
      {
         // method body index: 2126 method index: 2545
         if(this._descending != param1)
         {
            this._descending = param1;
            dispatchEvent(new Event("descendingChanged"));
         }
      }
      
      public function get name() : String
      {
         // method body index: 2127 method index: 2546
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         // method body index: 2128 method index: 2547
         this._name = param1;
         dispatchEvent(new Event("nameChanged"));
      }
      
      public function get numeric() : Object
      {
         // method body index: 2129 method index: 2548
         return this._numeric;
      }
      
      public function set numeric(param1:Object) : void
      {
         // method body index: 2130 method index: 2549
         if(this._numeric != param1)
         {
            this._numeric = param1;
            dispatchEvent(new Event("numericChanged"));
         }
      }
      
      public function get usingCustomCompareFunction() : Boolean
      {
         // method body index: 2131 method index: 2550
         return this._usingCustomCompareFunction;
      }
      
      override public function toString() : String
      {
         // method body index: 2132 method index: 2551
         return ObjectUtil.toString(this);
      }
      
      public function initializeDefaultCompareFunction(param1:Object) : void
      {
         // method body index: 2133 method index: 2552
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(!this.usingCustomCompareFunction)
         {
            if(this.numeric == true)
            {
               this._compareFunction = this.numericCompare;
            }
            else if(this.caseInsensitive || this.numeric == false)
            {
               this._compareFunction = this.stringCompare;
            }
            else
            {
               if(this._name)
               {
                  try
                  {
                     _loc2_ = param1[this._name];
                  }
                  catch(error:Error)
                  {
                  }
               }
               if(_loc2_ == null)
               {
                  _loc2_ = param1;
               }
               _loc3_ = typeof _loc2_;
               switch(_loc3_)
               {
                  case "string":
                     this._compareFunction = this.stringCompare;
                     break;
                  case "object":
                     if(_loc2_ is Date)
                     {
                        this._compareFunction = this.dateCompare;
                     }
                     else
                     {
                        this._compareFunction = this.stringCompare;
                        try
                        {
                           _loc4_ = _loc2_.toString();
                        }
                        catch(error2:Error)
                        {
                        }
                        if(!_loc4_ || _loc4_ == "[object Object]")
                        {
                           this._compareFunction = this.nullCompare;
                        }
                     }
                     break;
                  case "xml":
                     this._compareFunction = this.xmlCompare;
                     break;
                  case "boolean":
                  case "number":
                     this._compareFunction = this.numericCompare;
               }
            }
         }
      }
      
      public function reverse() : void
      {
         // method body index: 2134 method index: 2553
         this.descending = !this.descending;
      }
      
      private function nullCompare(param1:Object, param2:Object) : int
      {
         // method body index: 2135 method index: 2554
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc9_:String = null;
         var _loc6_:Boolean = false;
         if(param1 == null && param2 == null)
         {
            return 0;
         }
         if(this._name)
         {
            try
            {
               _loc4_ = param1[this._name];
            }
            catch(error:Error)
            {
            }
            try
            {
               _loc5_ = param2[this._name];
            }
            catch(error:Error)
            {
            }
         }
         if(_loc4_ == null && _loc5_ == null)
         {
            return 0;
         }
         if(_loc4_ == null && !this._name)
         {
            _loc4_ = param1;
         }
         if(_loc5_ == null && !this._name)
         {
            _loc5_ = param2;
         }
         var _loc7_:String = typeof _loc4_;
         var _loc8_:String = typeof _loc5_;
         if(_loc7_ == "string" || _loc8_ == "string")
         {
            _loc6_ = true;
            this._compareFunction = this.stringCompare;
         }
         else if(_loc7_ == "object" || _loc8_ == "object")
         {
            if(_loc4_ is Date || _loc5_ is Date)
            {
               _loc6_ = true;
               this._compareFunction = this.dateCompare;
            }
         }
         else if(_loc7_ == "xml" || _loc8_ == "xml")
         {
            _loc6_ = true;
            this._compareFunction = this.xmlCompare;
         }
         else if(_loc7_ == "number" || _loc8_ == "number" || _loc7_ == "boolean" || _loc8_ == "boolean")
         {
            _loc6_ = true;
            this._compareFunction = this.numericCompare;
         }
         if(_loc6_)
         {
            return this._compareFunction(_loc4_,_loc5_);
         }
         _loc9_ = this.resourceManager.getString("collections","noComparatorSortField",[this.name]);
         throw new SortError(_loc9_);
      }
      
      private function numericCompare(param1:Object, param2:Object) : int
      {
         // method body index: 2136 method index: 2555
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         try
         {
            _loc3_ = this._name == null ? Number(param1) : Number(param1[this._name]);
         }
         catch(error:Error)
         {
         }
         try
         {
            _loc4_ = this._name == null ? Number(param2) : Number(param2[this._name]);
         }
         catch(error:Error)
         {
         }
         return ObjectUtil.numericCompare(_loc3_,_loc4_);
      }
      
      private function dateCompare(param1:Object, param2:Object) : int
      {
         // method body index: 2137 method index: 2556
         var _loc3_:Date = null;
         var _loc4_:Date = null;
         try
         {
            _loc3_ = this._name == null ? param1 as Date : param1[this._name] as Date;
         }
         catch(error:Error)
         {
         }
         try
         {
            _loc4_ = this._name == null ? param2 as Date : param2[this._name] as Date;
         }
         catch(error:Error)
         {
         }
         return ObjectUtil.dateCompare(_loc3_,_loc4_);
      }
      
      private function stringCompare(param1:Object, param2:Object) : int
      {
         // method body index: 2138 method index: 2557
         var _loc3_:String = null;
         var _loc4_:String = null;
         try
         {
            _loc3_ = this._name == null ? String(param1) : String(param1[this._name]);
         }
         catch(error:Error)
         {
         }
         try
         {
            _loc4_ = this._name == null ? String(param2) : String(param2[this._name]);
         }
         catch(error:Error)
         {
         }
         return ObjectUtil.stringCompare(_loc3_,_loc4_,this._caseInsensitive);
      }
      
      private function xmlCompare(param1:Object, param2:Object) : int
      {
         // method body index: 2139 method index: 2558
         var _loc3_:String = null;
         var _loc4_:String = null;
         try
         {
            _loc3_ = this._name == null ? param1.toString() : param1[this._name].toString();
         }
         catch(error:Error)
         {
         }
         try
         {
            _loc4_ = this._name == null ? param2.toString() : param2[this._name].toString();
         }
         catch(error:Error)
         {
         }
         if(this.numeric == true)
         {
            return ObjectUtil.numericCompare(parseFloat(_loc3_),parseFloat(_loc4_));
         }
         return ObjectUtil.stringCompare(_loc3_,_loc4_,this._caseInsensitive);
      }
   }
}

