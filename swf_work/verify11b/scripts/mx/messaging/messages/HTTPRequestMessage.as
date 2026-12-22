package mx.messaging.messages
{
   public class HTTPRequestMessage extends AbstractMessage
   {
      
      // method body index: 2380 method index: 2843
      public static const CONTENT_TYPE_XML:String = // method body index: 2380 method index: 2843
      "application/xml";
      
      public static const CONTENT_TYPE_FORM:String = // method body index: 2380 method index: 2843
      "application/x-www-form-urlencoded";
      
      public static const CONTENT_TYPE_SOAP_XML:String = // method body index: 2380 method index: 2843
      "text/xml; charset=utf-8";
      
      public static const POST_METHOD:String = // method body index: 2380 method index: 2843
      "POST";
      
      public static const GET_METHOD:String = // method body index: 2380 method index: 2843
      "GET";
      
      public static const PUT_METHOD:String = // method body index: 2380 method index: 2843
      "PUT";
      
      public static const HEAD_METHOD:String = // method body index: 2380 method index: 2843
      "HEAD";
      
      public static const DELETE_METHOD:String = // method body index: 2380 method index: 2843
      "DELETE";
      
      public static const OPTIONS_METHOD:String = // method body index: 2380 method index: 2843
      "OPTIONS";
      
      public static const TRACE_METHOD:String = // method body index: 2380 method index: 2843
      "TRACE";
      
      private static const VALID_METHODS:String = // method body index: 2380 method index: 2843
      "POST,PUT,GET,HEAD,DELETE,OPTIONS,TRACE";
      
      public var contentType:String;
      
      public var httpHeaders:Object;
      
      public var recordHeaders:Boolean;
      
      public var url:String;
      
      private var _method:String;
      
      public function HTTPRequestMessage()
      {
         // method body index: 2381 method index: 2844
         super();
         this._method = GET_METHOD;
      }
      
      public function get method() : String
      {
         // method body index: 2382 method index: 2845
         return this._method;
      }
      
      public function set method(param1:String) : void
      {
         // method body index: 2383 method index: 2846
         this._method = param1;
      }
   }
}

