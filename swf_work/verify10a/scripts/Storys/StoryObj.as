package Storys
{
   public class StoryObj
   {
      
      private static var i:int;
      
      public var id:Array = null;
      
      public var hp:int = 100;
      
      public var mp:int = 0;
      
      public var mmp:int = 0;
      
      public var times:int = 1;
      
      public var allowsom:Boolean = true;
      
      public var n:String = null;
      
      public var wk:String = null;
      
      public var lie_invincible:Boolean = false;
      
      public var facing:int;
      
      public var x1:int;
      
      public var x:int;
      
      public var y:int = 0;
      
      public var z:int;
      
      public var zr:int = 0;
      
      public var a:String = null;
      
      public var h:String = null;
      
      public var po:String = null;
      
      public var ratio:Array = null;
      
      public var grp:int = 0;
      
      public var bossGrp:int = -1;
      
      public var isBoss:Boolean = false;
      
      public var toHire:Boolean = false;
      
      public function StoryObj()
      {
         // method body index: 141 method index: 141
         super();
      }
      
      public function LoadObj(param1:XML) : void
      {
         // method body index: 142 method index: 142
         if(param1.id.length() > 0)
         {
            this.id = new Array();
            i = 0;
            while(i < param1.id.length())
            {
               this.id.push(param1.id[i].toString());
               ++i;
            }
         }
         if(param1.hp.length() > 0)
         {
            this.hp = new int(param1.hp);
         }
         else
         {
            this.hp = 100;
         }
         if(param1.nosom.length() > 0)
         {
            this.allowsom = false;
         }
         else
         {
            this.allowsom = true;
         }
         if(param1.mp.length() > 0)
         {
            this.mp = new int(param1.mp);
         }
         else
         {
            this.mp = 0;
         }
         if(param1.mmp.length() > 0)
         {
            this.mmp = new int(param1.mmp);
         }
         else
         {
            this.mmp = 0;
         }
         if(param1.h.length() > 0)
         {
            this.h = param1.h.toString();
         }
         else
         {
            this.h = null;
         }
         if(param1.n.length() > 0)
         {
            this.n = param1.n.toString();
         }
         else
         {
            this.n = null;
         }
         if(param1.po.length() > 0)
         {
            this.po = param1.po.toString();
         }
         else
         {
            this.po = null;
         }
         if(param1.a.length() > 0)
         {
            this.a = param1.a.toString();
         }
         else
         {
            this.a = null;
         }
         if(param1.times.length() > 0)
         {
            this.times = new int(param1.times);
         }
         else
         {
            this.times = 1;
         }
         if(param1.facing.length() > 0)
         {
            this.facing = new int(param1.facing);
         }
         else
         {
            this.facing = 1;
         }
         this.x = new int(param1.x);
         if(param1.x1.length() > 0)
         {
            this.x1 = new int(param1.x1);
         }
         else
         {
            this.x1 = 0;
         }
         this.z = new int(param1.z);
         if(param1.y.length() > 0)
         {
            this.y = new int(param1.y);
         }
         else
         {
            this.y = 0;
         }
         if(param1.zr.length() > 0)
         {
            this.zr = new int(param1.zr);
         }
         if(param1.grp.length() > 0)
         {
            this.grp = new int(param1.grp);
         }
         if(param1.bossGrp.length() > 0)
         {
            this.bossGrp = new int(param1.bossGrp);
         }
         if(param1.toHire.length() > 0)
         {
            this.toHire = true;
         }
         else
         {
            this.toHire = false;
         }
         if(param1.linv.length() > 0)
         {
            this.lie_invincible = true;
         }
         else
         {
            this.lie_invincible = false;
         }
         if(param1.wk.length() > 0)
         {
            this.wk = param1.wk.toString();
            this.a = param1.wk.toString();
            this.hp = 50;
            this.allowsom = false;
            if(param1.hp.length() > 0)
            {
               this.hp = new int(param1.hp);
            }
         }
         else if(param1.wks.length() > 0)
         {
            this.wk = param1.wks.toString();
            this.a = param1.wks.toString();
            this.hp = 50;
            this.allowsom = true;
            if(param1.hp.length() > 0)
            {
               this.hp = new int(param1.hp);
            }
         }
         else
         {
            this.wk = null;
         }
         if(this.x == 0)
         {
            if(this.facing == 0)
            {
               this.x = 1;
            }
            else
            {
               this.x = -1;
            }
         }
         if(param1.ratio.length() > 0)
         {
            this.ratio = new Array();
            i = 0;
            while(i < param1.ratio.length())
            {
               this.ratio.push(new Number(param1.ratio[i]));
               ++i;
            }
         }
      }
   }
}

