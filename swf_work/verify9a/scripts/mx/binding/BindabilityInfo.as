package mx.binding
{
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   
   use namespace mx_internal;
   
   public class BindabilityInfo
   {
      
      // method body index: 1150 method index: 1296
      mx_internal static const VERSION:String = // method body index: 1150 method index: 1296
      "4.6.0.23201";
      
      public static const BINDABLE:String = // method body index: 1150 method index: 1296
      "Bindable";
      
      public static const MANAGED:String = // method body index: 1150 method index: 1296
      "Managed";
      
      public static const CHANGE_EVENT:String = // method body index: 1150 method index: 1296
      "ChangeEvent";
      
      public static const NON_COMMITTING_CHANGE_EVENT:String = // method body index: 1150 method index: 1296
      "NonCommittingChangeEvent";
      
      public static const ACCESSOR:String = // method body index: 1150 method index: 1296
      "accessor";
      
      public static const METHOD:String = // method body index: 1150 method index: 1296
      "method";
      
      private var typeDescription:XML;
      
      private var classChangeEvents:Object;
      
      private var childChangeEvents:Object = // method body index: 1151 method index: 1297
      {};
      
      public function BindabilityInfo(param1:XML)
      {
         // method body index: 1151 method index: 1297
         super();
         this.typeDescription = param1;
      }
      
      public function getChangeEvents(param1:String) : Object
      {
         // method body index: 1152 method index: 1298
         var childDesc:XMLList = null;
         var numChildren:int = 0;
         var childName:String = param1;
         var changeEvents:Object = this.childChangeEvents[childName];
         if(!changeEvents)
         {
            changeEvents = this.copyProps(this.getClassChangeEvents(),{});
            childDesc = this.typeDescription.accessor.(@name == childName) + this.typeDescription.method.(@name == childName);
            numChildren = childDesc.length();
            if(numChildren == 0)
            {
               if(!this.typeDescription.@dynamic)
               {
                  trace("warning: no describeType entry for \'" + childName + "\' on non-dynamic type \'" + this.typeDescription.@name + "\'");
               }
            }
            else
            {
               if(numChildren > 1)
               {
                  trace("warning: multiple describeType entries for \'" + childName + "\' on type \'" + this.typeDescription.@name + "\':\n" + childDesc);
               }
               this.addBindabilityEvents(childDesc.metadata,changeEvents);
            }
            this.childChangeEvents[childName] = changeEvents;
         }
         return changeEvents;
      }
      
      private function getClassChangeEvents() : Object
      {
         // method body index: 1153 method index: 1299
         if(!this.classChangeEvents)
         {
            this.classChangeEvents = {};
            this.addBindabilityEvents(this.typeDescription.metadata,this.classChangeEvents);
            if(this.typeDescription.metadata.(@name == MANAGED).length() > 0)
            {
               this.classChangeEvents[PropertyChangeEvent.PROPERTY_CHANGE] = true;
            }
         }
         return this.classChangeEvents;
      }
      
      private function addBindabilityEvents(param1:XMLList, param2:Object) : void
      {
         // method body index: 1154 method index: 1300
         var metadata:XMLList = param1;
         var eventListObj:Object = param2;
         this.addChangeEvents(metadata.(@name == BINDABLE),eventListObj,true);
         this.addChangeEvents(metadata.(@name == CHANGE_EVENT),eventListObj,true);
         this.addChangeEvents(metadata.(@name == NON_COMMITTING_CHANGE_EVENT),eventListObj,false);
      }
      
      private function addChangeEvents(param1:XMLList, param2:Object, param3:Boolean) : void
      {
         // method body index: 1155 method index: 1301
         var _loc4_:XML = null;
         var _loc5_:XMLList = null;
         var _loc6_:String = null;
         for each(_loc4_ in param1)
         {
            _loc5_ = _loc4_.arg;
            if(_loc5_.length() > 0)
            {
               _loc6_ = _loc5_[0].@value;
               param2[_loc6_] = param3;
            }
            else
            {
               trace("warning: unconverted Bindable metadata in class \'" + this.typeDescription.@name + "\'");
            }
         }
      }
      
      private function copyProps(param1:Object, param2:Object) : Object
      {
         // method body index: 1156 method index: 1302
         var _loc3_:String = null;
         for(_loc3_ in param1)
         {
            param2[_loc3_] = param1[_loc3_];
         }
         return param2;
      }
   }
}

