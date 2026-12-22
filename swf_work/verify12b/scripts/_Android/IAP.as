package _Android
{
   import Data.*;
   import _common.*;
   import com.milkmangames.nativeextensions.android.*;
   import com.milkmangames.nativeextensions.android.events.*;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class IAP
   {
      
      public static var storeLastTrialTime:uint;
      
      // method body index: 379 method index: 379
      public static const C_to:String = // method body index: 379 method index: 379
      ">";
      
      public static const C_to_zero:String = // method body index: 379 method index: 379
      "!!!";
      
      public static const C_drop:String = // method body index: 379 method index: 379
      "!!!";
      
      public static const C_stop:String = // method body index: 379 method index: 379
      "!";
      
      public static const C_ally:String = // method body index: 379 method index: 379
      "@";
      
      public static const C_AD:String = // method body index: 379 method index: 379
      "x";
      
      public static const C_mult:String = // method body index: 379 method index: 379
      "x";
      
      public static const C_rise:String = // method body index: 379 method index: 379
      "+";
      
      public static const rate_link:String = // method body index: 379 method index: 379
      "market://details?id=air.com.martialstudio.herofighterx1";
      
      public static var android_version:Boolean = // method body index: 379 method index: 379
      true;
      
      private static const PUBLIC_KEY:String = // method body index: 379 method index: 379
      "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAxq9Sq2OemjopI3KY+4K1825gwC9w1UUtnJ4GCtlcWMQBlS5alaZO4BdwpQqzql3agUDmP8SxTzVFYui/jtbn5/QuvIdQqkN3Xn+6T4yb9xQXAU0sC7HaAzUb/QnwG6k8Q5pOyuDPVT+AUjvjLGIJCDHUgFDml13uOAv+Z581ALu9waTCUb21Ng/xv2YtCa/TxtANSOi+ZFjBM3HYfT/0F1L6J0UZoWnLkQuELwl7AJyNiCq5z21zNKt9C9mjL46iz0kaschm88Nt6R4kbIFgOncLIvoNly5N2f4B3KkhMrd1REbBrBTiyKQ8801+0M9kTSB5ETGBwf8mUe2odKauWQIDAQAB";
      
      public static var newPurchasedItems:Array = // method body index: 379 method index: 379
      [];
      
      public static var newPurchasedTransactionID:Array = // method body index: 379 method index: 379
      [];
      
      public static var newPurchasedOriginalTransactionID:Array = // method body index: 379 method index: 379
      [];
      
      public static var price_tag:Array = // method body index: 379 method index: 379
      [];
      
      public static const full_version_upgrade:String = // method body index: 379 method index: 379
      "full_version_upgrade";
      
      public static const gem_100:String = // method body index: 379 method index: 379
      "100_gems";
      
      public static const gem_450:String = // method body index: 379 method index: 379
      "450_gems";
      
      public static const gem_1000:String = // method body index: 379 method index: 379
      "1000_gems";
      
      public static const gem_2000:String = // method body index: 379 method index: 379
      "2000_gems";
      
      public static var productIdList:Vector.<String> = // method body index: 379 method index: 379
      new Vector.<String>();
      
      public static var storeLoaded:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var storeListenersAdded:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var storeConnecting:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var storeLastTrialNum:int = // method body index: 379 method index: 379
      0;
      
      public static var storePurchasing:String = // method body index: 379 method index: 379
      null;
      
      public static var storePurchasingError:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var restoringPurchase:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var restorePurchaseError:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var restorePurchaseDone:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var showerror:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var errorMessage:String = // method body index: 379 method index: 379
      null;
      
      public static var Already_full_version:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var fake:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var ServiceUnsupported:Boolean = // method body index: 379 method index: 379
      false;
      
      public static var ServiceReady:Boolean = // method body index: 379 method index: 379
      false;
      
      public function IAP()
      {
         // method body index: 403 method index: 403
         super();
      }
      
      public static function InitStore() : void
      {
         // method body index: 380 method index: 380
         productIdList.push(full_version_upgrade);
         productIdList.push(gem_100);
         productIdList.push(gem_450);
         productIdList.push(gem_1000);
         productIdList.push(gem_2000);
         if(!AndroidIAB.isSupported())
         {
            trace("Android Billing iOS purchases is not supported on this platform.");
            return;
         }
         trace("initializing StoreKit..");
         AndroidIAB.create();
         trace("StoreKit Initialized.");
         AddStoreListeners();
         LoadStoreItems();
      }
      
      public static function StoreIsSupported() : Boolean
      {
         // method body index: 381 method index: 381
         return AndroidIAB.isSupported();
      }
      
      public static function StoreIsAvailable() : Boolean
      {
         // method body index: 382 method index: 382
         return Boolean(AndroidIAB.isSupported()) && !ServiceUnsupported;
      }
      
      public static function AddStoreListeners() : void
      {
         // method body index: 383 method index: 383
         AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.SERVICE_READY,onServiceReady);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.SERVICE_NOT_SUPPORTED,onServiceUnsupported);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.PURCHASE_SUCCEEDED,onPurchaseSuccess);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.PURCHASE_FAILED,onPurchaseFailed);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.INVENTORY_LOADED,onInventoryLoaded);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.LOAD_INVENTORY_FAILED,onInventoryFailed);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.CONSUME_SUCCEEDED,onConsumed);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.CONSUME_FAILED,onConsumeFailed);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingEvent.ITEM_DETAILS_LOADED,onItemDetails);
         AndroidIAB.androidIAB.addEventListener(AndroidBillingErrorEvent.ITEM_DETAILS_FAILED,onDetailsFailed);
         storeListenersAdded = true;
      }
      
      private static function onServiceUnsupported(param1:AndroidBillingEvent) : void
      {
         // method body index: 384 method index: 384
         ServiceUnsupported = false;
         trace("billing service not supported.");
      }
      
      private static function onServiceReady(param1:AndroidBillingEvent) : void
      {
         // method body index: 385 method index: 385
         ServiceReady = true;
         loadItemDetails();
      }
      
      public static function LoadStoreItems() : void
      {
         // method body index: 386 method index: 386
         ++storeLastTrialNum;
         storeLastTrialTime = getTimer();
         storeConnecting = true;
         trace("connecting store...");
         if(!ServiceReady)
         {
            AndroidIAB.androidIAB.startBillingService(PUBLIC_KEY);
         }
         else
         {
            loadItemDetails();
         }
      }
      
      public static function loadItemDetails() : void
      {
         // method body index: 387 method index: 387
         trace("Loading item details for " + productIdList.join(","));
         AndroidIAB.androidIAB.loadItemDetails(productIdList);
         trace("Waiting for item details...");
      }
      
      private static function onItemDetails(param1:AndroidBillingEvent) : void
      {
         // method body index: 388 method index: 388
         var _loc2_:AndroidItemDetails = null;
         storeConnecting = false;
         trace("products loaded.");
         trace("details: [" + param1.itemDetails.length + "]=" + param1.itemDetails.join(","));
         for each(_loc2_ in param1.itemDetails)
         {
            if(_loc2_.itemId == full_version_upgrade)
            {
               price_tag[0] = _loc2_.price;
            }
            if(_loc2_.itemId == gem_100)
            {
               price_tag[1] = _loc2_.price;
            }
            if(_loc2_.itemId == gem_450)
            {
               price_tag[2] = _loc2_.price;
            }
            if(_loc2_.itemId == gem_1000)
            {
               price_tag[3] = _loc2_.price;
            }
            if(_loc2_.itemId == gem_2000)
            {
               price_tag[4] = _loc2_.price;
            }
            trace("item id:" + _loc2_.itemId);
            trace("title:" + _loc2_.title);
            trace("description:" + _loc2_.description);
            trace("price:" + _loc2_.price);
         }
         AndroidIAB.androidIAB.loadPlayerInventory();
      }
      
      private static function onDetailsFailed(param1:AndroidBillingErrorEvent) : void
      {
         // method body index: 389 method index: 389
         storeConnecting = false;
         trace("Error loading details: " + param1.errorID + "/" + param1.text);
      }
      
      public static function onPurchaseSuccess(param1:AndroidBillingEvent) : void
      {
         // method body index: 390 method index: 390
         trace("Successful purchase of \'" + param1.itemId + "\'=" + param1.purchases[0]);
         newPurchasedItems.push(param1.itemId);
         newPurchasedTransactionID.push(param1.purchaseToken);
         newPurchasedOriginalTransactionID.push("");
         if(param1.itemId != full_version_upgrade || Global.isAdmin)
         {
            AndroidIAB.androidIAB.consumeItem(param1.itemId);
         }
         storePurchasing = null;
      }
      
      public static function onPurchaseFailed(param1:AndroidBillingErrorEvent) : void
      {
         // method body index: 391 method index: 391
         if(param1.errorID == AndroidBillingErrorID.ITEM_ALREADY_OWNED)
         {
            newPurchasedItems.push(param1.itemId);
            newPurchasedTransactionID.push("dummy");
            newPurchasedOriginalTransactionID.push("dummy");
            if(param1.itemId != full_version_upgrade || Global.isAdmin)
            {
               AndroidIAB.androidIAB.consumeItem(param1.itemId);
            }
         }
         trace("Failure purchasing \'" + param1.itemId + "\', reason:" + param1.text);
         storePurchasing = null;
         if(param1 != null)
         {
            trace("FAILED purchase=" + param1.itemId);
         }
      }
      
      public static function onPurchaseUserCancelled(param1:AndroidBillingErrorEvent) : void
      {
         // method body index: 392 method index: 392
         storePurchasing = null;
      }
      
      public static function PurchaseItem(param1:String, param2:int) : void
      {
         // method body index: 393 method index: 393
         trace("now purchase " + param1);
         if(!StoreIsSupported())
         {
            storePurchasing = null;
            storePurchasingError = true;
            showerror = true;
            errorMessage = "purchasenotsupport";
            return;
         }
         if(!StoreIsAvailable())
         {
            storePurchasing = null;
            storePurchasingError = true;
            showerror = true;
            errorMessage = "purchasenotavail";
            return;
         }
         AndroidIAB.androidIAB.purchaseItem(param1);
      }
      
      private static function onInventoryLoaded(param1:AndroidBillingEvent) : void
      {
         // method body index: 394 method index: 394
         var _loc2_:AndroidPurchase = null;
         trace("Inventory updated.");
         for each(_loc2_ in param1.purchases)
         {
            if(_loc2_.itemId == full_version_upgrade)
            {
               trace("already full version ");
               newPurchasedItems.push(_loc2_.itemId);
               newPurchasedTransactionID.push("dummy");
               newPurchasedOriginalTransactionID.push("dummy");
               if(Global.isAdmin)
               {
                  AndroidIAB.androidIAB.consumeItem(_loc2_.itemId);
               }
            }
            else
            {
               newPurchasedItems.push(_loc2_.itemId);
               newPurchasedTransactionID.push("dummy");
               newPurchasedOriginalTransactionID.push("dummy");
               AndroidIAB.androidIAB.consumeItem(_loc2_.itemId);
            }
         }
         storeLoaded = true;
         if(restoringPurchase)
         {
            restoringPurchase = false;
            restorePurchaseDone = true;
         }
      }
      
      private static function onInventoryFailed(param1:AndroidBillingErrorEvent) : void
      {
         // method body index: 395 method index: 395
         restoringPurchase = false;
         trace("Failed loading inventory: " + param1.errorID + "/" + param1.text);
      }
      
      public static function RestoreTransactions() : void
      {
         // method body index: 396 method index: 396
         restoringPurchase = true;
         restorePurchaseError = false;
         trace("requesting transaction restore...");
         AndroidIAB.androidIAB.loadPlayerInventory();
      }
      
      private static function onConsumed(param1:AndroidBillingEvent) : void
      {
         // method body index: 397 method index: 397
         trace("Did consume item:" + param1.itemId);
      }
      
      private static function onConsumeFailed(param1:AndroidBillingErrorEvent) : void
      {
         // method body index: 398 method index: 398
         trace("Consume spell failed:" + param1.errorID + "/" + param1.text);
      }
      
      public static function onProductDetailsFailed(param1:Event) : void
      {
         // method body index: 399 method index: 399
      }
      
      public static function onProductsLoaded(param1:Event) : void
      {
         // method body index: 400 method index: 400
      }
      
      public static function onTransactionsRestored(param1:Event) : void
      {
         // method body index: 401 method index: 401
      }
      
      public static function onTransactionRestoreFailed(param1:Event) : void
      {
         // method body index: 402 method index: 402
      }
   }
}

