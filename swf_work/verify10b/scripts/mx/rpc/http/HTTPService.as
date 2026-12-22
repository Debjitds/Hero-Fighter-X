package mx.rpc.http
{
   import mx.core.mx_internal;
   import mx.messaging.ChannelSet;
   import mx.messaging.config.LoaderConfig;
   import mx.rpc.AbstractInvoker;
   import mx.rpc.AsyncRequest;
   import mx.rpc.AsyncToken;
   import mx.utils.URLUtil;
   
   use namespace mx_internal;
   
   public class HTTPService extends AbstractInvoker
   {
      
      // method body index: 3615 method index: 4086
      public static const RESULT_FORMAT_E4X:String = // method body index: 3615 method index: 4086
      "e4x";
      
      public static const RESULT_FORMAT_FLASHVARS:String = // method body index: 3615 method index: 4086
      "flashvars";
      
      public static const RESULT_FORMAT_OBJECT:String = // method body index: 3615 method index: 4086
      "object";
      
      public static const RESULT_FORMAT_ARRAY:String = // method body index: 3615 method index: 4086
      "array";
      
      public static const RESULT_FORMAT_TEXT:String = // method body index: 3615 method index: 4086
      "text";
      
      public static const RESULT_FORMAT_XML:String = // method body index: 3615 method index: 4086
      "xml";
      
      public static const CONTENT_TYPE_XML:String = // method body index: 3615 method index: 4086
      "application/xml";
      
      public static const CONTENT_TYPE_FORM:String = // method body index: 3615 method index: 4086
      "application/x-www-form-urlencoded";
      
      public static const DEFAULT_DESTINATION_HTTP:String = // method body index: 3615 method index: 4086
      "DefaultHTTP";
      
      public static const DEFAULT_DESTINATION_HTTPS:String = // method body index: 3615 method index: 4086
      "DefaultHTTPS";
      
      public static const ERROR_URL_REQUIRED:String = // method body index: 3615 method index: 4086
      "Client.URLRequired";
      
      public static const ERROR_DECODING:String = // method body index: 3615 method index: 4086
      "Client.CouldNotDecode";
      
      public static const ERROR_ENCODING:String = // method body index: 3615 method index: 4086
      "Client.CouldNotEncode";
      
      mx_internal var operation:AbstractOperation;
      
      public function HTTPService(param1:String = null, param2:String = null)
      {
         // method body index: 3616 method index: 4087
         super();
         this.operation = new HTTPOperation(this);
         this.operation.makeObjectsBindable = true;
         this.operation._rootURL = param1;
         if(param2 == null)
         {
            if(URLUtil.isHttpsURL(LoaderConfig.url))
            {
               this.asyncRequest.destination = DEFAULT_DESTINATION_HTTPS;
            }
            else
            {
               this.asyncRequest.destination = DEFAULT_DESTINATION_HTTP;
            }
         }
         else
         {
            this.asyncRequest.destination = param2;
            this.useProxy = true;
         }
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         // method body index: 3617 method index: 4088
         this.operation.addEventListener(param1,param2,param3,param4,param5);
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      override public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         // method body index: 3618 method index: 4089
         this.operation.removeEventListener(param1,param2,param3);
         super.removeEventListener(param1,param2,param3);
      }
      
      override mx_internal function set asyncRequest(param1:AsyncRequest) : void
      {
         // method body index: 3619 method index: 4090
         this.operation.asyncRequest = param1;
      }
      
      override mx_internal function get asyncRequest() : AsyncRequest
      {
         // method body index: 3620 method index: 4091
         return this.operation.asyncRequest;
      }
      
      public function get channelSet() : ChannelSet
      {
         // method body index: 3621 method index: 4092
         return this.asyncRequest.channelSet;
      }
      
      public function set channelSet(param1:ChannelSet) : void
      {
         // method body index: 3622 method index: 4093
         this.useProxy = true;
         this.asyncRequest.channelSet = param1;
      }
      
      public function get contentType() : String
      {
         // method body index: 3623 method index: 4094
         return this.operation.contentType;
      }
      
      public function set contentType(param1:String) : void
      {
         // method body index: 3624 method index: 4095
         this.operation.contentType = param1;
      }
      
      public function get concurrency() : String
      {
         // method body index: 3625 method index: 4096
         return this.operation.concurrency;
      }
      
      public function set concurrency(param1:String) : void
      {
         // method body index: 3626 method index: 4097
         this.operation.concurrency = param1;
      }
      
      public function get destination() : String
      {
         // method body index: 3627 method index: 4098
         return this.asyncRequest.destination;
      }
      
      public function set destination(param1:String) : void
      {
         // method body index: 3628 method index: 4099
         this.useProxy = true;
         this.asyncRequest.destination = param1;
      }
      
      override public function get makeObjectsBindable() : Boolean
      {
         // method body index: 3629 method index: 4100
         return this.operation.makeObjectsBindable;
      }
      
      override public function set makeObjectsBindable(param1:Boolean) : void
      {
         // method body index: 3630 method index: 4101
         this.operation.makeObjectsBindable = param1;
      }
      
      public function get headers() : Object
      {
         // method body index: 3631 method index: 4102
         return this.operation.headers;
      }
      
      public function set headers(param1:Object) : void
      {
         // method body index: 3632 method index: 4103
         this.operation.headers = param1;
      }
      
      public function get method() : String
      {
         // method body index: 3633 method index: 4104
         return this.operation.method;
      }
      
      public function set method(param1:String) : void
      {
         // method body index: 3634 method index: 4105
         this.operation.method = param1;
      }
      
      public function get request() : Object
      {
         // method body index: 3635 method index: 4106
         return this.operation.request;
      }
      
      public function set request(param1:Object) : void
      {
         // method body index: 3636 method index: 4107
         this.operation.request = param1;
      }
      
      public function get resultFormat() : String
      {
         // method body index: 3637 method index: 4108
         return this.operation.resultFormat;
      }
      
      public function set resultFormat(param1:String) : void
      {
         // method body index: 3638 method index: 4109
         this.operation.resultFormat = param1;
      }
      
      public function get rootURL() : String
      {
         // method body index: 3639 method index: 4110
         return this.operation.rootURL;
      }
      
      public function set rootURL(param1:String) : void
      {
         // method body index: 3640 method index: 4111
         this.operation.rootURL = param1;
      }
      
      public function get showBusyCursor() : Boolean
      {
         // method body index: 3641 method index: 4112
         return this.operation.showBusyCursor;
      }
      
      public function set showBusyCursor(param1:Boolean) : void
      {
         // method body index: 3642 method index: 4113
         this.operation.showBusyCursor = param1;
      }
      
      public function get serializationFilter() : SerializationFilter
      {
         // method body index: 3643 method index: 4114
         return this.operation.serializationFilter;
      }
      
      public function set serializationFilter(param1:SerializationFilter) : void
      {
         // method body index: 3644 method index: 4115
         this.operation.serializationFilter = param1;
      }
      
      public function get url() : String
      {
         // method body index: 3645 method index: 4116
         return this.operation.url;
      }
      
      public function set url(param1:String) : void
      {
         // method body index: 3646 method index: 4117
         this.operation.url = param1;
      }
      
      public function get useProxy() : Boolean
      {
         // method body index: 3647 method index: 4118
         return this.operation.useProxy;
      }
      
      public function set useProxy(param1:Boolean) : void
      {
         // method body index: 3648 method index: 4119
         this.operation.useProxy = param1;
      }
      
      public function get xmlDecode() : Function
      {
         // method body index: 3649 method index: 4120
         return this.operation.xmlDecode;
      }
      
      public function set xmlDecode(param1:Function) : void
      {
         // method body index: 3650 method index: 4121
         this.operation.xmlDecode = param1;
      }
      
      public function get xmlEncode() : Function
      {
         // method body index: 3651 method index: 4122
         return this.operation.xmlEncode;
      }
      
      public function set xmlEncode(param1:Function) : void
      {
         // method body index: 3652 method index: 4123
         this.operation.xmlEncode = param1;
      }
      
      override public function get lastResult() : Object
      {
         // method body index: 3653 method index: 4124
         return this.operation.lastResult;
      }
      
      override public function clearResult(param1:Boolean = true) : void
      {
         // method body index: 3654 method index: 4125
         this.operation.clearResult(param1);
      }
      
      public function get requestTimeout() : int
      {
         // method body index: 3655 method index: 4126
         return this.asyncRequest.requestTimeout;
      }
      
      public function set requestTimeout(param1:int) : void
      {
         // method body index: 3656 method index: 4127
         if(this.asyncRequest.requestTimeout != param1)
         {
            this.asyncRequest.requestTimeout = param1;
            if(this.operation)
            {
               this.operation.requestTimeout = param1;
            }
         }
      }
      
      public function logout() : void
      {
         // method body index: 3657 method index: 4128
         this.asyncRequest.logout();
      }
      
      public function send(param1:Object = null) : AsyncToken
      {
         // method body index: 3658 method index: 4129
         if(param1 == null)
         {
            param1 = this.request;
         }
         return this.operation.sendBody(param1);
      }
      
      public function disconnect() : void
      {
         // method body index: 3659 method index: 4130
         this.asyncRequest.disconnect();
      }
      
      public function setCredentials(param1:String, param2:String, param3:String = null) : void
      {
         // method body index: 3660 method index: 4131
         this.asyncRequest.setCredentials(param1,param2,param3);
      }
      
      public function setRemoteCredentials(param1:String, param2:String, param3:String = null) : void
      {
         // method body index: 3661 method index: 4132
         this.asyncRequest.setRemoteCredentials(param1,param2,param3);
      }
      
      override public function cancel(param1:String = null) : AsyncToken
      {
         // method body index: 3662 method index: 4133
         return this.operation.cancel(param1);
      }
   }
}

import mx.core.mx_internal;
import mx.rpc.events.AbstractEvent;
import mx.rpc.http.AbstractOperation;
import mx.rpc.http.HTTPService;

use namespace mx_internal;

class HTTPOperation extends AbstractOperation
{
   
   private var httpService:HTTPService;
   
   public function HTTPOperation(param1:HTTPService, param2:String = null)
   {
      // method body index: 3664 method index: 4135
      super(null,param2);
      this.httpService = param1;
   }
   
   override mx_internal function dispatchRpcEvent(param1:AbstractEvent) : void
   {
      // method body index: 3665 method index: 4136
      if(hasEventListener(param1.type))
      {
         param1.callTokenResponders();
         if(!param1.isDefaultPrevented())
         {
            dispatchEvent(param1);
         }
      }
      else if(this.httpService != null)
      {
         this.httpService.mx_internal::dispatchRpcEvent(param1);
      }
      else
      {
         param1.callTokenResponders();
      }
   }
}
