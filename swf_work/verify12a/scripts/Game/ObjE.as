package Game
{
   import Data.*;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.text.*;
   
   public class ObjE extends Obj
   {
      
      private static var loading:Boolean;
      
      private static var refF:Frame;
      
      private static var refI:int;
      
      private static var lp:LP;
      
      // method body index: 1618 method index: 1980
      private static var matrix:Matrix = // method body index: 1618 method index: 1980
      new Matrix();
      
      private static var matrixH:Matrix = // method body index: 1618 method index: 1980
      new Matrix();
      
      private static var refLoading:Boolean = // method body index: 1618 method index: 1980
      false;
      
      private static var drawX:int = // method body index: 1618 method index: 1980
      0;
      
      private static var drawZ:int = // method body index: 1618 method index: 1980
      0;
      
      private var rp:RenderedPic = null;
      
      public var blend:String = null;
      
      public var scale:Number = 1;
      
      public var followObj:Obj = null;
      
      public var gravitable:Boolean = false;
      
      public var startFi:int = 0;
      
      private var rPA:Array;
      
      private var rPAH:Array;
      
      private var ri:int;
      
      public function ObjE(param1:String, param2:World, param3:Spt, param4:Number = 1, param5:String = null)
      {
         // method body index: 1619 method index: 1981
         this.scale = param4;
         this.blend = param5;
         super(param1,param2,param3);
         if(spt.renderedPic["0"] == null)
         {
            spt.renderedPic["0"] = [];
         }
         if(spt.renderedPicH["0"] == null)
         {
            spt.renderedPicH["0"] = [];
         }
         this.rPA = spt.renderedPic["0"];
         this.rPAH = spt.renderedPicH["0"];
      }
      
      final override public function DrawCombinedOnStage() : void
      {
         // method body index: 1620 method index: 1982
         if(this.startFi == World.dustF && World.skipEff > 0)
         {
            return;
         }
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || z + y + f.dby1 > world.sclY2 || x + f.dbx2 < world.sclX || z + y + f.dby2 < world.sclY)
            {
               return;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || z + y + f.dby1 > world.sclY2 || x - f.dbx1 < world.sclX || z + y + f.dby2 < world.sclY)
         {
            return;
         }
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
            refLoading = false;
            if(this.rPA[refI] == null)
            {
               spt.RenderFrameRootXYonly("0",refI,true,f.r);
            }
            if(this.rPA != null && refI < this.rPA.length && this.rPA[refI] != null && !refLoading)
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
      }
      
      override public function Draw(param1:BitmapData) : void
      {
         // method body index: 1621 method index: 1983
         if(this.startFi == World.dustF && World.skipEff > 0)
         {
            return;
         }
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || z + y + f.dby1 > world.sclY2 || x + f.dbx2 < world.sclX || z + y + f.dby2 < world.sclY)
            {
               return;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || z + y + f.dby1 > world.sclY2 || x - f.dbx1 < world.sclX || z + y + f.dby2 < world.sclY)
         {
            return;
         }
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
               matrix = new Matrix();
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
            refLoading = false;
            if(refF.rendered["0"] == undefined)
            {
               refLoading = spt.RenderFrame("0",refI,true,f.r);
               if(!refLoading)
               {
                  refF.rendered["0"] = true;
               }
            }
            if(this.rPA != null && refI < this.rPA.length && this.rPA[refI] != null && !refLoading)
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
               }
               if(o != 0)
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
      }
      
      override public function DrawH(param1:BitmapData) : void
      {
         // method body index: 1622 method index: 1984
         if(this.startFi == World.dustF && World.skipEff > 0)
         {
            return;
         }
         drawX = x - world.sclX;
         drawZ = z - world.sclY;
         if(facing == 0)
         {
            if(x + f.dbx1 > world.sclX2 || z + y + f.dby1 > world.sclY2 || x + f.dbx2 < world.sclX || z + y + f.dby2 < world.sclY)
            {
               return;
            }
         }
         else if(x - f.dbx2 > world.sclX2 || z + y + f.dby1 > world.sclY2 || x - f.dbx1 < world.sclX || z + y + f.dby2 < world.sclY)
         {
            return;
         }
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
                  (this.rPAH[fi] as RenderedPic).bitmap = new BitmapData((this.rPA[fi] as RenderedPic).bitmap.width / 2,(this.rPA[fi] as RenderedPic).bitmap.height / 2,true,0);
                  matrixH = new Matrix();
                  matrixH.scale(0.5,0.5);
                  (this.rPAH[fi] as RenderedPic).bitmap.draw((this.rPA[fi] as RenderedPic).bitmap,matrixH,null,null,null,true);
               }
               this.rp = this.rPAH[fi] as RenderedPic;
               matrix = new Matrix();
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
            refLoading = false;
            if(refF.rendered["0"] == undefined)
            {
               refLoading = spt.RenderFrame("0",refI,true,f.r);
               if(!refLoading)
               {
                  refF.rendered["0"] = true;
               }
            }
            if(this.rPA != null && refI < this.rPA.length && this.rPA[refI] != null && !refLoading)
            {
               if(this.rPAH[refI] == null)
               {
                  this.rPAH[refI] = new RenderedPic();
                  (this.rPAH[refI] as RenderedPic).rootX = (this.rPA[refI] as RenderedPic).rootX / 2;
                  (this.rPAH[refI] as RenderedPic).rootY = (this.rPA[refI] as RenderedPic).rootY / 2;
                  (this.rPAH[refI] as RenderedPic).bitmap = new BitmapData((this.rPA[refI] as RenderedPic).bitmap.width / 2,(this.rPA[refI] as RenderedPic).bitmap.height / 2,true,0);
                  matrixH = new Matrix();
                  matrixH.scale(0.5,0.5);
                  (this.rPAH[refI] as RenderedPic).bitmap.draw((this.rPA[refI] as RenderedPic).bitmap,matrixH,null,null,null,true);
               }
               this.rp = this.rPAH[refI] as RenderedPic;
               matrix = new Matrix();
               matrix.translate(-this.rp.rootX,-this.rp.rootY);
               if(f.lp1 != null)
               {
                  lp = f.lp1;
                  matrix.scale(lp.xScale,lp.yScale);
                  matrix.rotate(lp.rotation * C.pi_180);
                  matrix.translate(lp.dpx * refF.r / 2,lp.dpy * refF.r / 2);
               }
               if(o != 0)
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
      }
      
      override public function Delete() : void
      {
         // method body index: 1623 method index: 1985
         this.rp = null;
         this.followObj = null;
         this.rPA = null;
         super.Delete();
         if(!inObjZ)
         {
            this.deleted = true;
         }
         else
         {
            world.objZ.splice(world.r0,1);
            inObjZ = false;
         }
      }
      
      private function Physics() : Boolean
      {
         // method body index: 1624 method index: 1986
         x += vx;
         z += vz;
         y += vy;
         o += vo;
         vy += world.gravity;
         if(y + f.footY >= landY)
         {
            this.Delete();
            return false;
         }
         return true;
      }
      
      override public function Run() : void
      {
         // method body index: 1625 method index: 1987
         if(this.followObj != null)
         {
            x = this.followObj.x;
            z = this.followObj.z;
         }
         else if(this.gravitable)
         {
            if(!this.Physics())
            {
               return;
            }
         }
         else if(f.vy != 0)
         {
            y += f.vy;
         }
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
                  trace("Frame not defined [" + fi + "] in spt " + spt.name);
               }
            }
            else if(!this.gravitable)
            {
               this.Delete();
            }
         }
      }
   }
}

