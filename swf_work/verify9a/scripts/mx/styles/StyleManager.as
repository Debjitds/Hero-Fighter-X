package mx.styles
{
   import flash.events.IEventDispatcher;
   import flash.system.ApplicationDomain;
   import flash.system.SecurityDomain;
   import flash.utils.Dictionary;
   import mx.core.IFlexModuleFactory;
   import mx.core.Singleton;
   import mx.core.mx_internal;
   import mx.managers.SystemManagerGlobals;
   
   use namespace mx_internal;
   
   public class StyleManager
   {
      
      private static var implClassDependency:StyleManagerImpl;
      
      private static var _impl:IStyleManager2;
      
      private static var styleManagerDictionary:Dictionary;
      
      // method body index: 1171 method index: 1317
      mx_internal static const VERSION:String = // method body index: 1171 method index: 1317
      "4.6.0.23201";
      
      public static const NOT_A_COLOR:uint = // method body index: 1171 method index: 1317
      4294967295;
      
      public function StyleManager()
      {
         // method body index: 1204 method index: 1350
         super();
      }
      
      private static function get impl() : IStyleManager2
      {
         // method body index: 1172 method index: 1318
         if(!_impl)
         {
            _impl = IStyleManager2(Singleton.getInstance("mx.styles::IStyleManager2"));
         }
         return _impl;
      }
      
      public static function getStyleManager(param1:IFlexModuleFactory) : IStyleManager2
      {
         // method body index: 1173 method index: 1319
         var _loc2_:IStyleManager2 = null;
         var _loc4_:Object = null;
         if(!param1)
         {
            param1 = SystemManagerGlobals.topLevelSystemManagers[0];
         }
         if(!styleManagerDictionary)
         {
            styleManagerDictionary = new Dictionary(true);
         }
         var _loc3_:Dictionary = styleManagerDictionary[param1];
         if(_loc3_ == null)
         {
            _loc2_ = IStyleManager2(param1.getImplementation("mx.styles::IStyleManager2"));
            if(_loc2_ == null)
            {
               _loc2_ = impl;
            }
            _loc3_ = new Dictionary(true);
            styleManagerDictionary[param1] = _loc3_;
            _loc3_[_loc2_] = 1;
         }
         else
         {
            var _loc5_:int = 0;
            var _loc6_:* = _loc3_;
            for(_loc4_ in _loc6_)
            {
               _loc2_ = _loc4_ as IStyleManager2;
            }
         }
         return _loc2_;
      }
      
      mx_internal static function get stylesRoot() : Object
      {
         // method body index: 1174 method index: 1320
         return impl.stylesRoot;
      }
      
      mx_internal static function set stylesRoot(param1:Object) : void
      {
         // method body index: 1175 method index: 1321
         impl.stylesRoot = param1;
      }
      
      mx_internal static function get inheritingStyles() : Object
      {
         // method body index: 1176 method index: 1322
         return impl.inheritingStyles;
      }
      
      mx_internal static function set inheritingStyles(param1:Object) : void
      {
         // method body index: 1177 method index: 1323
         impl.inheritingStyles = param1;
      }
      
      mx_internal static function get typeHierarchyCache() : Object
      {
         // method body index: 1178 method index: 1324
         return impl.typeHierarchyCache;
      }
      
      mx_internal static function set typeHierarchyCache(param1:Object) : void
      {
         // method body index: 1179 method index: 1325
         impl.typeHierarchyCache = param1;
      }
      
      mx_internal static function get typeSelectorCache() : Object
      {
         // method body index: 1180 method index: 1326
         return impl.typeSelectorCache;
      }
      
      mx_internal static function set typeSelectorCache(param1:Object) : void
      {
         // method body index: 1181 method index: 1327
         impl.typeSelectorCache = param1;
      }
      
      mx_internal static function initProtoChainRoots() : void
      {
         // method body index: 1182 method index: 1328
         impl.initProtoChainRoots();
      }
      
      public static function get selectors() : Array
      {
         // method body index: 1183 method index: 1329
         return impl.selectors;
      }
      
      public static function getStyleDeclaration(param1:String) : CSSStyleDeclaration
      {
         // method body index: 1184 method index: 1330
         return impl.getStyleDeclaration(param1);
      }
      
      public static function setStyleDeclaration(param1:String, param2:CSSStyleDeclaration, param3:Boolean) : void
      {
         // method body index: 1185 method index: 1331
         impl.setStyleDeclaration(param1,param2,param3);
      }
      
      public static function clearStyleDeclaration(param1:String, param2:Boolean) : void
      {
         // method body index: 1186 method index: 1332
         impl.clearStyleDeclaration(param1,param2);
      }
      
      mx_internal static function styleDeclarationsChanged() : void
      {
         // method body index: 1187 method index: 1333
         impl.styleDeclarationsChanged();
      }
      
      public static function registerInheritingStyle(param1:String) : void
      {
         // method body index: 1188 method index: 1334
         impl.registerInheritingStyle(param1);
      }
      
      public static function isInheritingStyle(param1:String) : Boolean
      {
         // method body index: 1189 method index: 1335
         return impl.isInheritingStyle(param1);
      }
      
      public static function isInheritingTextFormatStyle(param1:String) : Boolean
      {
         // method body index: 1190 method index: 1336
         return impl.isInheritingTextFormatStyle(param1);
      }
      
      public static function registerSizeInvalidatingStyle(param1:String) : void
      {
         // method body index: 1191 method index: 1337
         impl.registerSizeInvalidatingStyle(param1);
      }
      
      public static function isSizeInvalidatingStyle(param1:String) : Boolean
      {
         // method body index: 1192 method index: 1338
         return impl.isSizeInvalidatingStyle(param1);
      }
      
      public static function registerParentSizeInvalidatingStyle(param1:String) : void
      {
         // method body index: 1193 method index: 1339
         impl.registerParentSizeInvalidatingStyle(param1);
      }
      
      public static function isParentSizeInvalidatingStyle(param1:String) : Boolean
      {
         // method body index: 1194 method index: 1340
         return impl.isParentSizeInvalidatingStyle(param1);
      }
      
      public static function registerParentDisplayListInvalidatingStyle(param1:String) : void
      {
         // method body index: 1195 method index: 1341
         impl.registerParentDisplayListInvalidatingStyle(param1);
      }
      
      public static function isParentDisplayListInvalidatingStyle(param1:String) : Boolean
      {
         // method body index: 1196 method index: 1342
         return impl.isParentDisplayListInvalidatingStyle(param1);
      }
      
      public static function registerColorName(param1:String, param2:uint) : void
      {
         // method body index: 1197 method index: 1343
         impl.registerColorName(param1,param2);
      }
      
      public static function isColorName(param1:String) : Boolean
      {
         // method body index: 1198 method index: 1344
         return impl.isColorName(param1);
      }
      
      public static function getColorName(param1:Object) : uint
      {
         // method body index: 1199 method index: 1345
         return impl.getColorName(param1);
      }
      
      public static function getColorNames(param1:Array) : void
      {
         // method body index: 1200 method index: 1346
         impl.getColorNames(param1);
      }
      
      public static function isValidStyleValue(param1:*) : Boolean
      {
         // method body index: 1201 method index: 1347
         return impl.isValidStyleValue(param1);
      }
      
      public static function loadStyleDeclarations(param1:String, param2:Boolean = true, param3:Boolean = false, param4:ApplicationDomain = null, param5:SecurityDomain = null) : IEventDispatcher
      {
         // method body index: 1202 method index: 1348
         return impl.loadStyleDeclarations2(param1,param2,param4,param5);
      }
      
      public static function unloadStyleDeclarations(param1:String, param2:Boolean = true) : void
      {
         // method body index: 1203 method index: 1349
         impl.unloadStyleDeclarations(param1,param2);
      }
   }
}

