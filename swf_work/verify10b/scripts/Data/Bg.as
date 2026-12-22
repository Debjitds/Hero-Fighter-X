package Data
{
   import Game.C;
   import Game.ObjBg;
   import Game.ObjI;
   import Game.World;
   import flash.display.*;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class Bg
   {
      
      public static var snapshot2:BitmapData;
      
      public static var snapshot3:BitmapData;
      
      public static var snapshot4:BitmapData;
      
      private static var temp_bm:Bitmap;
      
      private static var tempOI:ObjI;
      
      // method body index: 658 method index: 663
      public static const snapshot_r:Number = // method body index: 658 method index: 663
      1.42857142857;
      
      public static const snapshot_r2:Number = // method body index: 658 method index: 663
      0.71428571428;
      
      public var name:String;
      
      public var id:String;
      
      public var w:int;
      
      public var w2:int;
      
      public var h:int;
      
      public var snapshot_scale:Number;
      
      public var topY:int = 0;
      
      public var botY:int = 800;
      
      public var topY2:int = 0;
      
      public var botY2:int = 1600;
      
      public var snapshot:BitmapData;
      
      public var snapshot_x:int = -1142;
      
      public var snapshot_y:int = 0;
      
      public var snapshot_w:int = 1142;
      
      public var snapshot_num:int = 1;
      
      public var snapshot_x2:int = -1142;
      
      public var snapshot_y2:int = 0;
      
      public var snapshot_w2:int = -1;
      
      public var snapshot_x3:int = -1142;
      
      public var snapshot_y3:int = 0;
      
      public var snapshot_w3:int = -1;
      
      public var snapshot_x4:int = -1142;
      
      public var snapshot_y4:int = 0;
      
      public var snapshot_w4:int = -1;
      
      public var workspace:Array = // method body index: 659 method index: 664
      new Array();
      
      public var layer:Array = // method body index: 659 method index: 664
      new Array();
      
      public var group:Array = // method body index: 659 method index: 664
      new Array();
      
      public var obsEdit:Array = // method body index: 659 method index: 664
      new Array();
      
      public var obsCam:Array = // method body index: 659 method index: 664
      new Array();
      
      public var obs:Array = // method body index: 659 method index: 664
      new Array();
      
      public var region:Array = // method body index: 659 method index: 664
      new Array();
      
      public var keypoint:Array = // method body index: 659 method index: 664
      new Array();
      
      public var team_ai:Array = // method body index: 659 method index: 664
      new Array();
      
      public var battleteamno:int = -1;
      
      private var clipRect:Rectangle;
      
      private var i:int;
      
      private var j:int;
      
      private var k:int;
      
      private var ws:Bg_workspace;
      
      private var l:Bg_layer;
      
      private var g:Bg_layerGroup;
      
      private var gx:int;
      
      private var gy:int;
      
      private var gx2:int;
      
      private var gy2:int;
      
      private var xD:int;
      
      private var matrix:Matrix = // method body index: 659 method index: 664
      new Matrix();
      
      private var sss:Number;
      
      private var drawX:Number;
      
      private var drawY:Number;
      
      private var tempX:Number;
      
      private var tempY:Number;
      
      private var layerLen:int;
      
      private var dx2:int;
      
      private var dy2:int;
      
      private var gxS:int;
      
      private var gyS:int;
      
      private var gx2S:int;
      
      private var gy2S:int;
      
      private var drawX2:int;
      
      private var drawY2:int;
      
      public function Bg()
      {
         // method body index: 659 method index: 664
         super();
         this.group = [new Bg_layerGroup("0")];
      }
      
      public function DrawOnStage(param1:Number, param2:Number, param3:int, param4:int, param5:Number, param6:Boolean, param7:Number = 1) : void
      {
         // method body index: 660 method index: 665
         var _loc8_:Spt = null;
         this.dx2 = param3 + param1 / param5;
         this.dy2 = param4 + param2 / param5;
         this.clipRect = new Rectangle(0,0,param1,param2);
         this.k = 0;
         while(this.k < this.group.length)
         {
            this.g = this.group[this.k] as Bg_layerGroup;
            this.gx = this.g.x;
            this.gy = this.g.y;
            this.gx2 = this.g.x + this.g.w;
            this.gy2 = this.g.y + this.g.h;
            if(!(this.g.w != 0 && (this.gx > this.dx2 || this.gy > this.dy2 || param3 > this.g.w + this.gx || param4 > this.g.h + this.gy)))
            {
               this.gxS = (this.gx - param3) * param5;
               this.gx2S = (this.gx2 - param3) * param5;
               this.gyS = (this.gy - param4) * param5;
               this.gy2S = (this.gy2 - param4) * param5;
               this.layerLen = this.g.layer.length;
               this.i = 0;
               while(this.i < this.layerLen)
               {
                  this.l = this.g.layer[this.i] as Bg_layer;
                  if(!(param6 && this.l.z > 0))
                  {
                     if(this.l.id != null)
                     {
                        if(this.l.isItem)
                        {
                           if(World.dummyWorld == null)
                           {
                              World.dummyWorld = new World(1000,1000);
                              World.dummyWorld.scale = 1;
                              World.dummyWorld.sclX = 0;
                              World.dummyWorld.sclY = 0;
                              World.dummyWorld.sclX2 = 99999;
                              World.dummyWorld.sclY2 = 99999;
                           }
                           if(this.l.itemObj == null && (!param6 || this.l.xOffset < C._itemType_castle))
                           {
                              _loc8_ = Global.sptHash["item"];
                              this.l.itemObj = new ObjI("dummy",World.dummyWorld,Global.sptHash["item"],"",-1);
                              this.l.itemObj.SetA(Global.iteHash[this.l.id],C._basic,2);
                              this.l.itemObj.setAGProperties();
                              this.l.itemObj.facing = this.l.yCenter;
                              if(!param6 && this.l.xOffset >= C._itemType_castle)
                              {
                                 this.l.itemObj.dura0 = 0;
                              }
                           }
                           if(this.l.itemObj != null)
                           {
                              if(!param6)
                              {
                                 if(Global.battleMode)
                                 {
                                    if(Global.battleType == 12 && (this.l.id == "flaga" || this.l.id == "flagc"))
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flagb"],C._basic,2);
                                    }
                                    else if(Global.battleType == 12 && this.l.id == "flagb")
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flaga"],C._basic,2);
                                    }
                                    else if(Global.battleType == 13 && (this.l.id == "flagc" || this.l.id == "flagd"))
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flagb"],C._basic,2);
                                    }
                                    else if(Global.battleType == 22 && (this.l.id == "flaga" || this.l.id == "flagc"))
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flaga"],C._basic,2);
                                    }
                                    else if(Global.battleType == 22 && (this.l.id == "flagb" || this.l.id == "flagd"))
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flagb"],C._basic,2);
                                    }
                                    else if(Global.battleType == 112 && this.l.id == "flaga")
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flagb"],C._basic,2);
                                    }
                                    else if(Global.battleType == 112 && this.l.id == "flagb")
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flagb"],C._basic,2);
                                    }
                                    else if(Global.battleType == 112 && this.l.id == "flagc")
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flaga"],C._basic,2);
                                    }
                                    else if(Global.battleType == 112 && this.l.id == "flagd")
                                    {
                                       this.l.itemObj.SetA(Global.iteHash["flagc"],C._basic,2);
                                    }
                                    else
                                    {
                                       this.l.itemObj.SetA(Global.iteHash[this.l.id],C._basic,2);
                                    }
                                 }
                              }
                              this.l.itemObj.Run();
                              this.sss = (param5 - param7) * this.l.ss + param7;
                              World.dummyWorld.scale = param5 / 2;
                              World.dummyWorld.sclX = param3 * 2;
                              World.dummyWorld.sclY = param4 * 2;
                              World.dummyWorld.sclX2 = param3 * 2 + param1 / (param5 / 2);
                              World.dummyWorld.sclY2 = param4 * 2 + param2 / (param5 / 2);
                              if(this.l.xDiv == 0 || this.l.xRepeatNo == 0)
                              {
                                 this.l.itemObj.x = this.l.x * 2;
                                 this.l.itemObj.y = this.l.y * 2;
                                 this.l.itemObj.z = this.l.z * 2;
                                 this.l.itemObj.DrawCombinedOnStage();
                              }
                              else
                              {
                                 this.j = 0;
                                 while(this.j < this.l.xRepeatNo)
                                 {
                                    this.drawX = (this.tempX + this.l.xDiv * this.j) * this.l.ss;
                                    this.drawY = this.tempY + this.l.yDiv * this.j;
                                    this.l.itemObj.x = (this.l.x + this.l.xDiv * this.j) * 2;
                                    this.l.itemObj.y = this.l.y * 2;
                                    this.l.itemObj.z = this.l.z * 2;
                                    this.l.itemObj.DrawCombinedOnStage();
                                    ++this.j;
                                 }
                              }
                           }
                        }
                        else if(this.l.cap == null || this.l.cap.bitmap == null)
                        {
                           this.GenLayers();
                        }
                        else
                        {
                           this.sss = (param5 - param7) * this.l.ss + param7;
                           if(this.l.xDiv == 0)
                           {
                              this.drawX = (this.gx - param3 + this.l.x) * this.l.ss;
                              this.drawY = (this.gy + this.l.y - param4) * this.l.ssy;
                              if(this.drawX * this.sss < param1 && this.drawY * this.sss < param2 && (this.drawX + this.l.w) * this.sss >= 0 && (this.drawY + this.l.h) * this.sss >= 0)
                              {
                                 this.matrix.identity();
                                 this.matrix.scale(G.bg_r,G.bg_r);
                                 this.matrix.translate(this.drawX,this.drawY);
                                 this.matrix.scale(this.sss,this.sss);
                                 if(G.bm_i < G.bm_len)
                                 {
                                    temp_bm = G.bm[G.bm_i] as Bitmap;
                                    temp_bm.visible = true;
                                    temp_bm.bitmapData = this.l.cap.bitmap;
                                    temp_bm.transform.matrix = this.matrix;
                                    temp_bm.blendMode = BlendMode.NORMAL;
                                    temp_bm = null;
                                    ++G.bm_i;
                                 }
                              }
                           }
                           else if(this.l.xRepeatNo == 0)
                           {
                              this.drawY = (this.gy + this.l.y - param4) * this.l.ssy;
                              this.j = this.l.xOffset;
                              while(this.j < (this.w - this.l.xEnd) / this.l.ss)
                              {
                                 this.xD = this.j + this.l.x;
                                 this.drawX = (this.gx - param3 + this.xD) * this.l.ss;
                                 if(this.l.cap.bitmap != null)
                                 {
                                    this.drawX2 = this.drawX + this.l.cap.bitmap.width * G.bg_r;
                                    this.drawY2 = this.drawY + this.l.cap.bitmap.height * G.bg_r;
                                    if(this.g.w != 0 && (this.gxS > this.drawX2 * this.sss || this.gyS > this.drawY2 * this.sss || this.drawX * this.sss > this.gx2S || this.drawY * this.sss > this.gy2S))
                                    {
                                       break;
                                    }
                                 }
                                 if(this.drawX * this.sss < param1 && this.drawY * this.sss < param2 && (this.drawX + this.l.w) * this.sss >= 0 && (this.drawY + this.l.h) * this.sss >= 0)
                                 {
                                    this.matrix.identity();
                                    this.matrix.scale(G.bg_r,G.bg_r);
                                    this.matrix.translate(this.drawX,this.drawY);
                                    this.matrix.scale(this.sss,this.sss);
                                    if(G.bm_i < G.bm_len)
                                    {
                                       temp_bm = G.bm[G.bm_i] as Bitmap;
                                       temp_bm.visible = true;
                                       temp_bm.bitmapData = this.l.cap.bitmap;
                                       temp_bm.transform.matrix = this.matrix;
                                       temp_bm.blendMode = BlendMode.NORMAL;
                                       temp_bm = null;
                                       ++G.bm_i;
                                    }
                                 }
                                 this.j += this.l.xDiv / this.l.ss;
                              }
                           }
                           else if(this.l.yDiv == 0)
                           {
                              this.drawY = (this.gy + this.l.y - param4) * this.l.ssy;
                              this.tempX = this.gx - param3 + this.l.xOffset + this.l.x;
                              this.j = 0;
                              while(this.j < this.l.xRepeatNo)
                              {
                                 this.drawX = (this.tempX + this.l.xDiv * this.j) * this.l.ss;
                                 if(this.l.cap.bitmap != null)
                                 {
                                    this.drawX2 = this.drawX + this.l.cap.bitmap.width * G.bg_r;
                                    this.drawY2 = this.drawY + this.l.cap.bitmap.height * G.bg_r;
                                    if(this.g.w != 0 && (this.gxS > this.drawX2 * this.sss || this.gyS > this.drawY2 * this.sss || this.drawX * this.sss > this.gx2S || this.drawY * this.sss > this.gy2S))
                                    {
                                       break;
                                    }
                                 }
                                 if(this.drawX * this.sss < param1 && this.drawY * this.sss < param2 && (this.drawX + this.l.w) * this.sss >= 0 && (this.drawY + this.l.h) * this.sss >= 0)
                                 {
                                    this.matrix.identity();
                                    this.matrix.scale(G.bg_r,G.bg_r);
                                    this.matrix.translate(this.drawX,this.drawY);
                                    this.matrix.scale(this.sss,this.sss);
                                    if(G.bm_i < G.bm_len)
                                    {
                                       temp_bm = G.bm[G.bm_i] as Bitmap;
                                       temp_bm.visible = true;
                                       temp_bm.bitmapData = this.l.cap.bitmap;
                                       temp_bm.transform.matrix = this.matrix;
                                       temp_bm.blendMode = BlendMode.NORMAL;
                                       temp_bm = null;
                                       ++G.bm_i;
                                    }
                                 }
                                 ++this.j;
                              }
                           }
                           else
                           {
                              this.tempX = this.gx - param3 + this.l.xOffset + this.l.x;
                              this.tempY = (this.gy + this.l.y - param4) * this.l.ssy;
                              this.j = 0;
                              while(this.j < this.l.xRepeatNo)
                              {
                                 this.drawX = (this.tempX + this.l.xDiv * this.j) * this.l.ss;
                                 this.drawY = this.tempY + this.l.yDiv * this.j;
                                 if(this.l.cap.bitmap != null)
                                 {
                                    this.drawX2 = this.drawX + this.l.cap.bitmap.width * G.bg_r;
                                    this.drawY2 = this.drawY + this.l.cap.bitmap.height * G.bg_r;
                                    if(this.g.w != 0 && (this.gxS > this.drawX2 * this.sss || this.gyS > this.drawY2 * this.sss || this.drawX * this.sss > this.gx2S || this.drawY * this.sss > this.gy2S))
                                    {
                                       break;
                                    }
                                 }
                                 if(this.drawX * this.sss < param1 && this.drawY * this.sss < param2 && (this.drawX + this.l.w) * this.sss >= 0 && (this.drawY + this.l.h) * this.sss >= 0)
                                 {
                                    this.matrix.identity();
                                    this.matrix.scale(G.bg_r,G.bg_r);
                                    this.matrix.translate(this.drawX,this.drawY);
                                    this.matrix.scale(this.sss,this.sss);
                                    if(G.bm_i < G.bm_len)
                                    {
                                       temp_bm = G.bm[G.bm_i] as Bitmap;
                                       temp_bm.visible = true;
                                       temp_bm.bitmapData = this.l.cap.bitmap;
                                       temp_bm.transform.matrix = this.matrix;
                                       temp_bm.blendMode = BlendMode.NORMAL;
                                       temp_bm = null;
                                       ++G.bm_i;
                                    }
                                 }
                                 ++this.j;
                              }
                           }
                        }
                     }
                  }
                  ++this.i;
               }
            }
            ++this.k;
         }
      }
      
      public function CreateUnfinishedLayerFromCap() : void
      {
         // method body index: 661 method index: 666
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Bg_workspace = null;
         var _loc5_:Bg_workspaceCap = null;
         var _loc6_:Bg_layer = null;
         var _loc7_:Bg_layer = null;
         _loc1_ = 0;
         while(_loc1_ < this.workspace.length)
         {
            _loc4_ = this.workspace[_loc1_] as Bg_workspace;
            _loc2_ = 0;
            while(_loc2_ < _loc4_.cap.length)
            {
               _loc5_ = _loc4_.cap[_loc2_] as Bg_workspaceCap;
               if(_loc5_.initLayerAttributes)
               {
                  _loc7_ = null;
                  _loc3_ = 0;
                  while(_loc3_ < this.layer.length)
                  {
                     _loc6_ = this.layer[_loc3_] as Bg_layer;
                     if(_loc6_.id == _loc5_.layerId && !_loc6_.manual)
                     {
                        _loc7_ = _loc6_;
                        break;
                     }
                     _loc3_++;
                  }
                  if(_loc7_ == null)
                  {
                     _loc7_ = new Bg_layer();
                     this.layer.push(_loc7_);
                  }
                  _loc7_.id = _loc5_.layerId;
                  if(_loc5_.layerX < 0)
                  {
                     _loc7_.x = this.w + _loc5_.layerX;
                  }
                  else
                  {
                     _loc7_.x = _loc5_.layerX;
                  }
                  _loc7_.y = _loc5_.layerY;
                  _loc7_.xDiv = _loc5_.layerXDiv;
                  _loc7_.yDiv = _loc5_.layerYDiv;
                  _loc7_.yCenter = _loc5_.layerYCenter;
                  _loc7_.xEnd = _loc5_.layerXEnd;
                  _loc7_.xOffset = _loc5_.layerXOffset;
                  _loc7_.xRepeatNo = _loc5_.layerXRepeatNo;
                  _loc7_.ss = _loc5_.ss;
                  _loc7_.ssy = _loc5_.ssy;
                  _loc7_.w = _loc5_.sx;
                  _loc7_.h = _loc5_.sy;
               }
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      private function AssignCapToLayer() : void
      {
         // method body index: 662 method index: 667
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Bg_workspace = null;
         var _loc5_:Bg_workspaceCap = null;
         var _loc6_:Bg_layer = null;
         _loc3_ = 0;
         while(_loc3_ < this.layer.length)
         {
            _loc6_ = this.layer[_loc3_] as Bg_layer;
            _loc6_.cap = null;
            _loc3_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.workspace.length)
         {
            _loc4_ = this.workspace[_loc1_] as Bg_workspace;
            _loc2_ = 0;
            while(_loc2_ < _loc4_.cap.length)
            {
               _loc5_ = _loc4_.cap[_loc2_] as Bg_workspaceCap;
               _loc3_ = 0;
               while(_loc3_ < this.layer.length)
               {
                  _loc6_ = this.layer[_loc3_] as Bg_layer;
                  if(!(_loc6_.cap != null || _loc6_.id == null))
                  {
                     if(_loc6_.id == _loc5_.layerId)
                     {
                        _loc6_.cap = _loc5_;
                     }
                  }
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function AllLayersReady() : Boolean
      {
         // method body index: 663 method index: 668
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Bg_workspace = null;
         var _loc5_:Bg_workspaceCap = null;
         var _loc6_:Bg_layer = null;
         var _loc7_:Boolean = false;
         _loc1_ = 0;
         loop0:
         while(_loc1_ < this.workspace.length)
         {
            _loc4_ = this.workspace[_loc1_] as Bg_workspace;
            _loc2_ = 0;
            while(true)
            {
               if(_loc2_ >= _loc4_.cap.length)
               {
                  _loc1_++;
                  continue loop0;
               }
               _loc5_ = _loc4_.cap[_loc2_] as Bg_workspaceCap;
               if(_loc5_.bitmap == null)
               {
                  break;
               }
               _loc2_++;
            }
            trace("bg layer.id " + _loc5_.layerId + " not ready.");
            return false;
         }
         return true;
      }
      
      public function GenLayers() : Boolean
      {
         // method body index: 664 method index: 669
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Bg_workspace = null;
         var _loc5_:Bg_workspaceCap = null;
         var _loc6_:Bg_layer = null;
         var _loc8_:Matrix = null;
         var _loc9_:Rectangle = null;
         var _loc10_:BitmapData = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc7_:Boolean = false;
         this.AssignCapToLayer();
         this.CreateUnfinishedLayerFromCap();
         _loc1_ = 0;
         while(_loc1_ < this.workspace.length)
         {
            _loc4_ = this.workspace[_loc1_] as Bg_workspace;
            _loc7_ = false;
            _loc2_ = 0;
            while(_loc2_ < _loc4_.cap.length)
            {
               _loc5_ = _loc4_.cap[_loc2_] as Bg_workspaceCap;
               if(_loc5_.bitmap == null)
               {
                  _loc7_ = true;
               }
               if(_loc7_)
               {
                  break;
               }
               _loc2_++;
            }
            if(_loc7_)
            {
               if(_loc4_.bm == null)
               {
                  _loc4_.RegenBm();
               }
               if(_loc4_.bm == null)
               {
                  return false;
               }
               if(_loc4_.bm != null)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc4_.cap.length)
                  {
                     _loc5_ = _loc4_.cap[_loc2_] as Bg_workspaceCap;
                     if(_loc5_.bitmap == null)
                     {
                        _loc8_ = new Matrix();
                        _loc8_.translate(-_loc5_.x,-_loc5_.y);
                        _loc11_ = (_loc5_.sx / G.bg_r + (G.bg_r > 2.1 ? G.bg_r : 0)) / _loc5_.sx;
                        _loc12_ = (_loc5_.sy / G.bg_r + (G.bg_r > 2.1 ? G.bg_r : 0)) / _loc5_.sy;
                        _loc8_.scale(_loc11_,_loc12_);
                        _loc9_ = new Rectangle(0,0,Math.ceil(_loc5_.sx * _loc11_),Math.ceil(_loc5_.sy * _loc12_));
                        _loc10_ = new BitmapData(Math.ceil(_loc5_.sx * _loc11_),Math.ceil(_loc5_.sy * _loc12_),_loc5_.trans,_loc5_.trans ? 0 : 16711680);
                        _loc10_.draw(_loc4_.bm,_loc8_,null,null,_loc9_,false);
                        _loc5_.bitmap = _loc10_;
                     }
                     _loc2_++;
                  }
                  _loc4_.bm = null;
               }
            }
            _loc1_++;
         }
         return true;
      }
      
      public function GenObjBg(param1:World) : Boolean
      {
         // method body index: 665 method index: 670
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Bg_workspace = null;
         var _loc6_:Bg_workspaceCap = null;
         var _loc7_:Bg_layer = null;
         var _loc9_:ObjBg = null;
         if(!this.GenLayers())
         {
            return false;
         }
         var _loc8_:Boolean = false;
         this.AssignCapToLayer();
         this.CreateUnfinishedLayerFromCap();
         _loc2_ = 0;
         while(_loc2_ < this.workspace.length)
         {
            _loc5_ = this.workspace[_loc2_] as Bg_workspace;
            _loc3_ = 0;
            while(_loc3_ < _loc5_.cap.length)
            {
               _loc6_ = _loc5_.cap[_loc3_] as Bg_workspaceCap;
               _loc4_ = 0;
               while(_loc4_ < this.layer.length)
               {
                  _loc7_ = this.layer[_loc4_] as Bg_layer;
                  if(_loc7_.id != null)
                  {
                     if(_loc7_.id == _loc6_.layerId && _loc7_.z > 0)
                     {
                        _loc9_ = new ObjBg(null,param1,_loc7_.cap.bitmap);
                        _loc9_.ix = _loc9_.x = _loc7_.x * 2;
                        _loc9_.iy = _loc9_.y = _loc7_.y * 2;
                        _loc9_.iz = _loc9_.z = _loc7_.z * 2;
                        param1.objZ.push(_loc9_);
                        _loc9_.inObjZ = true;
                     }
                  }
                  _loc4_++;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function GenRealObjBg(param1:World) : Boolean
      {
         // method body index: 666 method index: 671
         var _loc2_:int = 0;
         var _loc3_:Bg_layer = null;
         _loc2_ = 0;
         while(_loc2_ < this.layer.length)
         {
            _loc3_ = this.layer[_loc2_] as Bg_layer;
            if(!(_loc3_.id == null || _loc3_.z <= 0))
            {
               if(_loc3_.isItem)
               {
                  tempOI = param1.CreateObjI(_loc3_.id,-1,-1,_loc3_.x * 2,_loc3_.y * 2,_loc3_.z * 2,_loc3_.yCenter,"");
                  tempOI.bt_team = _loc3_.xDiv;
                  if(tempOI.bt_team >= 0)
                  {
                     tempOI.team = World.bt_team[tempOI.bt_team];
                  }
               }
            }
            _loc2_++;
         }
         return true;
      }
      
      public function ReallocateLayersToGroup() : void
      {
         // method body index: 667 method index: 672
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Bg_layerGroup = null;
         var _loc5_:Bg_layer = null;
         _loc1_ = 0;
         while(_loc1_ < this.group.length)
         {
            _loc4_ = this.group[_loc1_] as Bg_layerGroup;
            _loc4_.layer = [];
            if(_loc4_.id == "0")
            {
               _loc4_.x = 0;
               _loc4_.y = 0;
               _loc4_.w = this.w;
               _loc4_.h = this.h;
            }
            _loc1_++;
         }
         _loc3_ = 0;
         while(_loc3_ < this.layer.length)
         {
            _loc5_ = this.layer[_loc3_] as Bg_layer;
            if(_loc5_.id != null)
            {
               _loc1_ = 0;
               while(_loc1_ < this.group.length)
               {
                  _loc4_ = this.group[_loc1_] as Bg_layerGroup;
                  if(_loc4_.id == _loc5_.groupId)
                  {
                     _loc4_.layer.push(_loc5_);
                  }
                  _loc1_++;
               }
            }
            _loc3_++;
         }
      }
      
      public function GenObs() : void
      {
         // method body index: 668 method index: 673
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Bg_obsEdit = null;
         var _loc6_:Bg_obs = null;
         var _loc7_:int = 0;
         var _loc1_:Bg = this;
         if(this.id.length > 2 && this.id.substr(0,2) == "\\\\")
         {
            if(Global.bg[this.id.substr(2,this.id.length - 2)] != null)
            {
               _loc1_ = Global.bg[this.id.substr(2,this.id.length - 2)];
            }
         }
         this.botY2 = this.botY * 2;
         this.topY2 = this.topY * 2;
         this.w2 = this.w * 2;
         this.obs = new Array();
         this.obsCam = new Array();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.obsEdit.length)
         {
            _loc5_ = _loc1_.obsEdit[_loc2_] as Bg_obsEdit;
            if(!_loc5_.forCamera)
            {
               if(_loc5_.xRepeatNo == 0)
               {
                  if(_loc5_.xDiv == 0)
                  {
                     _loc6_ = new Bg_obs();
                     _loc6_.SetAttributes(_loc5_,0,this.group);
                     this.obs.push(_loc6_);
                  }
                  else
                  {
                     _loc3_ = _loc5_.bx1;
                     while(_loc3_ < this.w - _loc5_.xEnd)
                     {
                        _loc7_ = _loc3_ - _loc5_.bx1;
                        _loc6_ = new Bg_obs();
                        _loc6_.SetAttributes(_loc5_,_loc7_,this.group);
                        this.obs.push(_loc6_);
                        _loc3_ += _loc5_.xDiv;
                     }
                  }
               }
               else
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc5_.xRepeatNo)
                  {
                     _loc7_ = _loc3_ * _loc5_.xDiv;
                     _loc6_ = new Bg_obs();
                     _loc6_.SetAttributes(_loc5_,_loc7_,this.group);
                     this.obs.push(_loc6_);
                     _loc3_++;
                  }
               }
            }
            else if(_loc5_.xDiv == 0)
            {
               _loc6_ = new Bg_obs();
               _loc6_.SetAttributes(_loc5_,0,this.group);
               this.obsCam.push(_loc6_);
            }
            _loc2_++;
         }
         if(this.obs.length > 1)
         {
            Global.ObsSortOnXDesc(this.obs,0,this.obs.length - 1);
         }
         if(this.obsCam.length > 1)
         {
            Global.ObsSortOnXDesc(this.obsCam,0,this.obsCam.length - 1);
         }
      }
      
      public function CleanCache() : void
      {
         // method body index: 669 method index: 674
         this.k = 0;
         while(this.k < this.group.length)
         {
            this.g = this.group[this.k] as Bg_layerGroup;
            this.layerLen = this.g.layer.length;
            this.i = 0;
            while(this.i < this.layerLen)
            {
               this.l = this.g.layer[this.i] as Bg_layer;
               if(this.l.cap != null)
               {
                  this.l.cap.bitmap = null;
                  this.l.cap.bitmapH = null;
               }
               this.l.itemObj = null;
               ++this.i;
            }
            ++this.k;
         }
      }
   }
}

