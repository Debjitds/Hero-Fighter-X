package Data
{
   import Game.*;
   import flash.events.Event;
   import flash.filesystem.*;
   import flash.net.*;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class BgInfoFile
   {
      
      // method body index: 768 method index: 814
      public static var loadingURL:String = // method body index: 768 method index: 814
      null;
      
      public var bg:Array = // method body index: 777 method index: 823
      new Array();
      
      public function BgInfoFile()
      {
         // method body index: 777 method index: 823
         super();
      }
      
      public static function ReGenObs(param1:BgInfoFile) : void
      {
         // method body index: 769 method index: 815
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.bg.length)
         {
            (param1.bg[_loc2_] as Bg).GenObs();
            _loc2_++;
         }
      }
      
      public static function ReallocateLayersToGroup(param1:BgInfoFile) : void
      {
         // method body index: 770 method index: 816
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.bg.length)
         {
            (param1.bg[_loc2_] as Bg).ReallocateLayersToGroup();
            _loc2_++;
         }
      }
      
      public static function RegisterRequiredClasses() : void
      {
         // method body index: 771 method index: 817
         AMF_util.RegisterClassAlias(BgInfoFile);
         AMF_util.RegisterClassAlias(Bg_layer);
         AMF_util.RegisterClassAlias(Bg_layerGroup);
         AMF_util.RegisterClassAlias(Bg_workspace);
         AMF_util.RegisterClassAlias(Bg_workspaceCap);
         AMF_util.RegisterClassAlias(Bg_workspacePic);
         AMF_util.RegisterClassAlias(Bg_obsEdit);
         AMF_util.RegisterClassAlias(Bg_obsPt);
         AMF_util.RegisterClassAlias(Bg_obs);
         AMF_util.RegisterClassAlias(Bg_region);
         AMF_util.RegisterClassAlias(Bg_team_ai);
         AMF_util.RegisterClassAlias(Bg_keypoint);
         AMF_util.RegisterClassAlias(Bg);
      }
      
      public static function LoadFromURL(param1:String) : void
      {
         // method body index: 772 method index: 818
         if(Global.bgInfoFile[param1] != null && Global.bgInfoFile[param1] is BgInfoFile)
         {
            return;
         }
         Global.startLoadTime[param1] = getTimer();
         if(Global.reloadTrial[param1] == null)
         {
            Global.reloadTrial[param1] = 0;
         }
         else
         {
            ++Global.reloadTrial[param1];
         }
         loadingURL = param1;
         Global.bgInfoFile[param1] = "loading...";
         var _loc2_:URLStream = new URLStream();
         _loc2_.removeEventListener(Event.COMPLETE,LoadCompleteHandler);
         _loc2_.addEventListener(Event.COMPLETE,LoadCompleteHandler);
         var _loc3_:URLRequest = new URLRequest(param1);
         _loc2_.load(_loc3_);
      }
      
      private static function LoadCompleteHandler(param1:Event) : void
      {
         // method body index: 773 method index: 819
         RegisterRequiredClasses();
         var _loc2_:ByteArray = param1.target.readObject() as ByteArray;
         _loc2_.uncompress();
         LoadFromBytes(_loc2_,loadingURL);
         loadingURL = null;
      }
      
      public static function LoadFromCompressedBytes(param1:ByteArray, param2:String) : BgInfoFile
      {
         // method body index: 774 method index: 820
         if(Global.bgInfoFile[param2] != null && Global.bgInfoFile[param2] is BgInfoFile)
         {
            return Global.bgInfoFile[param2];
         }
         RegisterRequiredClasses();
         var _loc3_:ByteArray = param1.readObject() as ByteArray;
         _loc3_.uncompress();
         return LoadFromBytes(_loc3_,param2);
      }
      
      private static function LoadFromBytes(param1:ByteArray, param2:String) : BgInfoFile
      {
         // method body index: 775 method index: 821
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Bg = null;
         var _loc9_:Bg_layer = null;
         var _loc10_:Bg_workspace = null;
         var _loc11_:Bg_workspaceCap = null;
         var _loc12_:Bg_workspacePic = null;
         if(Global.bgInfoFile[param2] != null && Global.bgInfoFile[param2] is BgInfoFile)
         {
            return Global.bgInfoFile[param2];
         }
         RegisterRequiredClasses();
         var _loc3_:BgInfoFile = null;
         var _loc7_:String = param1.readUTF();
         if(_loc7_ != "Bg" && _loc7_ != "BgO")
         {
            trace("loading BgO");
            throw new Error("Invalid Bg file.");
         }
         if(_loc7_ == "Bg")
         {
            _loc3_ = AMF_util.AMFbytesToObject(param1.readObject() as ByteArray,BgInfoFile) as BgInfoFile;
         }
         else
         {
            AMF_util.RegisterClassAlias(BgInfoFile);
            _loc3_ = param1.readObject() as BgInfoFile;
         }
         if(param2 != null)
         {
            Global.bgInfoFile[param2] = _loc3_;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.bg.length)
         {
            _loc8_ = _loc3_.bg[_loc4_] as Bg;
            Global.bg[_loc8_.id] = _loc8_;
            _loc5_ = 0;
            while(_loc5_ < _loc8_.layer.length)
            {
               _loc9_ = _loc8_.layer[_loc5_] as Bg_layer;
               if(_loc9_.ssy == 0)
               {
                  _loc9_.ssy = _loc9_.ss;
               }
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc8_.workspace.length)
            {
               _loc10_ = _loc8_.workspace[_loc5_] as Bg_workspace;
               _loc6_ = 0;
               while(_loc6_ < _loc10_.cap.length)
               {
                  _loc11_ = _loc10_.cap[_loc6_] as Bg_workspaceCap;
                  if(_loc11_.ssy == 0)
                  {
                     _loc11_.ssy = _loc11_.ss;
                  }
                  _loc6_++;
               }
               _loc6_ = 0;
               while(_loc6_ < _loc10_.pic.length)
               {
                  _loc12_ = _loc10_.pic[_loc6_] as Bg_workspacePic;
                  if(_loc12_.bitmapPath != null)
                  {
                     _loc12_.bitmapPath = _loc12_.bitmapPath.split("\\").join("/");
                  }
                  _loc6_++;
               }
               _loc5_++;
            }
            if(_loc8_.group == null || _loc8_.group.length == 0)
            {
               _loc8_.group = [new Bg_layerGroup("0")];
            }
            _loc4_++;
         }
         ReGenObs(_loc3_);
         ReallocateLayersToGroup(_loc3_);
         return _loc3_;
      }
      
      public static function LoadFromFile(param1:File) : BgInfoFile
      {
         // method body index: 776 method index: 822
         RegisterRequiredClasses();
         var _loc2_:String = param1.nativePath.replace(File.applicationDirectory.nativePath + "/","").replace(File.applicationDirectory.nativePath + "\\","").split("\\").join("/");
         if(Global.bgInfoFile[_loc2_] != null && Global.bgInfoFile[_loc2_] is BgInfoFile)
         {
            return Global.bgInfoFile[_loc2_] as BgInfoFile;
         }
         var _loc3_:FileStream = new FileStream();
         _loc3_.open(param1,FileMode.READ);
         var _loc4_:ByteArray = _loc3_.readObject() as ByteArray;
         _loc4_.uncompress();
         _loc3_.close();
         return LoadFromBytes(_loc4_,_loc2_);
      }
      
      public function ClearObs() : void
      {
         // method body index: 778 method index: 824
         var _loc1_:int = 0;
         var _loc2_:Bg = null;
         _loc1_ = 0;
         while(_loc1_ < this.bg.length)
         {
            _loc2_ = this.bg[_loc1_] as Bg;
            _loc2_.obs = [];
            _loc2_.obsCam = [];
            _loc1_++;
         }
      }
      
      public function ClearItemObj() : void
      {
         // method body index: 779 method index: 825
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Bg = null;
         var _loc4_:Bg_layer = null;
         _loc1_ = 0;
         while(_loc1_ < this.bg.length)
         {
            _loc3_ = this.bg[_loc1_] as Bg;
            _loc2_ = 0;
            while(_loc2_ < _loc3_.layer.length)
            {
               _loc4_ = _loc3_.layer[_loc2_] as Bg_layer;
               _loc4_.itemObj = null;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function ClearGroupLayers() : void
      {
         // method body index: 780 method index: 826
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Bg = null;
         var _loc4_:Bg_layerGroup = null;
         _loc1_ = 0;
         while(_loc1_ < this.bg.length)
         {
            _loc3_ = this.bg[_loc1_] as Bg;
            _loc2_ = 0;
            while(_loc2_ < _loc3_.group.length)
            {
               _loc4_ = _loc3_.group[_loc2_] as Bg_layerGroup;
               _loc4_.layer = [];
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function ClearBm() : void
      {
         // method body index: 781 method index: 827
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Bg = null;
         var _loc5_:Bg_workspace = null;
         var _loc6_:Bg_workspaceCap = null;
         var _loc7_:Bg_layer = null;
         _loc1_ = 0;
         while(_loc1_ < this.bg.length)
         {
            _loc4_ = this.bg[_loc1_] as Bg;
            _loc4_.snapshot = null;
            _loc2_ = 0;
            while(_loc2_ < _loc4_.workspace.length)
            {
               _loc5_ = _loc4_.workspace[_loc2_] as Bg_workspace;
               _loc5_.bm = null;
               _loc3_ = 0;
               while(_loc3_ < _loc5_.cap.length)
               {
                  _loc6_ = _loc5_.cap[_loc3_] as Bg_workspaceCap;
                  _loc6_.bitmap = null;
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < _loc4_.layer.length)
            {
               _loc7_ = _loc4_.layer[_loc2_] as Bg_layer;
               _loc7_.cap = null;
               _loc2_++;
            }
            _loc1_++;
         }
      }
   }
}

