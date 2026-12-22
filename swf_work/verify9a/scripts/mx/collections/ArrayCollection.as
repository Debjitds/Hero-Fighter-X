package mx.collections
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class ArrayCollection extends ListCollectionView implements IExternalizable
   {
      
      // method body index: 2740 method index: 3211
      mx_internal static const VERSION:String = // method body index: 2740 method index: 3211
      "4.6.0.23201";
      
      public function ArrayCollection(param1:Array = null)
      {
         // method body index: 2741 method index: 3212
         super();
         this.source = param1;
      }
      
      public function get source() : Array
      {
         // method body index: 2742 method index: 3213
         if(Boolean(list) && list is ArrayList)
         {
            return ArrayList(list).source;
         }
         return null;
      }
      
      public function set source(param1:Array) : void
      {
         // method body index: 2743 method index: 3214
         list = new ArrayList(param1);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         // method body index: 2744 method index: 3215
         if(list is IExternalizable)
         {
            IExternalizable(list).readExternal(param1);
         }
         else
         {
            this.source = param1.readObject() as Array;
         }
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         // method body index: 2745 method index: 3216
         if(list is IExternalizable)
         {
            IExternalizable(list).writeExternal(param1);
         }
         else
         {
            param1.writeObject(this.source);
         }
      }
   }
}

