package Game
{
   import Data.*;
   import flash.display.*;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.text.*;
   
   public class ObjI extends Obj
   {
      
      private static var loading:Boolean;
      
      private static var refF:Frame;
      
      private static var refI:int;
      
      public static var bm_shadow:Bitmap;
      
      private static var bmX:int;
      
      private static var bmY:int;
      
      public static var bm_hpbars:Bitmap;
      
      private static var tempf:Number;
      
      private static var tempf2:Number;
      
      private static var newObjI:ObjI;
      
      private static var lp:LP;
      
      private static var tempi:int;
      
      // method body index: 1584 method index: 1946
      private static var matrix:Matrix = // method body index: 1584 method index: 1946
      new Matrix();
      
      private static var matrixH:Matrix = // method body index: 1584 method index: 1946
      new Matrix();
      
      private static var matrix_2:Matrix = // method body index: 1584 method index: 1946
      new Matrix();
      
      private static var drawX:int = // method body index: 1584 method index: 1946
      0;
      
      private static var drawZ:int = // method body index: 1584 method index: 1946
      0;
      
      private static var tempRect:Rectangle = // method body index: 1584 method index: 1946
      new Rectangle();
      
      private static var tgx:int = // method body index: 1584 method index: 1946
      0;
      
      private static var tgz:int = // method body index: 1584 method index: 1946
      0;
      
      private var rp:RenderedPic = null;
      
      private var refLoading:Boolean = false;
      
      private var nextAgi:int;
      
      private var nextAti:int;
      
      private var nextAi:int;
      
      public var blend:String = null;
      
      public var scale:Number = 1;
      
      public var dura:int = 0;
      
      public var duraFull:int = 0;
      
      public var dura0:int = 0;
      
      public var duraD:int = 0;
      
      public var lifeTime:int = 0;
      
      public var MLifeTime:int = 0;
      
      public var repelVx:Number = 0;
      
      public var attachO:Obj = null;
      
      public var attachO2:Obj = null;
      
      public var attachx:int = 0;
      
      public var attachy:int = 0;
      
      public var attachz:int = 0;
      
      public var attachOf:int = 0;
      
      public var attachf:int = 0;
      
      public var attachor:int = 0;
      
      public var vz0:Number;
      
      public var repair:int = 0;
      
      private var rPA:Array;
      
      private var rPAH:Array;
      
      private var di:int;
      
      private var standedO:Obj;
      
      private var ri:int;
      
      private var aFunc:Function;
      
      private var body:Body;
      
      private var creI:int;
      
      private var cre:Pt;
      
      private var newAb:Box;
      
      private var newB:Body;
      
      private var pi:int;
      
      private var pj:int;
      
      private var piece:Piece;
      
      private var newObj:ObjE;
      
      private var dir:Number = -1;
      
      private var px:Number;
      
      private var attachBody:Body;
      
      private var zz:int;
      
      private var aOwnerH:ObjH;
      
      private var bvx:Number = 0;
      
      private var bvz:Number = 0;
      
      private var funcs:Array = // method body index: 1585 method index: 1947
      new Array();
      
      public function ObjI(param1:String, param2:World, param3:Spt, param4:String = "com", param5:int = -1, param6:int = -1, param7:int = -1)
      {
         // method body index: 1585 method index: 1947
         super(param1,param2,param3,param4,param5,param6,param7);
         shadowR = spt.shadowR;
         if(spt.renderedPic["0"] == null)
         {
            spt.renderedPic["0"] = [];
         }
         this.rPA = spt.renderedPic["0"];
         if(spt.renderedPicH["0"] == null)
         {
            spt.renderedPicH["0"] = [];
         }
         this.rPAH = spt.renderedPicH["0"];
      }
      
      public function setAGProperties() : void
      {
         // method body index: 1586 method index: 1948
         sfxHurt = ag.ite_sfx1;
         sfxGuard = ag.ite_sfx1;
         sfxBreak = ag.ite_sfx2;
         weight = ag.ite_weight;
         ite_type = ag.type;
         standable = ag.ite_standable;
         reboundable = ag.ite_reboundable;
         landBreak = ag.ite_landBreak;
         blastBreak = ag.ite_blastBreak;
         hitable = ag.ite_hitable;
         obstacle = ag.ite_obstacle;
         if(ag.ite_screen)
         {
            this.blend = "screen";
         }
         else
         {
            this.blend = null;
         }
         this.dura = ag.ite_dura;
         this.dura0 = ag.ite_dura;
         this.duraFull = ag.ite_dura;
         this.duraD = ag.ite_duraD;
         this.lifeTime = ag.ite_lifeTime;
         this.MLifeTime = this.lifeTime;
         ite_gr = ag.ite_gr;
         ite_vo = ag.ite_vo;
         ite_lo = ag.ite_lo;
         this.AssignFunc();
      }
      
      public function MakeDustNow() : void
      {
         // method body index: 1587 method index: 1949
         world.AddObjT(World.dustF,x,z + 2,landY,0,1,World.dustBlend,World.dustZ);
      }
      
      final override public function DrawCombinedOnStage() : void
      {
         // method body index: 1588 method index: 1950
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX)
            {
               return;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX)
         {
            return;
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(invC >= 0 || World.dig6 < 3)
         {
            if(World.skipEff == 0 || World.di % 2 == World.drawdig2)
            {
               if(inObj && ite_type < C._itemType_flag)
               {
                  if(hdr == null && standOn == null)
                  {
                     if(ite_type != C._itemType_blast)
                     {
                        if(G.bm_i < G.bm_len)
                        {
                           bm_shadow = G.bm[G.bm_i] as Bitmap;
                           bm_shadow.visible = true;
                           bm_shadow.bitmapData = Global.shadowBm;
                           bm_shadow.rotation = 0;
                           bm_shadow.x = (drawX - halfShadowWidth * 2 * shadowR) * wScale;
                           bm_shadow.y = (drawZ - halfShadowHeight * 2 + landY) * wScale;
                           bm_shadow.scaleX = wScale * 2 * shadowR;
                           bm_shadow.scaleY = wScale * 2;
                           bm_shadow = null;
                           ++G.bm_i;
                        }
                     }
                     else if(G.bm_i < G.bm_len)
                     {
                        bm_shadow = G.bm[G.bm_i] as Bitmap;
                        bm_shadow.visible = true;
                        bm_shadow.bitmapData = Global.shadowBm;
                        bm_shadow.rotation = 0;
                        bm_shadow.x = (drawX - halfShadowWidth * 2) * wScale;
                        bm_shadow.y = (drawZ - halfShadowHeight * 2 + landY) * wScale;
                        bm_shadow.scaleX = wScale * 2;
                        bm_shadow.scaleY = wScale * 2;
                        bm_shadow = null;
                        ++G.bm_i;
                     }
                  }
               }
            }
            if(!(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY))
            {
               loading = false;
               this.rp = null;
               if(f == null)
               {
                  return;
               }
               if(f.ref == null)
               {
                  if(this.rPA[fi] == null)
                  {
                     spt.RenderFrameRootXYonly("0",fi,true,f.r);
                  }
                  if(this.rPA != null && fi < this.rPA.length && this.rPA[fi] != null)
                  {
                     this.rp = this.rPA[fi] as RenderedPic;
                     matrix.identity();
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                     if(o != 0)
                     {
                        matrix.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix.scale(-1 / f.r * this.scale,1 / f.r * this.scale);
                     }
                     else
                     {
                        matrix.scale(1 / f.r * this.scale,1 / f.r * this.scale);
                     }
                     matrix.translate(drawX,drawZ + y);
                     matrix.scale(world.scale,world.scale);
                     spt.DrawCombinedFrame("0",fi,true,f.r,matrix,this.blend);
                  }
               }
               if(f.ref != null)
               {
                  refF = f.ref;
                  refI = refF.index;
                  this.refLoading = false;
                  if(this.rPA[refI] == null)
                  {
                     spt.RenderFrameRootXYonly("0",refI,true,f.r);
                  }
                  if(this.rPA != null && refI < this.rPA.length && this.rPA[refI] != null && !this.refLoading)
                  {
                     this.rp = this.rPA[refI] as RenderedPic;
                     matrix = new Matrix();
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                     if(f.lp1 != null)
                     {
                        lp = f.lp1;
                        matrix.scale(lp.xScale,lp.yScale);
                        matrix.rotate(lp.rotation * C.pi_180);
                        matrix.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                     }
                     else if(o != 0)
                     {
                        matrix.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix.scale(-1 / refF.r,1 / refF.r);
                     }
                     else
                     {
                        matrix.scale(1 / refF.r,1 / refF.r);
                     }
                     matrix.translate(drawX,drawZ + y);
                     matrix.scale(world.scale,world.scale);
                     spt.DrawCombinedFrame("0",refI,true,refF.r,matrix,this.blend);
                  }
               }
               if(ite_type > C._itemType_castle && ite_type != C._itemType_gate && ite_type != C._itemType_fence || ite_type == C._itemType_castle && bt_team != -1)
               {
                  if(ite_type == C._itemType_castle)
                  {
                     bmX = (x - world.sclX + (facing == 0 ? -330 : 330)) * wScale - G.hp_bars_w / 2 * 1.75;
                     bmY = (drawZ + 410 + landY) * wScale;
                     tempf2 = 2;
                  }
                  else
                  {
                     bmX = (x - world.sclX) * wScale - G.hp_bars_w / 2 * 1.5;
                     if(ite_type == C._itemType_mine)
                     {
                        bmY = (drawZ + 80 + landY) * wScale;
                     }
                     else
                     {
                        bmY = (drawZ + 96 + landY) * wScale;
                     }
                     tempf2 = 1.5;
                  }
                  if(world.clock > World.bt_earn_time && world.clock % World.bt_earn_time < 50 && bt_team >= 0 && (bt_team > 0 || !Global.player_fix_money))
                  {
                     if(ite_type == C._itemType_mine)
                     {
                        if(G.bm_i < G.bm_len)
                        {
                           bm_shadow = G.bm[G.bm_i] as Bitmap;
                           bm_shadow.visible = true;
                           bm_shadow.bitmapData = G.earn_bmps[World.bt_mine_earn + bt_team * 10] as BitmapData;
                           bm_shadow.rotation = 0;
                           bm_shadow.x = drawX * wScale - bm_shadow.bitmapData.width / 2;
                           bm_shadow.y = (drawZ - 200) * wScale - world.clock % World.bt_earn_time;
                           bm_shadow.scaleX = 1;
                           bm_shadow.scaleY = 1;
                           bm_shadow = null;
                           ++G.bm_i;
                        }
                     }
                     else if(ite_type == C._itemType_castle)
                     {
                        if(G.bm_i < G.bm_len)
                        {
                           bm_shadow = G.bm[G.bm_i] as Bitmap;
                           bm_shadow.visible = true;
                           bm_shadow.bitmapData = G.earn_bmps[World.bt_castle_earn + bt_team * 10] as BitmapData;
                           bm_shadow.rotation = 0;
                           bm_shadow.x = (drawX + (facing == 0 ? -330 : 330)) * wScale - bm_shadow.bitmapData.width / 2;
                           bm_shadow.y = (drawZ - 200) * wScale - world.clock % World.bt_earn_time;
                           bm_shadow.scaleX = 1;
                           bm_shadow.scaleY = 1;
                           bm_shadow = null;
                           ++G.bm_i;
                        }
                     }
                  }
                  if(G.hp_bars_bmps != null)
                  {
                     matrix_2.identity();
                     matrix_2.scale(tempf2,1.5);
                     matrix_2.translate(bmX,bmY);
                     if(G.bm_i < G.bm_len)
                     {
                        bm_hpbars = G.bm[G.bm_i] as Bitmap;
                        bm_hpbars.visible = true;
                        bm_hpbars.bitmapData = G.hp_bars_bmps[10] as BitmapData;
                        bm_hpbars.transform.matrix = matrix_2;
                        bm_hpbars.blendMode = BlendMode.NORMAL;
                        bm_hpbars.smoothing = true;
                        bm_hpbars = null;
                        ++G.bm_i;
                     }
                     if(G.bm_i < G.bm_len && this.dura > 0)
                     {
                        if(this.dura <= this.dura0)
                        {
                           matrix_2.identity();
                           matrix_2.scale(this.dura / this.dura0 * tempf2,1.5);
                           matrix_2.translate(bmX,bmY);
                           bm_hpbars = G.bm[G.bm_i] as Bitmap;
                           bm_hpbars.visible = true;
                           bm_hpbars.bitmapData = G.hp_bars_bmps[0] as BitmapData;
                           bm_hpbars.transform.matrix = matrix_2;
                           bm_hpbars.blendMode = BlendMode.NORMAL;
                           bm_hpbars.smoothing = true;
                           bm_hpbars = null;
                           ++G.bm_i;
                        }
                        else
                        {
                           matrix_2.identity();
                           matrix_2.scale(tempf2,1.5);
                           matrix_2.translate(bmX,bmY);
                           bm_hpbars = G.bm[G.bm_i] as Bitmap;
                           bm_hpbars.visible = true;
                           bm_hpbars.bitmapData = G.hp_bars_bmps[this.dura <= this.dura0 * 2 ? 0 : (this.dura <= this.dura0 * 3 ? 5 : (this.dura <= this.dura0 * 4 ? 6 : 7))] as BitmapData;
                           bm_hpbars.transform.matrix = matrix_2;
                           bm_hpbars.blendMode = BlendMode.NORMAL;
                           bm_hpbars.smoothing = true;
                           bm_hpbars = null;
                           ++G.bm_i;
                           matrix_2.identity();
                           tempf = (this.dura - Math.floor(this.dura / this.dura0) * this.dura0) / this.dura0 * tempf2;
                           matrix_2.scale(tempf == 0 ? tempf2 : tempf,1.5);
                           matrix_2.translate(bmX,bmY);
                           bm_hpbars = G.bm[G.bm_i] as Bitmap;
                           bm_hpbars.visible = true;
                           bm_hpbars.bitmapData = G.hp_bars_bmps[this.dura <= this.dura0 * 2 ? 5 : (this.dura <= this.dura0 * 3 ? 6 : (this.dura <= this.dura0 * 4 ? 7 : 8))] as BitmapData;
                           bm_hpbars.transform.matrix = matrix_2;
                           bm_hpbars.blendMode = BlendMode.NORMAL;
                           bm_hpbars.smoothing = true;
                           bm_hpbars = null;
                           ++G.bm_i;
                        }
                     }
                  }
               }
            }
         }
      }
      
      override public function Draw(param1:BitmapData) : void
      {
         // method body index: 1589 method index: 1951
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX)
            {
               return;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX)
         {
            return;
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(invC >= 0 || World.dig6 < 3)
         {
            if(World.skipEff == 0 || World.di % 2 == World.drawdig2)
            {
               if(inObj && ite_type < C._itemType_flag)
               {
                  if(hdr == null && standOn == null)
                  {
                     if(ite_type != C._itemType_blast)
                     {
                        Global.DrawPictureBm(param1,Global.shadowBm,drawX / 2 / shadowR - halfShadowWidth,drawZ / 2 - halfShadowHeight + landY / 2,null,wScale * 2 * shadowR,wScale * 2);
                     }
                     else
                     {
                        Global.DrawPictureBm(param1,Global.shadowBmB,drawX / 2 - halfShadowWidth,drawZ / 2 - halfShadowHeight + landY / 2,null,wScale * 2,wScale * 2);
                     }
                  }
               }
            }
            if(!(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY))
            {
               loading = false;
               this.rp = null;
               if(f == null)
               {
                  return;
               }
               if(f.ref == null)
               {
                  if(f.rendered["0"] == undefined)
                  {
                     loading = spt.RenderFrame("0",fi,true,f.r);
                     if(!loading)
                     {
                        f.rendered["0"] = true;
                     }
                  }
                  if(this.rPA != null && fi < this.rPA.length && this.rPA[fi] != null && !loading)
                  {
                     this.rp = this.rPA[fi] as RenderedPic;
                     matrix.identity();
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                     if(o != 0)
                     {
                        matrix.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix.scale(-1 / f.r * this.scale,1 / f.r * this.scale);
                     }
                     else
                     {
                        matrix.scale(1 / f.r * this.scale,1 / f.r * this.scale);
                     }
                     matrix.translate(drawX,drawZ + y);
                     matrix.scale(world.scale,world.scale);
                  }
                  else
                  {
                     f.rendered["0"] = undefined;
                  }
               }
               if(f.ref != null)
               {
                  refF = f.ref;
                  refI = refF.index;
                  this.refLoading = false;
                  if(refF.rendered["0"] == undefined)
                  {
                     this.refLoading = spt.RenderFrame("0",refI,true,f.r);
                     if(!this.refLoading)
                     {
                        refF.rendered["0"] = true;
                     }
                  }
                  if(this.rPA != null && refI < this.rPA.length && this.rPA[refI] != null && !this.refLoading)
                  {
                     this.rp = this.rPA[refI] as RenderedPic;
                     matrix.identity();
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                     if(f.lp1 != null)
                     {
                        lp = f.lp1;
                        matrix.scale(lp.xScale,lp.yScale);
                        matrix.rotate(lp.rotation * C.pi_180);
                        matrix.translate(lp.dpx * refF.r,lp.dpy * refF.r);
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                     }
                     else if(o != 0)
                     {
                        matrix.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix.scale(-1 / refF.r,1 / refF.r);
                     }
                     else
                     {
                        matrix.scale(1 / refF.r,1 / refF.r);
                     }
                     matrix.translate(drawX,drawZ + y);
                     matrix.scale(world.scale,world.scale);
                  }
               }
               if(this.rp != null)
               {
                  param1.draw(this.rp.bitmap,matrix,null,this.blend,null,false);
               }
               if(ite_type >= C._itemType_castle)
               {
                  if(this.dura0 > 0)
                  {
                     if(world.clock > World.bt_earn_time && world.clock % World.bt_earn_time < 50 && bt_team >= 0 && (bt_team > 0 || !Global.player_fix_money))
                     {
                        if(ite_type == C._itemType_mine)
                        {
                           Global.DrawText(param1,drawX * wScale - 35,(drawZ - 200) * wScale - world.clock % World.bt_earn_time,70,35,"+$" + World.bt_mine_earn * World.bt_battle_scale,"c","c",16777215,20,0,0,0,true);
                        }
                        else if(ite_type == C._itemType_castle)
                        {
                           Global.DrawText(param1,(drawX + (facing == 0 ? -330 : 330)) * wScale - 35,(drawZ - 50) * wScale - world.clock % World.bt_earn_time,70,35,"+$" + World.bt_castle_earn * World.bt_battle_scale,"c","c",16777215,20,0,0,0,true);
                        }
                     }
                     if(ite_type == C._itemType_castle)
                     {
                        tempRect.x = Math.floor((drawX + (facing == 0 ? -330 : 330)) * wScale - 50);
                        tempRect.y = Math.floor((drawZ + landY + 420) * wScale);
                     }
                     else
                     {
                        tempRect.x = Math.floor(drawX * wScale - 50);
                        tempRect.y = Math.floor((drawZ + landY + 90) * wScale);
                     }
                     if(this.dura <= this.dura0)
                     {
                        tempRect.width = 100;
                        tempRect.height = 4;
                        param1.fillRect(tempRect,3866624);
                        tempRect.width = 100 * this.dura / this.dura0;
                        tempRect.height = 4;
                        param1.fillRect(tempRect,16711680);
                        ++tempRect.y;
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16739179);
                     }
                     else if(this.dura <= this.dura0 * 2)
                     {
                        tempRect.width = 100;
                        tempRect.height = 4;
                        param1.fillRect(tempRect,16711680);
                        ++tempRect.y;
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16739179);
                        --tempRect.y;
                        tempRect.width = 100 * (this.dura - this.dura0) / this.dura0;
                        tempRect.height = 4;
                        param1.fillRect(tempRect,16711935);
                        ++tempRect.y;
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16744703);
                     }
                     else
                     {
                        tempRect.width = 100;
                        tempRect.height = 4;
                        param1.fillRect(tempRect,16711935);
                        ++tempRect.y;
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16739179);
                        --tempRect.y;
                        tempRect.width = 100 * (this.dura - this.dura0 * 2) / this.dura0;
                        tempRect.height = 4;
                        param1.fillRect(tempRect,7340026);
                        ++tempRect.y;
                        tempRect.height = 1;
                        param1.fillRect(tempRect,12058620);
                     }
                  }
               }
            }
         }
      }
      
      override public function DrawH(param1:BitmapData) : void
      {
         // method body index: 1590 method index: 1952
         wScale = world.scale;
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || x + f.dbx2 < world.sclX)
            {
               return;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || x - f.dbx1 < world.sclX)
         {
            return;
         }
         if(stun > 0)
         {
            drawX += world.stunDx;
         }
         if(invC >= 0 || World.dig6 < 3)
         {
            if(World.skipEff == 0 || World.di % 2 == World.drawdig2)
            {
               if(inObj && ite_type < C._itemType_flag)
               {
                  if(hdr == null && standOn == null)
                  {
                     if(ite_type != C._itemType_blast)
                     {
                        Global.DrawPictureBm(param1,Global.shadowBmH,(drawX / 2 / shadowR - halfShadowWidth) / 2,(drawZ / 2 - halfShadowHeight + landY / 2) / 2,null,wScale * 2 * shadowR,wScale * 2);
                     }
                     else
                     {
                        Global.DrawPictureBm(param1,Global.shadowBmBH,(drawX / 2 - halfShadowWidth) / 2,(drawZ / 2 - halfShadowHeight + landY / 2) / 2,null,wScale * 2,wScale * 2);
                     }
                  }
               }
            }
            if(!(z + y + f.dby1 > world.sclY2 || z + y + f.dby2 < world.sclY))
            {
               loading = false;
               this.rp = null;
               if(f == null)
               {
                  return;
               }
               if(f.ref == null)
               {
                  if(f.rendered["0"] == undefined)
                  {
                     loading = spt.RenderFrame("0",fi,true,f.r);
                     if(!loading)
                     {
                        f.rendered["0"] = true;
                     }
                  }
                  if(this.rPA != null && fi < this.rPA.length && this.rPA[fi] != null && !loading)
                  {
                     if(this.rPAH[fi] == null)
                     {
                        this.rPAH[fi] = new RenderedPic();
                        (this.rPAH[fi] as RenderedPic).rootX = (this.rPA[fi] as RenderedPic).rootX / 2;
                        (this.rPAH[fi] as RenderedPic).rootY = (this.rPA[fi] as RenderedPic).rootY / 2;
                        (this.rPAH[fi] as RenderedPic).bitmap = new BitmapData(Math.ceil((this.rPA[fi] as RenderedPic).bitmap.width / 2),Math.ceil((this.rPA[fi] as RenderedPic).bitmap.height / 2),true,0);
                        matrixH.identity();
                        matrixH.scale(0.5,0.5);
                        (this.rPAH[fi] as RenderedPic).bitmap.draw((this.rPA[fi] as RenderedPic).bitmap,matrixH,null,null,null,true);
                     }
                     this.rp = this.rPAH[fi] as RenderedPic;
                     matrix.identity();
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                     if(o != 0)
                     {
                        matrix.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix.scale(-1 / f.r * this.scale,1 / f.r * this.scale);
                     }
                     else
                     {
                        matrix.scale(1 / f.r * this.scale,1 / f.r * this.scale);
                     }
                     matrix.translate(drawX / 2,(drawZ + y) / 2);
                     matrix.scale(world.scale,world.scale);
                  }
                  else
                  {
                     f.rendered["0"] = undefined;
                  }
               }
               if(f.ref != null)
               {
                  refF = f.ref;
                  refI = refF.index;
                  this.refLoading = false;
                  if(refF.rendered["0"] == undefined)
                  {
                     this.refLoading = spt.RenderFrame("0",refI,true,f.r);
                     if(!this.refLoading)
                     {
                        refF.rendered["0"] = true;
                     }
                  }
                  if(this.rPA != null && refI < this.rPA.length && this.rPA[refI] != null && !this.refLoading)
                  {
                     if(this.rPAH[refI] == null)
                     {
                        this.rPAH[refI] = new RenderedPic();
                        (this.rPAH[refI] as RenderedPic).rootX = (this.rPA[refI] as RenderedPic).rootX / 2;
                        (this.rPAH[refI] as RenderedPic).rootY = (this.rPA[refI] as RenderedPic).rootY / 2;
                        (this.rPAH[refI] as RenderedPic).bitmap = new BitmapData(Math.ceil((this.rPA[refI] as RenderedPic).bitmap.width / 2),Math.ceil((this.rPA[refI] as RenderedPic).bitmap.height / 2),true,0);
                        matrixH.identity();
                        matrixH.scale(0.5,0.5);
                        (this.rPAH[refI] as RenderedPic).bitmap.draw((this.rPA[refI] as RenderedPic).bitmap,matrixH,null,null,null,true);
                     }
                     this.rp = this.rPAH[refI] as RenderedPic;
                     matrix.identity();
                     matrix.translate(-this.rp.rootX,-this.rp.rootY);
                     if(f.lp1 != null)
                     {
                        lp = f.lp1;
                        matrix.scale(lp.xScale,lp.yScale);
                        matrix.rotate(lp.rotation * C.pi_180);
                        matrix.translate(lp.dpx * refF.r / 2,lp.dpy * refF.r / 2);
                        if(o != 0)
                        {
                           matrix.rotate(o * C.pi_180);
                        }
                     }
                     else if(o != 0)
                     {
                        matrix.rotate(o * C.pi_180);
                     }
                     if(facing == 1)
                     {
                        matrix.scale(-1 / refF.r,1 / refF.r);
                     }
                     else
                     {
                        matrix.scale(1 / refF.r,1 / refF.r);
                     }
                     matrix.translate(drawX / 2,(drawZ + y) / 2);
                     matrix.scale(world.scale,world.scale);
                  }
               }
               if(this.rp != null)
               {
                  param1.draw(this.rp.bitmap,matrix,null,this.blend,null,false);
               }
               if(ite_type >= C._itemType_castle)
               {
                  if(this.dura0 > 0)
                  {
                     if(world.clock > World.bt_earn_time && world.clock % World.bt_earn_time < 50 && bt_team >= 0 && (bt_team > 0 || !Global.player_fix_money))
                     {
                        if(ite_type == C._itemType_mine)
                        {
                           Global.DrawText(param1,(drawX * wScale - 35) / 2,((drawZ - 200) * wScale - world.clock % World.bt_earn_time) / 2,35,18,"+$" + World.bt_mine_earn * World.bt_battle_scale,"c","c",16777215,10,0,0,0,true);
                        }
                        else if(ite_type == C._itemType_castle)
                        {
                           Global.DrawText(param1,((drawX + (facing == 0 ? -330 : 330)) * wScale - 35) / 2,((drawZ - 50) * wScale - world.clock % World.bt_earn_time) / 2,35,18,"+$" + World.bt_castle_earn * World.bt_battle_scale,"c","c",16777215,10,0,0,0,true);
                        }
                     }
                     if(ite_type == C._itemType_castle)
                     {
                        tempRect.x = Math.floor(((drawX + (facing == 0 ? -330 : 330)) * wScale - 50) / 2);
                        tempRect.y = Math.floor((drawZ + landY + 420) * wScale / 2);
                     }
                     else
                     {
                        tempRect.x = Math.floor((drawX * wScale - 50) / 2);
                        tempRect.y = Math.floor((drawZ + landY + 90) * wScale / 2);
                     }
                     if(this.dura <= this.dura0)
                     {
                        tempRect.width = 50;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,3866624);
                        tempRect.width = 50 * this.dura / this.dura0;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,16711680);
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16739179);
                     }
                     else if(this.dura <= this.dura0 * 2)
                     {
                        tempRect.width = 50;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,16711680);
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16739179);
                        tempRect.width = 50 * (this.dura - this.dura0) / this.dura0;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,16711935);
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16744703);
                     }
                     else
                     {
                        tempRect.width = 50;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,16711935);
                        tempRect.height = 1;
                        param1.fillRect(tempRect,16739179);
                        tempRect.width = 50 * (this.dura - this.dura0 * 2) / this.dura0;
                        tempRect.height = 2;
                        param1.fillRect(tempRect,7340026);
                        tempRect.height = 1;
                        param1.fillRect(tempRect,12058620);
                     }
                  }
               }
            }
         }
      }
      
      private function DrawBoxes(param1:BitmapData) : void
      {
         // method body index: 1591 method index: 1953
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Body = null;
         var _loc10_:Box = null;
         _loc2_ = 0;
         while(_loc2_ < f.body.length)
         {
            _loc9_ = f.body[_loc2_] as Body;
            if(facing == 0)
            {
               _loc3_ = ix + _loc9_.x1;
               _loc4_ = ix + _loc9_.x2;
            }
            else
            {
               _loc3_ = ix - _loc9_.x2;
               _loc4_ = ix - _loc9_.x1;
            }
            _loc5_ = iy + _loc9_.y1;
            _loc6_ = iy + _loc9_.y2;
            _loc7_ = iz + _loc9_.z1;
            _loc8_ = iz + _loc9_.z2;
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc5_ - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc6_ - _loc5_) * wScale,0,3,153,0.5,[255],[0.3]);
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc9_.z1 - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc9_.z2 - _loc9_.z1) * wScale,0,0,153,0.5,[255],[0.2]);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < f.attack.length)
         {
            _loc10_ = f.attack[_loc2_] as Box;
            if(facing == 0)
            {
               _loc3_ = ix + _loc10_.x1;
               _loc4_ = ix + _loc10_.x2;
            }
            else
            {
               _loc3_ = ix - _loc10_.x2;
               _loc4_ = ix - _loc10_.x1;
            }
            _loc5_ = iy + _loc10_.y1;
            _loc6_ = iy + _loc10_.y2;
            _loc7_ = iz + _loc10_.z1;
            _loc8_ = iz + _loc10_.z2;
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc5_ - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc6_ - _loc5_) * wScale,0,3,10027008,0.5,[16711680],[0.3]);
            Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc9_.z1 - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc9_.z2 - _loc9_.z1) * wScale,0,0,10027008,0.5,[16711680],[0.2]);
            _loc2_++;
         }
         if(facing == 0)
         {
            _loc3_ = ix + f.bx1;
            _loc4_ = ix + f.bx2;
         }
         else
         {
            _loc3_ = ix - f.bx2;
            _loc4_ = ix - f.bx1;
         }
         _loc5_ = iy + f.by1;
         _loc6_ = iy + f.by2;
         _loc7_ = iz + f.bz1;
         _loc8_ = iz + f.bz2;
         Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + _loc5_ - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(_loc6_ - _loc5_) * wScale,0,1,16777215,0.5,[0],[0]);
         Global.DrawRoundedRectangle(param1,(_loc3_ - world.sclX) * wScale,(iz + f.bz1 - world.sclY) * wScale,(_loc4_ - _loc3_) * wScale,(f.bz2 - f.bz1) * wScale,0,1,16777215,0.5,[0],[0]);
         Global.DrawRoundedRectangle(param1,(this.b - world.sclX) * wScale,(iz + by1 - world.sclY) * wScale,(bx2 - this.b) * wScale,(by2 - by1) * wScale,0,1,65280,0.5,[0],[0]);
         Global.DrawRoundedRectangle(param1,(this.b - world.sclX) * wScale,(bz1 - world.sclY) * wScale,(bx2 - this.b) * wScale,(bz2 - bz1) * wScale,0,1,65280,0.5,[0],[0]);
      }
      
      override public function Delete() : void
      {
         // method body index: 1592 method index: 1954
         super.Delete();
         if(world != null)
         {
            world.RemoveObjFromObjAndObjZ(this);
         }
         this.ReleaseAll();
      }
      
      private function Physics() : void
      {
         // method body index: 1593 method index: 1955
         if(f.vx != 0 && dur == 0)
         {
            if(facing == 0)
            {
               vx = f.vx;
            }
            else
            {
               vx = -f.vx;
            }
         }
         x += vx;
         z += vz;
         y += vy;
         if(standedBy != null)
         {
            for each(this.standedO in standedBy)
            {
               this.standedO.x += vx;
               this.standedO.z += vz;
               if(vy < 0)
               {
                  this.standedO.y += vy;
               }
            }
         }
         if(y + foot < landY)
         {
            if(ite_gr > 0)
            {
               vy += world.gravity * ite_gr;
            }
         }
         if(landBreak)
         {
            if(y + foot == landY)
            {
               if(vx > 0)
               {
                  if(vx < world.friction)
                  {
                     vx = 0;
                  }
                  else
                  {
                     vx -= world.friction;
                  }
               }
               else if(vx < 0)
               {
                  if(vx > -world.friction)
                  {
                     vx = 0;
                  }
                  else
                  {
                     vx += world.friction;
                  }
               }
               if(vz > 0)
               {
                  if(vz < world.frictionZ)
                  {
                     vz = 0;
                  }
                  else
                  {
                     vz -= world.frictionZ;
                  }
               }
               else if(vz < 0)
               {
                  if(vz > -world.frictionZ)
                  {
                     vz = 0;
                  }
                  else
                  {
                     vz += world.frictionZ;
                  }
               }
            }
            if(y + foot >= landY)
            {
               y = landY - foot;
               if(ite_type != C._itemType_blast)
               {
                  if(ite_type != C._itemType_effect)
                  {
                     if(vy > 0)
                     {
                        if(f.onGround)
                        {
                           vy = 0;
                        }
                        else
                        {
                           landVx = vx;
                        }
                        vx /= 1.5;
                        vz /= 1.5;
                     }
                     o = 0;
                     if(ai != C._ground && ai != C._drop)
                     {
                        if(ite_type != C._itemType_potion)
                        {
                           if(sfxHurt != -1)
                           {
                              world.PlaySfx(sfxHurt,x,y,z,aOwner == null || !aOwner.quiet);
                           }
                           if(!obstacle)
                           {
                              this.dura -= 30;
                           }
                        }
                        this.nextAi = C._drop;
                        this.MakeDustNow();
                     }
                  }
               }
            }
         }
      }
      
      override public function Run() : void
      {
         // method body index: 1594 method index: 1956
         this.nextAgi = agi;
         this.nextAti = ati;
         this.nextAi = -1;
         if(hdr != null)
         {
            if(hdr.ite != this || hdr.deleted)
            {
               hdr = null;
               useAb = false;
               if(aedList.length > 0)
               {
                  aedList = [];
                  aedListT = [];
               }
               aEnd = false;
               aTeam = team = -1;
               aOwner = this;
            }
            else
            {
               brkin = hdr.brkin;
            }
         }
         else
         {
            brkin = 0;
         }
         if(stun > 0 || selfStun > 0)
         {
            if(this.dura == 0 || aEnd)
            {
               if((ag.action[0] as Array)[C._bla_explodeAttack] != null)
               {
                  stun = selfStun = 0;
               }
            }
         }
         if(stun == 0 && selfStun == 0)
         {
            if(ite_type == C._itemType_blast)
            {
               if(ai == C._bla_sky)
               {
                  this.CheckBlastBreakAndExplode();
               }
               if(deleted)
               {
                  return;
               }
               if(hdr == null)
               {
                  this.Physics();
               }
               if(ai == C._bla_sky && y + foot >= landY)
               {
                  if(landBreak)
                  {
                     this.Bla_HitLand();
                  }
                  else
                  {
                     y = landY - foot;
                  }
               }
            }
            else if(ite_type != C._itemType_effect)
            {
               if(hdr == null)
               {
                  this.Physics();
               }
               if(ai != C._throw && ai != C._drop && hdr == null && ite_type < C._itemType_flag)
               {
                  aTeam = team = -1;
               }
               if((ai == C._ground || ai == C._drop) && !obstacle)
               {
                  if(f.body.length > 0)
                  {
                     this.body = f.body[0] as Body;
                     if(!useAb || ab.ref != Global.atk_canBePicked || ab.x1 != this.body.x1)
                     {
                        useAb = true;
                        ab.ref = Global.atk_canBePicked;
                        ab.x1 = this.body.x1;
                        ab.x2 = this.body.x2;
                        ab.y1 = this.body.y1;
                        ab.y2 = this.body.y2;
                        ab.z1 = this.body.z1;
                        ab.z2 = this.body.z2;
                     }
                  }
               }
            }
            else
            {
               x += vx;
               z += vz;
               y += vy;
            }
            if(dur == 0 && f.cre != null)
            {
               this.creI = 0;
               while(this.creI < f.cre.length)
               {
                  this.cre = f.cre[this.creI] as Pt;
                  if(facing == 0)
                  {
                     newObjI = world.AddObjI(this.cre.int1,this.cre.ai,x + this.cre.x,z + this.cre.z,y + this.cre.y,this.cre.facing,team);
                  }
                  else
                  {
                     newObjI = world.AddObjI(this.cre.int1,this.cre.ai,x - this.cre.x,z + this.cre.z,y + this.cre.y,1 - this.cre.facing,team);
                  }
                  if(this.cre.vx != 0)
                  {
                     if(this.cre.facing == facing)
                     {
                        newObjI.vx = this.cre.vx;
                        if(rid == null)
                        {
                           if(vx > 0)
                           {
                              newObjI.vx += vx;
                           }
                        }
                        else if(rid.vx > 0)
                        {
                           newObjI.vx += rid.vx;
                        }
                     }
                     else
                     {
                        newObjI.vx = -this.cre.vx;
                        if(rid == null)
                        {
                           if(vx < 0)
                           {
                              newObjI.vx += vx;
                           }
                        }
                        else if(rid.vx < 0)
                        {
                           newObjI.vx += rid.vx;
                        }
                     }
                     if(this.vz0 < -1)
                     {
                        newObjI.vz = -Math.abs(newObjI.vx) * zDiaDivCre + this.cre.vz;
                        newObjI.vx *= diaDivCre;
                     }
                     else if(this.vz0 > 1)
                     {
                        newObjI.vz = Math.abs(newObjI.vx) * zDiaDivCre + this.cre.vz;
                        newObjI.vx *= diaDivCre;
                     }
                     else
                     {
                        newObjI.vz = this.cre.vz;
                     }
                     newObjI.vz0 = newObjI.vz;
                  }
                  newObjI.vy = this.cre.vy;
                  newObjI.o = this.cre.o;
                  if(newObjI.f.onGround)
                  {
                     if(newObjI.y > landY)
                     {
                        newObjI.y = landY;
                     }
                  }
                  if(this.cre.int2 == 1)
                  {
                     newObjI.aTeam = -1;
                     newObjI.aOwner = newObjI;
                  }
                  else
                  {
                     newObjI.aTeam = team;
                     if(this.aOwner != null)
                     {
                        newObjI.aOwner = this.aOwner;
                     }
                     else
                     {
                        newObjI.aOwner = this;
                     }
                  }
                  if(newObjI.f.body.length > 0 && !newObjI.obstacle)
                  {
                     newObjI.useAb = true;
                     this.newAb = newObjI.ab;
                     this.newAb.ref = newObjI.ag.ite_atk1;
                     this.newB = newObjI.f.body[0] as Body;
                     this.newAb.x1 = this.newB.x1;
                     this.newAb.x2 = this.newB.x2;
                     this.newAb.y1 = this.newB.y1;
                     this.newAb.y2 = this.newB.y2;
                     this.newAb.z1 = this.newB.z1;
                     this.newAb.z2 = this.newB.z2;
                  }
                  ++this.creI;
               }
            }
            if(deleted)
            {
               return;
            }
            this.aFunc = this.funcs[ai] as Function;
            if(this.aFunc != null)
            {
               this.aFunc();
            }
            else
            {
               trace("19541- Function " + ai + " of " + ati + " undefined!");
            }
            if(deleted)
            {
               return;
            }
            if(this.nextAi != -1)
            {
               this.SetA(this.nextAgi,this.nextAti,this.nextAi);
            }
            else
            {
               ++dur;
               if(dur > f.duration)
               {
                  dur = 0;
                  if(!f.last)
                  {
                     ++fi;
                     f = spt.frame[fi] as Frame;
                     if(f == null)
                     {
                        trace("Frame not defined [" + fi + "] in spt " + spt.name + ".  It is possible that you forgot to set last=true at the last frame of the action.");
                     }
                     if(f.sfx > -1)
                     {
                        world.PlaySfx(f.sfx,ix,iy,iz,aOwner == null || !aOwner.quiet);
                     }
                     this.CheckClearAedList();
                  }
               }
            }
         }
         if(aedList.length > 0)
         {
            if(world.clock - aedListT[0] > 30)
            {
               aedList.splice(0,1);
               aedListT.splice(0,1);
               aEnd = false;
            }
         }
         super.Run();
         if(inObj)
         {
            if(standOn == null)
            {
               landY = 0;
            }
            else
            {
               standOn = null;
            }
            standedBy = null;
         }
         this.ResetRepelW();
         if(stun > 0)
         {
            --stun;
         }
         if(selfStun > 0)
         {
            --selfStun;
         }
         if(ite_type != C._itemType_blast)
         {
            if(ite_type != C._itemType_effect)
            {
               if(ai == C._45 || ai == C._90 || ite_type == C._itemType_castle || ite_type == C._itemType_potion)
               {
                  repelable = false;
               }
               else
               {
                  repelable = true;
               }
               if(this.dura <= 0)
               {
                  if(ite_type == C._itemType_gate || ite_type == C._itemType_fence)
                  {
                     invC = 0;
                     this.dura = this.dura0;
                     fi = this.attachf + 2 + bt_team * 2;
                     f = spt.frame[fi] as Frame;
                     dur = 0;
                     world.PlaySfx(G.sfxWoodBreak,x,y,z,true);
                     this.dura = this.dura0;
                     this.CreatePieces();
                     if(this.inObj)
                     {
                        world.RemoveObjFromObj(this);
                     }
                  }
                  else if(ite_type >= C._itemType_castle)
                  {
                     invC = 0;
                     if(ite_type == C._itemType_castle)
                     {
                        if(this.dura0 == 0)
                        {
                           this.dura = 100;
                        }
                        else
                        {
                           this.dura = 100;
                           this.dura0 = 0;
                           ++fi;
                           f = spt.frame[fi] as Frame;
                           world.PlaySfx(G.sfxRockBreak,x,y,z,true);
                           if(facing == 0)
                           {
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x,z + 2,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x - 165,z + 2 + 210,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x - 330,z + 2 + 420,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x - 495,z + 2 + 630,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x - 660,z + 2 + 840,y,facing,team);
                           }
                           else
                           {
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x,z + 2,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x + 165,z + 2 + 210,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x + 330,z + 2 + 420,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x + 495,z + 2 + 630,y,facing,team);
                              world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x + 660,z + 2 + 840,y,facing,team);
                           }
                           if(flagObj != null)
                           {
                              (flagObj as ObjI).dura = 0;
                           }
                        }
                     }
                     else
                     {
                        this.dura = this.dura0 / 2;
                        world.PlaySfx(G.sfxRockBreak,x,y,z,true);
                        world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x,z + 52,y,facing,team);
                        world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x + 200,z + 2,y,facing,team);
                        world.AddObjI_not_inobj(Global.iteHash["fire_explode"] as int,2,x - 200,z + 2,y,facing,team);
                        if(flagObj != null)
                        {
                           if(bt_team == 0)
                           {
                              flagObj.SetA(Global.iteHash["flaga"],C._basic,2);
                           }
                           else if(bt_team == 1)
                           {
                              flagObj.SetA(Global.iteHash["flagb"],C._basic,2);
                           }
                           else if(bt_team == 2)
                           {
                              flagObj.SetA(Global.iteHash["flagc"],C._basic,2);
                           }
                           else if(bt_team == 3)
                           {
                              flagObj.SetA(Global.iteHash["flagd"],C._basic,2);
                           }
                           else
                           {
                              flagObj.SetA(Global.iteHash["flag0"],C._basic,2);
                           }
                        }
                     }
                  }
                  else if(stun == 0 && selfStun == 0)
                  {
                     this.dura = 1;
                     this.CreatePieces();
                     if(hdr != null && hdr.ite == this && !hdr.deleted)
                     {
                        hdr.ite = null;
                        hdr = null;
                     }
                     this.Delete();
                  }
               }
            }
         }
      }
      
      private function CreatePieces() : void
      {
         // method body index: 1595 method index: 1957
         if(ag.piece.length > 0)
         {
            if(sfxBreak != -1)
            {
               world.PlaySfx(sfxBreak,x,y,z,aOwner == null || !aOwner.quiet);
            }
            if(f.body.length > 0)
            {
               if(facing == 0)
               {
                  this.px = x + (f.body[0] as Body).cx;
               }
               else
               {
                  this.px = x - (f.body[0] as Body).cx;
               }
            }
            else
            {
               this.px = x;
            }
            this.pi = 0;
            while(this.pi < ag.piece.length)
            {
               this.piece = ag.piece[this.pi];
               this.pj = 0;
               while(this.pj < this.piece.num)
               {
                  this.newObj = world.AddObjT(this.piece.fi,this.px,z,y,facing,1,null,true);
                  this.newObj.gravitable = true;
                  this.newObj.vy = (Global.r[Global.rp++ % 5000] as Number) * (this.piece.vy1 - this.piece.vy2) + this.piece.vy2;
                  this.newObj.vx = ((Global.r[Global.rp++ % 5000] as Number) * (this.piece.vx2 - this.piece.vx1) + this.piece.vx1) * this.dir;
                  this.newObj.vo = ((Global.r[Global.rp++ % 5000] as Number) * (this.piece.vo2 - this.piece.vo1) + this.piece.vo1) * this.dir;
                  this.newObj.y += this.newObj.vy * 2;
                  this.newObj.x += this.newObj.vx * 8;
                  this.newObj.o += this.newObj.vo * 5;
                  this.newObj.landY = landY;
                  this.dir = -this.dir;
                  ++this.pj;
               }
               ++this.pi;
            }
            world.AddObjT(World.dustF,this.px,z + 2,y,0,1,World.dustBlend,World.dustZ);
         }
      }
      
      private function ResetRepelW() : void
      {
         // method body index: 1596 method index: 1958
         if(f.body != null && f.body[0] != null)
         {
            this.body = f.body[0] as Body;
            shadowR = this.body.x2 * 0.48 / halfShadowWidth;
         }
      }
      
      override public function SetA(param1:int, param2:int, param3:int) : void
      {
         // method body index: 1597 method index: 1959
         super.SetA(param1,param2,param3);
         this.ResetRepelW();
      }
      
      private function A_ground() : void
      {
         // method body index: 1598 method index: 1960
         if(this.lifeTime > 0)
         {
            --this.lifeTime;
            if(this.lifeTime <= 1)
            {
               if(this.lifeTime == 0)
               {
                  this.lifeTime = 1;
               }
               this.Delete();
               return;
            }
            if(this.lifeTime == 60 && !obstacle)
            {
               invC = -60;
            }
         }
         if(y + foot < landY - 100)
         {
            this.nextAi = C._sky;
         }
      }
      
      private function A_drop() : void
      {
         // method body index: 1599 method index: 1961
         if(this.lifeTime > 0)
         {
            --this.lifeTime;
            if(this.lifeTime <= 1)
            {
               if(this.lifeTime == 0)
               {
                  this.lifeTime = 1;
               }
               if(obstacle)
               {
                  this.CreatePieces();
               }
               this.Delete();
               return;
            }
            if(this.lifeTime == 60 && !obstacle)
            {
               invC = -60;
            }
         }
         if(dur == f.duration && f.last)
         {
            this.nextAi = C._ground;
            useAb = false;
            if(aedList.length > 0)
            {
               aedList = [];
               aedListT = [];
            }
            aEnd = false;
            aTeam = team = -1;
            aOwner = this;
         }
      }
      
      private function A_hea_sky() : void
      {
         // method body index: 1600 method index: 1962
         if(ite_type >= C._itemType_flag)
         {
            if(ite_type == C._itemType_flag)
            {
               if(dur == f.duration && f.last)
               {
                  this.nextAi = ai;
               }
               return;
            }
            ++this.repair;
            if(this.repair > 300 && World.dig6 == 0)
            {
               if(this.dura < this.duraFull && this.dura0 > 0 && this.dura > 0)
               {
                  ++this.dura;
                  if(this.repair > 600 && this.dura < this.dura0)
                  {
                     ++this.dura;
                  }
                  if(this.repair > 900 && this.dura < this.dura0 - 1)
                  {
                     this.dura + 2;
                  }
               }
            }
            if(world.clock >= World.bt_earn_time && world.clock % World.bt_earn_time == 0 && this.bt_team >= 0)
            {
               if(ite_type == C._itemType_mine)
               {
                  if(bt_team > 0 || !Global.player_fix_money)
                  {
                     World.bt_money[bt_team] += World.bt_mine_earn * World.bt_battle_scale;
                  }
               }
               else if(ite_type == C._itemType_castle)
               {
                  if(bt_team > 0 || !Global.player_fix_money)
                  {
                     World.bt_money[bt_team] += World.bt_castle_earn * World.bt_battle_scale;
                  }
               }
            }
            if(ite_type == C._itemType_gate || ite_type == C._itemType_fence)
            {
               if(inObj)
               {
                  newObjI = this.attachO as ObjI;
                  if(newObjI.bt_team != bt_team)
                  {
                     this.dura = 0;
                  }
               }
               else
               {
                  newObjI = this.attachO as ObjI;
                  if(newObjI.bt_team >= 0 && (dur > 990 && newObjI.repair > 990 || bt_team != newObjI.bt_team))
                  {
                     bt_team = newObjI.bt_team;
                     aTeam = newObjI.aTeam;
                     team = newObjI.team;
                     world.obj.push(this);
                     this.inObj = true;
                     fi = this.attachf + 2 + bt_team * 2 + 1;
                     f = spt.frame[fi] as Frame;
                     dur = 0;
                     invC = -33;
                  }
               }
               newObjI = null;
               if(invC < 0)
               {
                  ++invC;
               }
            }
         }
         else
         {
            o += ite_vo;
            if(ite_lo != 0)
            {
               if(o > ite_lo)
               {
                  o = ite_lo;
               }
            }
         }
      }
      
      private function A_throw() : void
      {
         // method body index: 1601 method index: 1963
         o += ite_vo;
         if(ite_lo != 0)
         {
            if(o > ite_lo)
            {
               o = ite_lo;
            }
         }
      }
      
      private function A_held() : void
      {
         // method body index: 1602 method index: 1964
         if(hdr == null || hdr.ite != this)
         {
            this.nextAi = C._sky;
         }
         else if(hdr.ati != C._basic || hdr.ai != C._run)
         {
            useAb = false;
         }
      }
      
      private function A_45() : void
      {
         // method body index: 1603 method index: 1965
         if(hdr == null || hdr.ite != this)
         {
            this.nextAi = C._sky;
         }
      }
      
      private function A_90() : void
      {
         // method body index: 1604 method index: 1966
         if(hdr == null || hdr.ite != this)
         {
            this.nextAi = C._sky;
         }
      }
      
      private function A_bla_explodeGround() : void
      {
         // method body index: 1605 method index: 1967
         this.dura = 0;
         vx = vy = vo = 0;
         if(dur == f.duration && f.last)
         {
            this.Delete();
         }
         else if(dur == 0)
         {
            this.CreatePieces();
         }
      }
      
      private function A_bla_effect() : void
      {
         // method body index: 1606 method index: 1968
         if(f.fSpec > 0)
         {
            if(f.fSpec == C._fSpec_Zminus80 && dur == 0)
            {
               z -= 80;
            }
         }
         if(dur == f.duration && f.last)
         {
            this.Delete();
         }
         if(this.attachO2 != null)
         {
            if(this.attachO2.deleted)
            {
               this.attachO2 = null;
            }
            else
            {
               x = this.attachO2.x + this.attachx;
               if(this.attachO2.f.onGround)
               {
                  tempi = this.attachO2.y - this.attachO2.f.footY + this.attachy;
                  if(tempi > y + 30 || tempi < y - 30)
                  {
                     y = tempi;
                  }
               }
               else
               {
                  y = this.attachO2.y + this.attachy;
               }
               if(y + foot >= landY)
               {
                  y = landY - foot;
               }
               z = this.attachO2.z + this.attachz;
            }
         }
      }
      
      private function A_bla_explodeAttack() : void
      {
         // method body index: 1607 method index: 1969
         vy = 0;
         this.dura = 0;
         vx = vy = vo = 0;
         if(this.attachO != null)
         {
            if(this.attachO.deleted || !this.attachO.inObjZ)
            {
               this.attachO = null;
               this.Delete();
               return;
            }
            if(this.attachOf == this.attachO.facing)
            {
               x = this.attachO.x + this.attachx;
               facing = this.attachf;
               if(this.attachO.f.lp1 != null)
               {
                  lp = this.attachO.f.lp1;
                  o = -lp.rotation + this.attachor;
               }
            }
            else
            {
               x = this.attachO.x - this.attachx;
               facing = 1 - this.attachf;
               if(this.attachO.f.lp1 != null)
               {
                  lp = this.attachO.f.lp1;
                  o = -lp.rotation + this.attachor;
               }
            }
            if(this.attachO.f.onGround)
            {
               y = this.attachO.y - this.attachO.f.footY + this.attachy;
            }
            else
            {
               y = this.attachO.y + this.attachy;
            }
            z = this.attachO.z + 5;
            if(this.attachO.f.body.length > 0)
            {
               this.attachBody = this.attachO.f.body[0] as Body;
               if(y < this.attachO.y + this.attachBody.y1 + 10)
               {
                  y = this.attachO.y + this.attachBody.y1 + 10;
               }
               else if(y > this.attachO.y + this.attachBody.y2 - 30)
               {
                  y = this.attachO.y + this.attachBody.y2 - 30;
               }
            }
         }
         if(dur == f.duration && f.last || this.attachO != null && this.attachO.deleted)
         {
            this.Delete();
         }
         else if(dur == 0)
         {
            this.CreatePieces();
         }
      }
      
      private function CheckBlastBreakAndExplode() : void
      {
         // method body index: 1608 method index: 1970
         if(f.fSpec == C._fSpec_boomerang)
         {
            if(this.dura <= 0 || aEnd)
            {
               this.dura = 0;
            }
         }
         if(this.dura <= 0)
         {
            if((ag.action[0] as Array)[C._bla_breakHit] != null)
            {
               if(sfxHurt != -1)
               {
                  world.PlaySfx(sfxHurt,x,y,z,aOwner == null || !aOwner.quiet);
               }
               this.nextAi = C._bla_breakHit;
               vy = -(Global.r[Global.rp++ % 5000] as Number) * 20 - 15;
               vx = (Global.r[Global.rp++ % 5000] as Number) * 51 - 25;
               if(vx < 0)
               {
                  vo = (Global.r[Global.rp++ % 5000] as Number) * 25 + 10;
               }
               else
               {
                  vo = -(Global.r[Global.rp++ % 5000] as Number) * 25 - 10;
               }
               vz = 0;
               if(this.repelVx < 0)
               {
                  vx = -Math.abs(vx);
               }
               else if(this.repelVx > 0)
               {
                  vx = Math.abs(vx);
               }
               this.dura = this.dura0;
               aEnd = false;
               if(inObj)
               {
                  world.RemoveObjFromObj(this);
               }
               return;
            }
            if((ag.action[0] as Array)[C._bla_breakAttack] != null)
            {
               if(sfxHurt != -1)
               {
                  world.PlaySfx(sfxHurt,x,y,z,aOwner == null || !aOwner.quiet);
               }
               this.nextAi = C._bla_breakAttack;
               vy = -(Global.r[Global.rp++ % 5000] as Number) * 20 - 15;
               vx = (Global.r[Global.rp++ % 5000] as Number) * 51 - 25;
               vz = 0;
               if(vx < 0)
               {
                  vo = (Global.r[Global.rp++ % 5000] as Number) * 25 + 10;
               }
               else
               {
                  vo = -(Global.r[Global.rp++ % 5000] as Number) * 25 - 10;
               }
               if(this.repelVx < 0)
               {
                  vx = -Math.abs(vx);
               }
               else if(this.repelVx > 0)
               {
                  vx = Math.abs(vx);
               }
               this.dura = this.dura0;
               aEnd = false;
               if(inObj)
               {
                  world.RemoveObjFromObj(this);
               }
               return;
            }
            if((ag.action[0] as Array)[C._bla_explodeAttack] != null)
            {
               if(sfxBreak != -1)
               {
                  world.PlaySfx(sfxBreak,x,y,z,aOwner == null || !aOwner.quiet);
               }
               vy = 0;
               vx = 0;
               vz = 0;
               ai = C._bla_explodeAttack;
               a = (ag.action[0] as Array)[ai];
               f = a.frame;
               fi = a.frameIndex;
               if(!f.allowKeyTrigger || this.dura == -100)
               {
                  o = 0;
               }
               if(f.attackMany == -1)
               {
                  if(aedList.length > 0)
                  {
                     this.attachO = world.objHash[aedList[aedList.length - 1]] as Obj;
                     if(this.attachO != null)
                     {
                        this.zz = this.attachO.z - z + 5;
                        z += this.zz;
                        y -= this.zz;
                        if(this.attachO.f.onGround)
                        {
                           this.attachy = y - (this.attachO.y - this.attachO.f.footY);
                        }
                        else
                        {
                           this.attachy = y - this.attachO.y;
                        }
                        if(this.attachO.type == Spt.HUMAN)
                        {
                           this.attachx = (x - this.attachO.x) * 0.5;
                        }
                        else
                        {
                           this.attachx = x - this.attachO.x;
                        }
                        this.attachOf = this.attachO.facing;
                        this.attachf = facing;
                        if(this.attachO.f.lp1 != null)
                        {
                           lp = this.attachO.f.lp1;
                           this.attachor = o + lp.rotation;
                        }
                     }
                  }
               }
               useAb = false;
               this.CheckClearAedList();
               if(f.attack.length == 0 && inObj)
               {
                  world.RemoveObjFromObj(this);
               }
               return;
            }
         }
         if(aEnd)
         {
            if((ag.action[0] as Array)[C._bla_breakAttack] != null)
            {
               if(sfxHurt != -1)
               {
                  world.PlaySfx(sfxHurt,x,y,z,aOwner == null || !aOwner.quiet);
               }
               this.nextAi = C._bla_breakAttack;
               vy = -(Global.r[Global.rp++ % 5000] as Number) * 20 - 15;
               vx = (Global.r[Global.rp++ % 5000] as Number) * 51 - 25;
               vz = 0;
               if(vx < 0)
               {
                  vo = (Global.r[Global.rp++ % 5000] as Number) * 25 + 10;
               }
               else
               {
                  vo = -(Global.r[Global.rp++ % 5000] as Number) * 25 - 10;
               }
               if(inObj)
               {
                  world.RemoveObjFromObj(this);
               }
               return;
            }
            if((ag.action[0] as Array)[C._bla_explodeAttack] != null)
            {
               if(sfxBreak != -1)
               {
                  world.PlaySfx(sfxBreak,x,y,z,aOwner == null || !aOwner.quiet);
               }
               vy = 0;
               vx = 0;
               vz = 0;
               ai = C._bla_explodeAttack;
               a = (ag.action[0] as Array)[ai];
               f = a.frame;
               fi = a.frameIndex;
               if(!f.allowKeyTrigger)
               {
                  o = 0;
               }
               if(f.attackMany == -1)
               {
                  if(aedList.length > 0)
                  {
                     this.attachO = world.objHash[aedList[aedList.length - 1]] as Obj;
                     if(this.attachO != null)
                     {
                        this.zz = this.attachO.z - z + 5;
                        z += this.zz;
                        y -= this.zz;
                        if(this.attachO.f.onGround)
                        {
                           this.attachy = y - (this.attachO.y - this.attachO.f.footY);
                        }
                        else
                        {
                           this.attachy = y - this.attachO.y;
                        }
                        if(this.attachO.type == Spt.HUMAN)
                        {
                           this.attachx = (x - this.attachO.x) * 0.5;
                        }
                        else
                        {
                           this.attachx = x - this.attachO.x;
                        }
                        this.attachOf = this.attachO.facing;
                        this.attachf = facing;
                        if(this.attachO.f.lp1 != null)
                        {
                           lp = this.attachO.f.lp1;
                           this.attachor = o + lp.rotation;
                        }
                     }
                  }
               }
               useAb = false;
               this.CheckClearAedList();
               if(f.attack.length == 0 && inObj)
               {
                  world.RemoveObjFromObj(this);
               }
               return;
            }
         }
      }
      
      private function Bla_HitLand() : void
      {
         // method body index: 1609 method index: 1971
         if((ag.action[0] as Array)[C._bla_explodeGround] != null)
         {
            if(sfxBreak != -1)
            {
               world.PlaySfx(sfxBreak,x,y,z,aOwner == null || !aOwner.quiet);
            }
            vy = 0;
            vx = 0;
            vz = 0;
            ai = C._bla_explodeGround;
            a = (ag.action[0] as Array)[ai];
            f = a.frame;
            fi = a.frameIndex;
            if(!f.allowKeyTrigger)
            {
               o = 0;
               y = landY;
            }
            useAb = false;
            this.CheckClearAedList();
            if(f.attack.length == 0 && inObj)
            {
               world.RemoveObjFromObj(this);
            }
         }
         else if((ag.action[0] as Array)[C._bla_breakGround] != null)
         {
            if(sfxHurt != -1)
            {
               world.PlaySfx(sfxHurt,x,y,z,aOwner == null || !aOwner.quiet);
            }
            this.nextAi = C._bla_breakGround;
            y = landY - 1;
            vy = -(Global.r[Global.rp++ % 5000] as Number) * 20 - 15;
            if(facing == 1)
            {
               vx = -(Global.r[Global.rp++ % 5000] as Number) * 25;
            }
            else
            {
               vx = (Global.r[Global.rp++ % 5000] as Number) * 25;
            }
            vo = (Global.r[Global.rp++ % 5000] as Number) * 25 + 10;
            vz = 0;
            if(inObj)
            {
               world.RemoveObjFromObj(this);
            }
         }
         else
         {
            this.CreatePieces();
            this.Delete();
         }
      }
      
      private function A_bla_sky() : void
      {
         // method body index: 1610 method index: 1972
         if(this.dura <= 0 || aEnd)
         {
            this.CreatePieces();
            this.Delete();
            return;
         }
         if(dur == f.duration && f.last)
         {
            this.nextAi = ai;
            if(f.fSpec == C._fSpec_selfKill)
            {
               this.CreatePieces();
               this.Delete();
               return;
            }
         }
         if(this.lifeTime > 0)
         {
            --this.lifeTime;
            if(this.lifeTime <= 1)
            {
               if(this.lifeTime == 0)
               {
                  this.lifeTime = 1;
               }
               aEnd = true;
            }
         }
         if(this.attachO2 != null)
         {
            if(this.attachO2.deleted || !this.attachO2.inObjZ)
            {
               this.attachO2 = null;
            }
            else
            {
               x = this.attachO2.x + this.attachx;
               if(this.attachO2.f.onGround)
               {
                  tempi = this.attachO2.y - this.attachO2.f.footY + this.attachy;
                  if(tempi > y + 30 || tempi < y - 30)
                  {
                     y = tempi;
                  }
               }
               else
               {
                  y = this.attachO2.y + this.attachy;
               }
               if(y + foot >= landY)
               {
                  y = landY - foot;
               }
               z = this.attachO2.z + this.attachz;
            }
         }
         if(f.fSpec > 0)
         {
            if(f.fSpec == C._fSpec_upDownArrows)
            {
               if(!aOwner.deleted && aOwner is ObjH)
               {
                  this.aOwnerH = aOwner as ObjH;
                  if(this.aOwnerH.tg == null)
                  {
                     if(this.aOwnerH.pR)
                     {
                        if(vx < 16)
                        {
                           vx += 4;
                        }
                     }
                     else if(this.aOwnerH.pL)
                     {
                        if(vx > -16)
                        {
                           vx -= 4;
                        }
                     }
                     if(this.aOwnerH.pU)
                     {
                        if(vz > -6)
                        {
                           vz = vz - 1;
                        }
                     }
                     else if(this.aOwnerH.pD)
                     {
                        if(vz < 6)
                        {
                           vz += 1;
                        }
                     }
                  }
                  else if(this.aOwnerH.tg != null)
                  {
                     if(this.aOwnerH.tg.ite_type == C._itemType_castle)
                     {
                        tgx = this.aOwnerH.tg.x - (this.aOwnerH.tg.facing == 0 ? 748 : -748) + this.bvz * 60;
                        tgz = this.aOwnerH.tg.z + 306 + this.bvx * 80;
                     }
                     else
                     {
                        tgx = this.aOwnerH.tg.x + this.bvx * 80;
                        tgz = this.aOwnerH.tg.z + this.bvz * 60;
                     }
                     if(tgx > x + 100)
                     {
                        if(vx < 16)
                        {
                           vx += 2;
                        }
                     }
                     else if(tgx < x - 100)
                     {
                        if(vx > -16)
                        {
                           vx -= 2;
                        }
                     }
                     else
                     {
                        vx = (tgx - x) / 6.25;
                     }
                     if(tgz > z + 60)
                     {
                        if(vz < 6)
                        {
                           vz += 1;
                        }
                     }
                     else if(tgz < z - 60)
                     {
                        if(vz > -6)
                        {
                           vz = vz - 1;
                        }
                     }
                     else
                     {
                        vz = (tgz - z) / 10;
                     }
                  }
                  x += this.bvx;
                  z += this.bvz;
               }
               if(vy < 0 && this.bvx == 0 && this.bvz == 0)
               {
                  this.bvx = (Global.r[Global.rp++ % 5000] as Number) * 6 - 3;
                  this.bvz = (Global.r[Global.rp++ % 5000] as Number) * 3 - 1.5;
                  if(facing == 0)
                  {
                     vx = 14;
                  }
                  else
                  {
                     vx = -14;
                  }
               }
               if(o < 90 && vy > 0)
               {
                  o = 90;
               }
            }
            else if(f.fSpec == C._fSpec_boomerang)
            {
               vy = 0;
               --this.lifeTime;
               if(this.lifeTime < -35)
               {
                  if(x < aOwner.x + 50 && x > aOwner.x - 50 && z < aOwner.z + 50 && z > aOwner.z - 50 && y < aOwner.y + 160 && y > aOwner.y - 160)
                  {
                     aOwner.mp += 200;
                     if(aOwner.mp > aOwner.mMp)
                     {
                        aOwner.mp = aOwner.mMp;
                     }
                     world.PlaySfx(G.sfxSwingSword3,x,y,z,true);
                     useAb = false;
                     this.CheckClearAedList();
                     this.Delete();
                     return;
                  }
                  if(aOwner.x < x - 75)
                  {
                     vx = -75;
                  }
                  else if(aOwner.x > x + 75)
                  {
                     vx = 75;
                  }
                  else
                  {
                     vx = aOwner.x - x;
                  }
                  if(aOwner.z < z - 35)
                  {
                     vz = -35;
                  }
                  else if(aOwner.z > z + 35)
                  {
                     vz = 35;
                  }
                  else
                  {
                     vz = aOwner.z - z;
                  }
                  if(aOwner.y < y - 150)
                  {
                     vy = -20;
                  }
                  else if(aOwner.y > y + 150)
                  {
                     vy = 20;
                  }
                  else
                  {
                     vy = 0;
                  }
               }
               else if(this.lifeTime < -20)
               {
                  vx /= 1.2;
                  vz /= 1.2;
                  if(this.lifeTime == -33)
                  {
                     facing = 1 - facing;
                  }
               }
            }
            else if(f.fSpec >= C._fSpec_easonball && f.fSpec <= C._fSpec_easonball4)
            {
               if(facing == 0)
               {
                  vx += 2.2;
                  if(f.fSpec == C._fSpec_easonball && vx >= 20)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(f.fSpec == C._fSpec_easonball2 && vx >= 35)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(f.fSpec == C._fSpec_easonball3 && vx >= 50)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  if(vx > 60)
                  {
                     vx = 60;
                  }
               }
               else
               {
                  vx -= 2.2;
                  if(f.fSpec == C._fSpec_easonball && vx <= -20)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(f.fSpec == C._fSpec_easonball2 && vx <= -35)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(f.fSpec == C._fSpec_easonball3 && vx <= -50)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  if(vx < -60)
                  {
                     vx = -60;
                  }
               }
               if(dur == f.duration && f.last)
               {
                  this.nextAi = -1;
                  dur = -1;
                  --fi;
                  f = spt.frame[fi] as Frame;
               }
            }
            else if(f.fSpec >= C._fSpec_chaseball && f.fSpec <= C._fSpec_chaseball3)
            {
               --this.lifeTime;
               if(this.lifeTime > -90 && !aOwner.deleted && aOwner is ObjH && (aOwner as ObjH).tg != null && this.dura > 1)
               {
                  this.aOwnerH = aOwner as ObjH;
                  if(this.aOwnerH.tg.ite_type == C._itemType_castle)
                  {
                     tgx = this.aOwnerH.tg.x - (this.aOwnerH.tg.facing == 0 ? 748 : -748);
                     tgz = this.aOwnerH.tg.z + 306;
                  }
                  else
                  {
                     tgx = this.aOwnerH.tg.x;
                     tgz = this.aOwnerH.tg.z;
                  }
                  if(tgx > x)
                  {
                     vx += 1.5;
                  }
                  else if(tgx < x)
                  {
                     vx -= 1.5;
                  }
                  if(tgz > z)
                  {
                     vz += 0.5;
                  }
                  else if(tgz < z)
                  {
                     vz -= 0.5;
                  }
                  if(vz > 10)
                  {
                     vz = 10;
                  }
                  else if(vz < -10)
                  {
                     vz = -10;
                  }
                  if(this.aOwnerH.tg.y < y - 100)
                  {
                     vy = -2;
                  }
                  else if(this.aOwnerH.tg.y > y + 100)
                  {
                     vy = 2;
                  }
                  else
                  {
                     vy = 0;
                  }
               }
               else if(facing == 0)
               {
                  vx += 1.5;
               }
               else
               {
                  vx -= 1.5;
               }
               if(vx > 0)
               {
                  facing = 0;
                  if(f.fSpec == C._fSpec_chaseball3 && vx <= 27)
                  {
                     fi -= 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(f.fSpec == C._fSpec_chaseball && vx >= 18)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(vx > 36 && f.fSpec < C._fSpec_chaseball3)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(vx < 18 && f.fSpec > C._fSpec_chaseball)
                  {
                     fi -= 2;
                     f = spt.frame[fi] as Frame;
                  }
                  if(vx > 40)
                  {
                     vx = 40;
                  }
               }
               else
               {
                  if(f.fSpec == C._fSpec_chaseball3 && vx >= -27)
                  {
                     fi -= 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(f.fSpec == C._fSpec_chaseball && vx <= -18)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(vx < -36 && f.fSpec < C._fSpec_chaseball3)
                  {
                     fi += 2;
                     f = spt.frame[fi] as Frame;
                  }
                  else if(vx > -18 && f.fSpec > C._fSpec_chaseball)
                  {
                     fi -= 2;
                     f = spt.frame[fi] as Frame;
                  }
                  facing = 1;
                  if(vx < -40)
                  {
                     vx = -40;
                  }
               }
               if(dur == f.duration && f.last)
               {
                  this.nextAi = -1;
                  dur = -1;
                  --fi;
                  f = spt.frame[fi] as Frame;
               }
            }
            else if(f.fSpec == C._fSpec_chasebat)
            {
               --this.lifeTime;
               if(this.lifeTime > -120 && !aOwner.deleted && aOwner is ObjH && (aOwner as ObjH).tg != null && this.dura > 1)
               {
                  this.aOwnerH = aOwner as ObjH;
                  if(this.aOwnerH.team == 0 && (this.aOwnerH.mpu > 330 || this.aOwnerH.mp_add > 9999))
                  {
                     this.lifeTime -= 10;
                  }
                  if(this.aOwnerH.tg.ite_type == C._itemType_castle)
                  {
                     tgx = this.aOwnerH.tg.x - (this.aOwnerH.tg.facing == 0 ? 748 : -748);
                     tgz = this.aOwnerH.tg.z + 306;
                  }
                  else
                  {
                     tgx = this.aOwnerH.tg.x;
                     tgz = this.aOwnerH.tg.z;
                  }
                  if(tgx > x)
                  {
                     vx += 2.3;
                  }
                  else if(tgx < x)
                  {
                     vx -= 2.3;
                  }
                  if(tgz > z)
                  {
                     vz += 1;
                  }
                  else if(tgz < z)
                  {
                     vz = vz - 1;
                  }
                  if(vz > 8)
                  {
                     vz = 8;
                  }
                  else if(vz < -8)
                  {
                     vz = -8;
                  }
                  if(this.aOwnerH.tg.y < y - 100)
                  {
                     vy = -3;
                  }
                  else if(this.aOwnerH.tg.y > y + 100)
                  {
                     vy = 3;
                  }
                  else
                  {
                     vy = 0;
                  }
               }
               else if(facing == 0)
               {
                  vx += 2.3;
               }
               else
               {
                  vx -= 2.3;
               }
               if(vx > 0)
               {
                  facing = 0;
                  if(vx > 35)
                  {
                     vx = 35;
                  }
               }
               else
               {
                  facing = 1;
                  if(vx < -35)
                  {
                     vx = -35;
                  }
               }
            }
         }
         if(o > ite_lo)
         {
            ite_lo = o;
         }
         o += ite_vo;
         if(ite_lo != 0)
         {
            if(o > ite_lo)
            {
               o = ite_lo;
            }
         }
      }
      
      private function A_bla_breakGround() : void
      {
         // method body index: 1611 method index: 1973
         o += vo;
         if(y + foot >= landY)
         {
            this.Delete();
         }
      }
      
      private function A_bla_breakAttack() : void
      {
         // method body index: 1612 method index: 1974
         o += vo;
         if(y + foot >= landY)
         {
            this.Delete();
         }
      }
      
      private function A_bla_breakHit() : void
      {
         // method body index: 1613 method index: 1975
         o += vo;
         if(y + foot >= landY)
         {
            this.Delete();
         }
      }
      
      private function AssignFunc() : void
      {
         // method body index: 1614 method index: 1976
         if(ite_type == C._itemType_blast)
         {
            this.funcs[C._bla_explodeGround] = this.A_bla_explodeGround;
            this.funcs[C._bla_explodeAttack] = this.A_bla_explodeAttack;
            this.funcs[C._bla_sky] = this.A_bla_sky;
            this.funcs[C._bla_breakGround] = this.A_bla_breakGround;
            this.funcs[C._bla_breakAttack] = this.A_bla_breakAttack;
            this.funcs[C._bla_breakHit] = this.A_bla_breakHit;
         }
         else if(ite_type == C._itemType_effect)
         {
            this.funcs[C._bla_sky] = this.A_bla_effect;
         }
         else
         {
            this.funcs[C._ground] = this.A_ground;
            this.funcs[C._drop] = this.A_drop;
            this.funcs[C._sky] = this.A_hea_sky;
            this.funcs[C._throw] = this.A_throw;
            this.funcs[C._held] = this.A_held;
            this.funcs[C._45] = this.A_45;
            this.funcs[C._90] = this.A_90;
         }
      }
      
      override public function CheckClearAedList() : void
      {
         // method body index: 1615 method index: 1977
         if(f.newAttack || f.attack.length == 0 && !useAb)
         {
            if(aedList.length > 0)
            {
               aedList = [];
               aedListT = [];
            }
            if(this.lifeTime != 1)
            {
               aEnd = false;
            }
         }
      }
      
      override public function ReleaseAll() : void
      {
         // method body index: 1616 method index: 1978
         this.rp = null;
         this.attachO = null;
         this.attachO2 = null;
         this.rPA = null;
         this.standedO = null;
         this.aFunc = null;
         this.body = null;
         this.cre = null;
         this.piece = null;
         this.newObj = null;
         newObjI = null;
         this.newAb = null;
         this.newB = null;
         this.attachBody = null;
         lp = null;
         this.aOwnerH = null;
         this.funcs = null;
         super.ReleaseAll();
      }
   }
}

