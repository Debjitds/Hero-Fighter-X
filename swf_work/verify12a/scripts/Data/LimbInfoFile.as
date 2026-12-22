package Data
{
   import flash.errors.*;
   import flash.events.*;
   import flash.filesystem.*;
   import flash.net.*;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import mx.collections.ArrayCollection;
   
   public class LimbInfoFile
   {
      
      // method body index: 703 method index: 749
      public static var loadingURL1:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL2:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL3:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL4:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL5:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL6:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL7:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL8:String = // method body index: 703 method index: 749
      null;
      
      public static var loadingURL9:String = // method body index: 703 method index: 749
      null;
      
      public var limbs:ArrayCollection;
      
      public var limbPics:ArrayCollection;
      
      public var warningMessage:String = "";
      
      public var filename:String;
      
      public var tO:LimbPic;
      
      public function LimbInfoFile()
      {
         // method body index: 755 method index: 801
         super();
         this.limbs = new ArrayCollection();
         this.limbPics = new ArrayCollection();
      }
      
      public static function SetLoadTime(param1:String) : void
      {
         // method body index: 704 method index: 750
         if(Global.limbInfoFile[param1] != null && Global.limbInfoFile[param1] is LimbInfoFile)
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
         Global.limbInfoFile[param1] = "loading...";
      }
      
      public static function SetHandlers(param1:Function, param2:Function, param3:Function, param4:Function, param5:String) : void
      {
         // method body index: 705 method index: 751
         var _loc6_:URLStream = new URLStream();
         _loc6_.addEventListener(Event.COMPLETE,param1);
         _loc6_.addEventListener(ProgressEvent.PROGRESS,param2);
         _loc6_.addEventListener(IOErrorEvent.IO_ERROR,param4);
         _loc6_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,param3);
         var _loc7_:String = Global.GetDownloadPath(param5) + param5 + "?random=" + Math.random() * 1000000;
         var _loc8_:URLRequest = new URLRequest(_loc7_);
         _loc6_.load(_loc8_);
      }
      
      private static function CountFileError(param1:String) : *
      {
         // method body index: 706 method index: 752
         if(Global.fileLoadError[param1] == null || Global.fileLoadError[param1] == undefined)
         {
            Global.fileLoadError[param1] = 1;
         }
         else
         {
            ++Global.fileLoadError[param1];
         }
         trace(" error " + param1 + " " + Global.fileLoadError[param1]);
         Global.startLoadTime[param1] = null;
         Global.limbInfoFile[param1] = null;
      }
      
      private static function securityErrorHandler1(param1:SecurityErrorEvent) : void
      {
         // method body index: 707 method index: 753
         CountFileError(loadingURL1);
         loadingURL1 = null;
      }
      
      private static function securityErrorHandler2(param1:SecurityErrorEvent) : void
      {
         // method body index: 708 method index: 754
         CountFileError(loadingURL2);
         loadingURL2 = null;
      }
      
      private static function securityErrorHandler3(param1:SecurityErrorEvent) : void
      {
         // method body index: 709 method index: 755
         CountFileError(loadingURL3);
         loadingURL3 = null;
      }
      
      private static function securityErrorHandler4(param1:SecurityErrorEvent) : void
      {
         // method body index: 710 method index: 756
         CountFileError(loadingURL4);
         loadingURL4 = null;
      }
      
      private static function securityErrorHandler5(param1:SecurityErrorEvent) : void
      {
         // method body index: 711 method index: 757
         CountFileError(loadingURL5);
         loadingURL5 = null;
      }
      
      private static function securityErrorHandler6(param1:SecurityErrorEvent) : void
      {
         // method body index: 712 method index: 758
         CountFileError(loadingURL6);
         loadingURL6 = null;
      }
      
      private static function securityErrorHandler7(param1:SecurityErrorEvent) : void
      {
         // method body index: 713 method index: 759
         CountFileError(loadingURL7);
         loadingURL7 = null;
      }
      
      private static function securityErrorHandler8(param1:SecurityErrorEvent) : void
      {
         // method body index: 714 method index: 760
         CountFileError(loadingURL8);
         loadingURL8 = null;
      }
      
      private static function securityErrorHandler9(param1:SecurityErrorEvent) : void
      {
         // method body index: 715 method index: 761
         CountFileError(loadingURL9);
         loadingURL9 = null;
      }
      
      private static function ioErrorHandler1(param1:IOErrorEvent) : void
      {
         // method body index: 716 method index: 762
         CountFileError(loadingURL1);
         loadingURL1 = null;
      }
      
      private static function ioErrorHandler2(param1:IOErrorEvent) : void
      {
         // method body index: 717 method index: 763
         CountFileError(loadingURL2);
         loadingURL2 = null;
      }
      
      private static function ioErrorHandler3(param1:IOErrorEvent) : void
      {
         // method body index: 718 method index: 764
         CountFileError(loadingURL3);
         loadingURL3 = null;
      }
      
      private static function ioErrorHandler4(param1:IOErrorEvent) : void
      {
         // method body index: 719 method index: 765
         CountFileError(loadingURL4);
         loadingURL4 = null;
      }
      
      private static function ioErrorHandler5(param1:IOErrorEvent) : void
      {
         // method body index: 720 method index: 766
         CountFileError(loadingURL5);
         loadingURL5 = null;
      }
      
      private static function ioErrorHandler6(param1:IOErrorEvent) : void
      {
         // method body index: 721 method index: 767
         CountFileError(loadingURL6);
         loadingURL6 = null;
      }
      
      private static function ioErrorHandler7(param1:IOErrorEvent) : void
      {
         // method body index: 722 method index: 768
         CountFileError(loadingURL7);
         loadingURL7 = null;
      }
      
      private static function ioErrorHandler8(param1:IOErrorEvent) : void
      {
         // method body index: 723 method index: 769
         CountFileError(loadingURL8);
         loadingURL8 = null;
      }
      
      private static function ioErrorHandler9(param1:IOErrorEvent) : void
      {
         // method body index: 724 method index: 770
         CountFileError(loadingURL9);
         loadingURL9 = null;
      }
      
      public static function ProgressHandler1(param1:ProgressEvent) : void
      {
         // method body index: 725 method index: 771
         Global.startLoadTime[loadingURL1] = getTimer();
      }
      
      public static function ProgressHandler2(param1:ProgressEvent) : void
      {
         // method body index: 726 method index: 772
         Global.startLoadTime[loadingURL2] = getTimer();
      }
      
      public static function ProgressHandler3(param1:ProgressEvent) : void
      {
         // method body index: 727 method index: 773
         Global.startLoadTime[loadingURL3] = getTimer();
      }
      
      public static function ProgressHandler4(param1:ProgressEvent) : void
      {
         // method body index: 728 method index: 774
         Global.startLoadTime[loadingURL4] = getTimer();
      }
      
      public static function ProgressHandler5(param1:ProgressEvent) : void
      {
         // method body index: 729 method index: 775
         Global.startLoadTime[loadingURL5] = getTimer();
      }
      
      public static function ProgressHandler6(param1:ProgressEvent) : void
      {
         // method body index: 730 method index: 776
         Global.startLoadTime[loadingURL6] = getTimer();
      }
      
      public static function ProgressHandler7(param1:ProgressEvent) : void
      {
         // method body index: 731 method index: 777
         Global.startLoadTime[loadingURL7] = getTimer();
      }
      
      public static function ProgressHandler8(param1:ProgressEvent) : void
      {
         // method body index: 732 method index: 778
         Global.startLoadTime[loadingURL8] = getTimer();
      }
      
      public static function ProgressHandler9(param1:ProgressEvent) : void
      {
         // method body index: 733 method index: 779
         Global.startLoadTime[loadingURL9] = getTimer();
      }
      
      public static function LoadFromURL1(param1:String) : void
      {
         // method body index: 734 method index: 780
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL1 = param1;
         SetHandlers(LoadCompleteHandler1,ProgressHandler1,securityErrorHandler1,ioErrorHandler1,param1);
      }
      
      public static function LoadFromURL2(param1:String) : void
      {
         // method body index: 735 method index: 781
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL2 = param1;
         SetHandlers(LoadCompleteHandler2,ProgressHandler2,securityErrorHandler2,ioErrorHandler2,param1);
      }
      
      public static function LoadFromURL3(param1:String) : void
      {
         // method body index: 736 method index: 782
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL3 = param1;
         SetHandlers(LoadCompleteHandler3,ProgressHandler3,securityErrorHandler3,ioErrorHandler3,param1);
      }
      
      public static function LoadFromURL4(param1:String) : void
      {
         // method body index: 737 method index: 783
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL4 = param1;
         SetHandlers(LoadCompleteHandler4,ProgressHandler4,securityErrorHandler4,ioErrorHandler4,param1);
      }
      
      public static function LoadFromURL5(param1:String) : void
      {
         // method body index: 738 method index: 784
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL5 = param1;
         SetHandlers(LoadCompleteHandler5,ProgressHandler5,securityErrorHandler5,ioErrorHandler5,param1);
      }
      
      public static function LoadFromURL6(param1:String) : void
      {
         // method body index: 739 method index: 785
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL6 = param1;
         SetHandlers(LoadCompleteHandler6,ProgressHandler6,securityErrorHandler6,ioErrorHandler6,param1);
      }
      
      public static function LoadFromURL7(param1:String) : void
      {
         // method body index: 740 method index: 786
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL7 = param1;
         SetHandlers(LoadCompleteHandler7,ProgressHandler7,securityErrorHandler7,ioErrorHandler7,param1);
      }
      
      public static function LoadFromURL8(param1:String) : void
      {
         // method body index: 741 method index: 787
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL8 = param1;
         SetHandlers(LoadCompleteHandler8,ProgressHandler8,securityErrorHandler8,ioErrorHandler8,param1);
      }
      
      public static function LoadFromURL9(param1:String) : void
      {
         // method body index: 742 method index: 788
         G.log("Lmi-LoadFromURL:" + param1);
         SetLoadTime(param1);
         loadingURL9 = param1;
         SetHandlers(LoadCompleteHandler9,ProgressHandler9,securityErrorHandler9,ioErrorHandler9,param1);
      }
      
      private static function LoadCompleteHandler1(param1:Event) : void
      {
         // method body index: 743 method index: 789
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL1);
            loadingURL1 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL1);
            loadingURL1 = null;
         }
      }
      
      private static function LoadCompleteHandler2(param1:Event) : void
      {
         // method body index: 744 method index: 790
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL2);
            loadingURL2 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL2);
            loadingURL2 = null;
         }
      }
      
      private static function LoadCompleteHandler3(param1:Event) : void
      {
         // method body index: 745 method index: 791
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL3);
            loadingURL3 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL3);
            loadingURL3 = null;
         }
      }
      
      private static function LoadCompleteHandler4(param1:Event) : void
      {
         // method body index: 746 method index: 792
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL4);
            loadingURL4 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL4);
            loadingURL4 = null;
         }
      }
      
      private static function LoadCompleteHandler5(param1:Event) : void
      {
         // method body index: 747 method index: 793
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL5);
            loadingURL5 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL5);
            loadingURL5 = null;
         }
      }
      
      private static function LoadCompleteHandler6(param1:Event) : void
      {
         // method body index: 748 method index: 794
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL6);
            loadingURL6 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL6);
            loadingURL6 = null;
         }
      }
      
      private static function LoadCompleteHandler7(param1:Event) : void
      {
         // method body index: 749 method index: 795
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL7);
            loadingURL7 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL7);
            loadingURL7 = null;
         }
      }
      
      private static function LoadCompleteHandler8(param1:Event) : void
      {
         // method body index: 750 method index: 796
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL8);
            loadingURL8 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL8);
            loadingURL8 = null;
         }
      }
      
      private static function LoadCompleteHandler9(param1:Event) : void
      {
         // method body index: 751 method index: 797
         var bytes:ByteArray = null;
         var event:Event = param1;
         try
         {
            bytes = event.target.readObject() as ByteArray;
            bytes.uncompress();
            LoadFromBytes(bytes,loadingURL9);
            loadingURL9 = null;
         }
         catch(error:Error)
         {
            CountFileError(loadingURL9);
            loadingURL9 = null;
         }
      }
      
      public static function LoadFromCompressedBytes(param1:ByteArray, param2:String) : LimbInfoFile
      {
         // method body index: 752 method index: 798
         if(Global.limbInfoFile[param2] != null && Global.limbInfoFile[param2] is LimbInfoFile)
         {
            return Global.limbInfoFile[param2];
         }
         Global.CountTimeStart(param2);
         var _loc3_:ByteArray = param1.readObject() as ByteArray;
         _loc3_.uncompress();
         return LoadFromBytes(_loc3_,param2);
      }
      
      private static function LoadFromBytes(param1:ByteArray, param2:String) : LimbInfoFile
      {
         // method body index: 753 method index: 799
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:Limb = null;
         var _loc9_:LimbPic = null;
         if(Global.limbInfoFile[param2] != null && Global.limbInfoFile[param2] is LimbInfoFile)
         {
            return Global.limbInfoFile[param2];
         }
         var _loc3_:LimbInfoFile = new LimbInfoFile();
         _loc3_.filename = param2;
         _loc3_.limbs = new ArrayCollection();
         _loc3_.limbPics = new ArrayCollection();
         var _loc4_:String = param1.readUTF();
         if(_loc4_ != "limbInfo" && _loc4_ != "limbInfoO")
         {
            throw new Error("Invalid lmi file.");
         }
         var _loc10_:String = "";
         _loc7_ = uint(param1.readInt());
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            if(_loc4_ == "limbInfo")
            {
               _loc9_ = AMF_util.AMFbytesToObject(param1.readObject() as ByteArray,LimbPic) as LimbPic;
            }
            else
            {
               AMF_util.RegisterClassAlias(LimbPic);
               _loc9_ = param1.readObject() as LimbPic;
            }
            _loc3_.limbPics.addItem(_loc9_);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            _loc9_ = _loc3_.limbPics[_loc5_] as LimbPic;
            _loc9_.ba = param1.readObject() as ByteArray;
            if(_loc9_.filename != null)
            {
            }
            if(_loc9_.ba != null && _loc9_.embeded == true)
            {
               Global.pngByteArray[_loc9_.filename] = _loc9_.ba as ByteArray;
               Global.crop[_loc9_.filename] = {
                  "x":_loc9_.cx,
                  "y":_loc9_.cy
               };
               Global.r0[_loc9_.filename] = _loc9_.r0;
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            if((_loc3_.limbPics[_loc5_] as LimbPic).refIndex < 0 || (_loc3_.limbPics[_loc5_] as LimbPic).refIndex >= _loc7_ || (_loc3_.limbPics[_loc5_] as LimbPic).refIndex == _loc5_)
            {
               (_loc3_.limbPics[_loc5_] as LimbPic).ref = null;
            }
            else
            {
               (_loc3_.limbPics[_loc5_] as LimbPic).ref = _loc3_.limbPics[(_loc3_.limbPics[_loc5_] as LimbPic).refIndex];
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            if((_loc3_.limbPics[_loc5_] as LimbPic).bmRefIndex < 0 || (_loc3_.limbPics[_loc5_] as LimbPic).bmRefIndex >= _loc7_ || (_loc3_.limbPics[_loc5_] as LimbPic).bmRefIndex == _loc5_)
            {
               (_loc3_.limbPics[_loc5_] as LimbPic).bmRef = null;
            }
            else
            {
               (_loc3_.limbPics[_loc5_] as LimbPic).bmRef = _loc3_.limbPics[(_loc3_.limbPics[_loc5_] as LimbPic).bmRefIndex];
            }
            _loc5_++;
         }
         _loc7_ = uint(param1.readInt());
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            if(_loc4_ == "limbInfo")
            {
               _loc8_ = AMF_util.AMFbytesToObject(param1.readObject() as ByteArray,Limb) as Limb;
            }
            else
            {
               AMF_util.RegisterClassAlias(Limb);
               _loc8_ = param1.readObject() as Limb;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc8_.limbPicIndex.length)
            {
               if(_loc8_.limbPicIndex[_loc6_] < 0 || _loc8_.limbPicIndex[_loc6_] >= _loc3_.limbPics.length || _loc8_.limbPicIndex[_loc6_] == null)
               {
                  _loc8_.limbPic[_loc6_] = null;
               }
               else
               {
                  _loc8_.limbPic[_loc6_] = _loc3_.limbPics[_loc8_.limbPicIndex[_loc6_]];
               }
               _loc6_++;
            }
            Global.limb[_loc8_.name] = _loc8_;
            if(Global.limbBelongsTo[_loc8_.name] != null)
            {
               if(Global.limbBelongsTo[_loc8_.name] != param2)
               {
                  _loc10_ += "Warning! The limb name \'" + _loc8_.name + "\' is being used by \'" + Global.limbBelongsTo[_loc8_.name] + "\' and \'" + param2 + "\' at the same time.\n";
               }
            }
            else
            {
               Global.limbBelongsTo[_loc8_.name] = param2;
            }
            _loc3_.limbs.addItem(_loc8_);
            _loc5_++;
         }
         Global.limbInfoFile[param2] = _loc3_;
         if(Global.lmi_is_being_loaded[param2] == true)
         {
            Global.lmi_is_being_loaded[param2] = false;
         }
         if(_loc10_ != "")
         {
            G.log(_loc10_);
         }
         Global.CountTimeEnd(param2);
         return _loc3_;
      }
      
      public static function LoadFromFile(param1:File) : LimbInfoFile
      {
         // method body index: 754 method index: 800
         var _loc2_:String = param1.nativePath.replace(File.applicationDirectory.nativePath + "/","").replace(File.applicationDirectory.nativePath + "\\","").split("\\").join("/");
         if(Global.limbInfoFile[_loc2_] != null && Global.limbInfoFile[_loc2_] is LimbInfoFile)
         {
            return Global.limbInfoFile[_loc2_] as LimbInfoFile;
         }
         var _loc3_:FileStream = new FileStream();
         _loc3_.open(param1,FileMode.READ);
         var _loc4_:ByteArray = _loc3_.readObject() as ByteArray;
         _loc4_.uncompress();
         _loc3_.close();
         return LoadFromBytes(_loc4_,_loc2_);
      }
      
      public function AddPicturePath(param1:String) : LimbPic
      {
         // method body index: 756 method index: 802
         var _loc2_:uint = 0;
         var _loc3_:LimbPic = null;
         _loc2_ = 0;
         while(_loc2_ < this.limbPics.length)
         {
            if((this.limbPics[_loc2_] as LimbPic).filename == param1)
            {
               _loc3_ = this.limbPics[_loc2_] as LimbPic;
               break;
            }
            _loc2_++;
         }
         var _loc4_:LimbPic = new LimbPic(param1);
         if(_loc3_ != null)
         {
            _loc4_.bmRef = _loc3_;
            _loc4_.bmRefIndex = _loc3_.index;
         }
         this.limbPics.addItem(_loc4_);
         return _loc4_;
      }
      
      public function AddPicturePathWontDup(param1:String) : LimbPic
      {
         // method body index: 757 method index: 803
         var _loc2_:uint = 0;
         var _loc3_:LimbPic = null;
         _loc2_ = 0;
         while(_loc2_ < this.limbPics.length)
         {
            if((this.limbPics[_loc2_] as LimbPic).filename.toUpperCase() == param1.toUpperCase())
            {
               return this.limbPics[_loc2_] as LimbPic;
            }
            _loc2_++;
         }
         var _loc4_:LimbPic = new LimbPic(param1);
         this.limbPics.addItem(_loc4_);
         return _loc4_;
      }
      
      public function showWarningMessageIfAny() : void
      {
         // method body index: 758 method index: 804
         if(this.warningMessage != "")
         {
            G.log(this.warningMessage);
            this.warningMessage = "";
         }
      }
      
      public function SortOnFilename(param1:ArrayCollection, param2:int, param3:int) : void
      {
         // method body index: 759 method index: 805
         var _loc4_:int = param2;
         var _loc5_:* = param3;
         var _loc6_:String = (param1[Math.round((param2 + param3) * 0.5)] as LimbPic).filename;
         while(_loc4_ <= _loc5_)
         {
            while((param1[_loc4_] as LimbPic).filename < _loc6_)
            {
               _loc4_++;
            }
            while((param1[_loc5_] as LimbPic).filename > _loc6_)
            {
               _loc5_--;
            }
            if(_loc4_ <= _loc5_)
            {
               this.tO = param1[_loc4_] as LimbPic;
               param1[_loc4_] = param1[_loc5_];
               _loc4_++;
               param1[_loc5_] = this.tO;
               _loc5_--;
            }
         }
         if(param2 < _loc5_)
         {
            this.SortOnFilename(param1,param2,_loc5_);
         }
         if(_loc4_ < param3)
         {
            this.SortOnFilename(param1,_loc4_,param3);
         }
      }
      
      public function SortLimbPicsAccordingToFilename() : void
      {
         // method body index: 760 method index: 806
         this.SortOnFilename(this.limbPics,0,this.limbPics.length - 1);
         this.limbPics.refresh();
      }
      
      public function UpdateLimbPicsIndices() : void
      {
         // method body index: 761 method index: 807
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:LimbPic = null;
         var _loc4_:Limb = null;
         _loc1_ = 0;
         while(_loc1_ < this.limbPics.length)
         {
            _loc3_ = this.limbPics[_loc1_] as LimbPic;
            _loc3_.index = _loc1_;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.limbPics.length)
         {
            _loc3_ = this.limbPics[_loc1_] as LimbPic;
            if(_loc3_.ref != null)
            {
               _loc3_.refIndex = _loc3_.ref.index;
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.limbPics.length)
         {
            _loc3_ = this.limbPics[_loc1_] as LimbPic;
            if(_loc3_.bmRef != null)
            {
               _loc3_.bmRefIndex = _loc3_.bmRef.index;
               _loc3_.r0 = _loc3_.bmRef.r0;
               _loc3_.r = _loc3_.bmRef.r;
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.limbs.length)
         {
            _loc4_ = this.limbs[_loc1_] as Limb;
            _loc2_ = 0;
            while(_loc2_ < _loc4_.limbPic.length)
            {
               if(_loc4_.limbPic[_loc2_] as LimbPic == null)
               {
                  _loc4_.limbPicIndex[_loc2_] = null;
               }
               else
               {
                  _loc4_.limbPicIndex[_loc2_] = (_loc4_.limbPic[_loc2_] as LimbPic).index;
               }
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function CopyJointsIfRef(param1:LimbPic) : void
      {
         // method body index: 762 method index: 808
         var _loc2_:int = 0;
         if(param1.ref != null)
         {
            param1.j = [];
            _loc2_ = 0;
            while(_loc2_ < param1.ref.j.length)
            {
               param1.j.push({
                  "x":param1.ref.j[_loc2_].x,
                  "y":param1.ref.j[_loc2_].y
               });
               _loc2_++;
            }
         }
      }
   }
}

