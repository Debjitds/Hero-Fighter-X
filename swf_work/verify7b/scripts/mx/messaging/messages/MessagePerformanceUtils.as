package mx.messaging.messages
{
   public class MessagePerformanceUtils
   {
      
      // method body index: 979 method index: 1096
      public static const MPI_HEADER_IN:String = // method body index: 979 method index: 1096
      "DSMPII";
      
      public static const MPI_HEADER_OUT:String = // method body index: 979 method index: 1096
      "DSMPIO";
      
      public static const MPI_HEADER_PUSH:String = // method body index: 979 method index: 1096
      "DSMPIP";
      
      public var mpii:MessagePerformanceInfo;
      
      public var mpio:MessagePerformanceInfo;
      
      public var mpip:MessagePerformanceInfo;
      
      public function MessagePerformanceUtils(param1:Object)
      {
         // method body index: 980 method index: 1097
         super();
         this.mpii = param1.headers[MPI_HEADER_IN] as MessagePerformanceInfo;
         this.mpio = param1.headers[MPI_HEADER_OUT] as MessagePerformanceInfo;
         if(this.mpio == null || this.mpii == null && param1.headers[MPI_HEADER_PUSH] == null)
         {
            throw new Error("Message is missing MPI headers.  Verify that all participants have it enabled.");
         }
         if(this.pushedMessageFlag)
         {
            this.mpip = param1.headers[MPI_HEADER_PUSH] as MessagePerformanceInfo;
         }
      }
      
      public function get totalTime() : Number
      {
         // method body index: 981 method index: 1098
         if(this.mpii == null)
         {
            return 0;
         }
         return this.mpio.receiveTime - this.mpii.sendTime;
      }
      
      public function get serverProcessingTime() : Number
      {
         // method body index: 982 method index: 1099
         if(this.pushedMessageFlag)
         {
            return this.mpip.serverPrePushTime - this.mpip.receiveTime;
         }
         return this.mpio.sendTime - this.mpii.receiveTime;
      }
      
      public function get serverPrePushTime() : Number
      {
         // method body index: 983 method index: 1100
         if(this.mpii == null)
         {
            return 0;
         }
         if(this.mpii.serverPrePushTime == 0)
         {
            return this.serverProcessingTime;
         }
         return this.mpii.serverPrePushTime - this.mpii.receiveTime;
      }
      
      public function get serverAdapterTime() : Number
      {
         // method body index: 984 method index: 1101
         if(this.pushedMessageFlag)
         {
            if(this.mpip == null)
            {
               return 0;
            }
            if(this.mpip.serverPreAdapterTime == 0 || this.mpip.serverPostAdapterTime == 0)
            {
               return 0;
            }
            return this.mpip.serverPostAdapterTime - this.mpip.serverPreAdapterTime;
         }
         if(this.mpii == null)
         {
            return 0;
         }
         if(this.mpii.serverPreAdapterTime == 0 || this.mpii.serverPostAdapterTime == 0)
         {
            return 0;
         }
         return this.mpii.serverPostAdapterTime - this.mpii.serverPreAdapterTime;
      }
      
      public function get serverAdapterExternalTime() : Number
      {
         // method body index: 985 method index: 1102
         if(this.pushedMessageFlag)
         {
            if(this.mpip == null)
            {
               return 0;
            }
            if(this.mpip.serverPreAdapterExternalTime == 0 || this.mpip.serverPostAdapterExternalTime == 0)
            {
               return 0;
            }
            return this.mpip.serverPostAdapterExternalTime - this.mpip.serverPreAdapterExternalTime;
         }
         if(this.mpii == null)
         {
            return 0;
         }
         if(this.mpii.serverPreAdapterExternalTime == 0 || this.mpii.serverPostAdapterExternalTime == 0)
         {
            return 0;
         }
         return this.mpii.serverPostAdapterExternalTime - this.mpii.serverPreAdapterExternalTime;
      }
      
      public function get serverPollDelay() : Number
      {
         // method body index: 986 method index: 1103
         if(this.mpip == null)
         {
            return 0;
         }
         if(this.mpip.serverPrePushTime == 0 || this.mpio.sendTime == 0)
         {
            return 0;
         }
         return this.mpio.sendTime - this.mpip.serverPrePushTime;
      }
      
      public function get serverNonAdapterTime() : Number
      {
         // method body index: 987 method index: 1104
         return this.serverProcessingTime - this.serverAdapterTime;
      }
      
      public function get networkRTT() : Number
      {
         // method body index: 988 method index: 1105
         if(!this.pushedMessageFlag)
         {
            return this.totalTime - this.serverProcessingTime;
         }
         return 0;
      }
      
      public function get serverSendTime() : Number
      {
         // method body index: 989 method index: 1106
         return this.mpio.sendTime;
      }
      
      public function get clientReceiveTime() : Number
      {
         // method body index: 990 method index: 1107
         return this.mpio.receiveTime;
      }
      
      public function get messageSize() : int
      {
         // method body index: 991 method index: 1108
         if(this.mpii == null)
         {
            return 0;
         }
         return this.mpii.messageSize;
      }
      
      public function get responseMessageSize() : int
      {
         // method body index: 992 method index: 1109
         return this.mpio.messageSize;
      }
      
      public function get pushedMessageFlag() : Boolean
      {
         // method body index: 993 method index: 1110
         return this.mpio.pushedFlag;
      }
      
      public function get totalPushTime() : Number
      {
         // method body index: 994 method index: 1111
         return this.clientReceiveTime - this.originatingMessageSentTime - this.pushedOverheadTime;
      }
      
      public function get pushOneWayTime() : Number
      {
         // method body index: 995 method index: 1112
         return this.clientReceiveTime - this.serverSendTime;
      }
      
      public function get originatingMessageSentTime() : Number
      {
         // method body index: 996 method index: 1113
         return this.mpip.sendTime;
      }
      
      public function get originatingMessageSize() : Number
      {
         // method body index: 997 method index: 1114
         return this.mpip.messageSize;
      }
      
      public function prettyPrint() : String
      {
         // method body index: 998 method index: 1115
         var _loc1_:String = new String("");
         if(this.messageSize != 0)
         {
            _loc1_ += "Original message size(B): " + this.messageSize + "\n";
         }
         if(this.responseMessageSize != 0)
         {
            _loc1_ += "Response message size(B): " + this.responseMessageSize + "\n";
         }
         if(this.totalTime != 0)
         {
            _loc1_ += "Total time (s): " + this.totalTime / 1000 + "\n";
         }
         if(this.networkRTT != 0)
         {
            _loc1_ += "Network Roundtrip time (s): " + this.networkRTT / 1000 + "\n";
         }
         if(this.serverProcessingTime != 0)
         {
            _loc1_ += "Server processing time (s): " + this.serverProcessingTime / 1000 + "\n";
         }
         if(this.serverAdapterTime != 0)
         {
            _loc1_ += "Server adapter time (s): " + this.serverAdapterTime / 1000 + "\n";
         }
         if(this.serverNonAdapterTime != 0)
         {
            _loc1_ += "Server non-adapter time (s): " + this.serverNonAdapterTime / 1000 + "\n";
         }
         if(this.serverAdapterExternalTime != 0)
         {
            _loc1_ += "Server adapter external time (s): " + this.serverAdapterExternalTime / 1000 + "\n";
         }
         if(this.pushedMessageFlag)
         {
            _loc1_ += "PUSHED MESSAGE INFORMATION:\n";
            if(this.totalPushTime != 0)
            {
               _loc1_ += "Total push time (s): " + this.totalPushTime / 1000 + "\n";
            }
            if(this.pushOneWayTime != 0)
            {
               _loc1_ += "Push one way time (s): " + this.pushOneWayTime / 1000 + "\n";
            }
            if(this.originatingMessageSize != 0)
            {
               _loc1_ += "Originating Message size (B): " + this.originatingMessageSize + "\n";
            }
            if(this.serverPollDelay != 0)
            {
               _loc1_ += "Server poll delay (s): " + this.serverPollDelay / 1000 + "\n";
            }
         }
         return _loc1_;
      }
      
      private function get pushedOverheadTime() : Number
      {
         // method body index: 999 method index: 1116
         return this.mpip.overheadTime;
      }
   }
}

