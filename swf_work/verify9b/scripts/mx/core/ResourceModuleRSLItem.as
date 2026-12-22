package mx.core
{
   import flash.events.IEventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.system.ApplicationDomain;
   import mx.events.ResourceEvent;
   import mx.resources.IResourceManager;
   
   use namespace mx_internal;
   
   public class ResourceModuleRSLItem extends RSLItem
   {
      
      public static var resourceManager:IResourceManager;
      
      // method body index: 1813 method index: 2204
      mx_internal static const VERSION:String = // method body index: 1813 method index: 2204
      "4.6.0.23201";
      
      private var appDomain:ApplicationDomain;
      
      public function ResourceModuleRSLItem(param1:String, param2:ApplicationDomain)
      {
         // method body index: 1814 method index: 2205
         super(param1);
         this.appDomain = param2;
      }
      
      override public function load(param1:Function, param2:Function, param3:Function, param4:Function, param5:Function) : void
      {
         // method body index: 1815 method index: 2206
         var _loc7_:Class = null;
         chainedProgressHandler = param1;
         chainedCompleteHandler = param2;
         chainedIOErrorHandler = param3;
         chainedSecurityErrorHandler = param4;
         chainedRSLErrorHandler = param5;
         if(!resourceManager)
         {
            if(!this.appDomain.hasDefinition("mx.resources::ResourceManager"))
            {
               return;
            }
            _loc7_ = Class(this.appDomain.getDefinition("mx.resources::ResourceManager"));
            resourceManager = IResourceManager(_loc7_["getInstance"]());
         }
         var _loc6_:IEventDispatcher = resourceManager.loadResourceModule(url);
         _loc6_.addEventListener(ResourceEvent.PROGRESS,itemProgressHandler);
         _loc6_.addEventListener(ResourceEvent.COMPLETE,itemCompleteHandler);
         _loc6_.addEventListener(ResourceEvent.ERROR,this.resourceErrorHandler);
      }
      
      private function resourceErrorHandler(param1:ResourceEvent) : void
      {
         // method body index: 1816 method index: 2207
         var _loc2_:IOErrorEvent = new IOErrorEvent(IOErrorEvent.IO_ERROR);
         _loc2_.text = param1.errorText;
         super.itemErrorHandler(_loc2_);
      }
   }
}

