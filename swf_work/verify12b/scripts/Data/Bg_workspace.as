package Data
{
   import Game.C;
   import flash.display.BitmapData;
   import flash.display.IBitmapDrawable;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class Bg_workspace
   {
      
      public var id:String;
      
      public var w:int = 2880;
      
      public var h:int = 800;
      
      public var all_sx:int = 0;
      
      public var fillBg:Boolean;
      
      public var bgColor:uint;
      
      public var pic:Array = // method body index: 684 method index: 730
      new Array();
      
      public var cap:Array = // method body index: 684 method index: 730
      new Array();
      
      public var bm:BitmapData = null;
      
      public function Bg_workspace()
      {
         // method body index: 684 method index: 730
         super();
      }
      
      public function RegenBm(param1:Bg_workspacePic = null, param2:uint = 16777215) : void
      {
         // method body index: 685 method index: 731
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Bg_workspacePic = null;
         var _loc7_:BitmapData = null;
         var _loc8_:Number = NaN;
         var _loc9_:Bg = null;
         var _loc10_:Bg_workspace = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:Matrix = null;
         _loc3_ = 0;
         for(; _loc3_ < this.pic.length; _loc3_++)
         {
            _loc6_ = this.pic[_loc3_] as Bg_workspacePic;
            if(_loc6_ == null)
            {
               trace("Error! pic[" + _loc3_ + "] of bg is null!");
               return;
            }
            if(_loc6_.bitmapPath == "" || _loc6_.bitmapPath == null)
            {
               if(!(_loc6_.pasteWS_bgId != "" && _loc6_.pasteWS_bgId != null))
               {
                  continue;
               }
               if(Global.bg[_loc6_.pasteWS_bgId] != null)
               {
                  _loc9_ = Global.bg[_loc6_.pasteWS_bgId] as Bg;
                  _loc10_ = null;
                  _loc4_ = 0;
                  while(_loc4_ < _loc9_.workspace.length)
                  {
                     if((_loc9_.workspace[_loc4_] as Bg_workspace).id == _loc6_.pasteWS_wsId)
                     {
                        _loc10_ = _loc9_.workspace[_loc4_] as Bg_workspace;
                        break;
                     }
                     _loc4_++;
                  }
                  if(_loc10_ != null)
                  {
                     if(_loc10_.bm == null)
                     {
                        _loc10_.RegenBm();
                     }
                     if(_loc10_.bm == null)
                     {
                        return;
                     }
                     continue;
                  }
               }
            }
            if(!(Global.bitmapData[_loc6_.bitmapPath] is IBitmapDrawable))
            {
               Global.LoadPng(_loc6_.bitmapPath);
               return;
            }
         }
         if(this.bm == null || this.bm.width != this.w || this.bm.height != this.h)
         {
            if(this.w == 0 || this.h == 0)
            {
               return;
            }
            this.bm = null;
            this.bm = new BitmapData(this.w,this.h,true,0);
         }
         this.bm.fillRect(new Rectangle(0,0,this.bm.width,this.bm.height),0);
         _loc3_ = 0;
         for(; _loc3_ < this.pic.length; _loc3_++)
         {
            _loc6_ = this.pic[_loc3_] as Bg_workspacePic;
            if(_loc6_ != null)
            {
               if(_loc6_.bitmapPath == "" || _loc6_.bitmapPath == null)
               {
                  if(!(_loc6_.pasteWS_bgId != "" && _loc6_.pasteWS_bgId != null))
                  {
                     continue;
                  }
                  if(Global.bg[_loc6_.pasteWS_bgId] != null)
                  {
                     _loc9_ = Global.bg[_loc6_.pasteWS_bgId] as Bg;
                     _loc10_ = null;
                     _loc4_ = 0;
                     while(_loc4_ < _loc9_.workspace.length)
                     {
                        if((_loc9_.workspace[_loc4_] as Bg_workspace).id == _loc6_.pasteWS_wsId)
                        {
                           _loc10_ = _loc9_.workspace[_loc4_] as Bg_workspace;
                           break;
                        }
                        _loc4_++;
                     }
                     if(_loc10_ != null)
                     {
                        if(_loc10_.bm == null)
                        {
                           _loc10_.RegenBm();
                        }
                        if(_loc10_.bm != null)
                        {
                           _loc5_ = 0;
                           while(_loc5_ < _loc6_.row)
                           {
                              _loc4_ = -_loc6_.coln;
                              while(_loc4_ < _loc6_.col)
                              {
                                 _loc11_ = _loc4_ * _loc6_.col_sx + _loc5_ * _loc6_.row_sx;
                                 _loc12_ = _loc5_ * _loc6_.row_sy + _loc4_ * _loc6_.col_sy;
                                 _loc13_ = new Matrix();
                                 if(_loc6_.scaleX != 1 || _loc6_.scaleY != 1 || _loc6_.o != 0)
                                 {
                                    _loc13_.translate(-_loc10_.bm.width / 2,-_loc10_.bm.height / 2);
                                    if(_loc6_.scaleX != 1 || _loc6_.scaleY != 1)
                                    {
                                       _loc13_.scale(_loc6_.scaleX,_loc6_.scaleY);
                                    }
                                    if(_loc6_.o != 0)
                                    {
                                       _loc13_.rotate(_loc6_.o * C.pi_180);
                                    }
                                    _loc13_.translate(_loc10_.bm.width / 2,_loc10_.bm.height / 2);
                                 }
                                 _loc13_.translate(_loc6_.x + _loc11_ + this.all_sx,_loc6_.y + _loc12_);
                                 this.bm.draw(_loc10_.bm,_loc13_,null,null,null,false);
                                 _loc4_++;
                              }
                              _loc5_++;
                           }
                           _loc10_.bm = null;
                        }
                        continue;
                     }
                  }
               }
               _loc7_ = Global.bitmapData[_loc6_.bitmapPath];
               _loc8_ = Number(Global.r0[_loc6_.bitmapPath]);
               _loc5_ = 0;
               while(_loc5_ < _loc6_.row)
               {
                  _loc4_ = -_loc6_.coln;
                  while(_loc4_ < _loc6_.col)
                  {
                     _loc11_ = _loc4_ * _loc6_.col_sx + _loc5_ * _loc6_.row_sx;
                     _loc12_ = _loc5_ * _loc6_.row_sy + _loc4_ * _loc6_.col_sy;
                     _loc13_ = new Matrix();
                     _loc13_.scale(1 / _loc8_,1 / _loc8_);
                     if(_loc6_.scaleX != 1 || _loc6_.scaleY != 1 || _loc6_.o != 0)
                     {
                        _loc13_.translate(-_loc7_.width / 2 / _loc8_,-_loc7_.height / 2 / _loc8_);
                        if(_loc6_.scaleX != 1 || _loc6_.scaleY != 1)
                        {
                           _loc13_.scale(_loc6_.scaleX,_loc6_.scaleY);
                        }
                        if(_loc6_.o != 0)
                        {
                           _loc13_.rotate(_loc6_.o * C.pi_180);
                        }
                        _loc13_.translate(_loc7_.width / 2 / _loc8_,_loc7_.height / 2 / _loc8_);
                     }
                     _loc13_.translate(_loc6_.x + _loc11_ + this.all_sx,_loc6_.y + _loc12_);
                     this.bm.draw(_loc7_,_loc13_,null,null,null,_loc8_ < 0.4 ? true : false);
                     _loc4_++;
                  }
                  _loc5_++;
               }
               if(param1 == _loc6_)
               {
                  Global.DrawRectangle(this.bm,_loc6_.x + this.all_sx,_loc6_.y,_loc7_.width,_loc7_.height,param2,1);
               }
            }
         }
      }
   }
}

