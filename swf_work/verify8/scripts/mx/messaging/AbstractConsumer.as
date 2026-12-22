package mx.messaging
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.logging.Log;
   import mx.messaging.channels.PollingChannel;
   import mx.messaging.events.ChannelEvent;
   import mx.messaging.events.ChannelFaultEvent;
   import mx.messaging.events.MessageEvent;
   import mx.messaging.events.MessageFaultEvent;
   import mx.messaging.messages.AcknowledgeMessage;
   import mx.messaging.messages.CommandMessage;
   import mx.messaging.messages.ErrorMessage;
   import mx.messaging.messages.IMessage;
   import mx.resources.IResourceManager;
   import mx.resources.ResourceManager;
   
   use namespace mx_internal;
   
   public class AbstractConsumer extends MessageAgent
   {
      
      private var _currentAttempt:int;
      
      private var _resubscribeTimer:Timer;
      
      protected var _shouldBeSubscribed:Boolean;
      
      private var _subscribeMsg:CommandMessage;
      
      private var resourceManager:IResourceManager = // method body index: 2698 method index: 3169
      ResourceManager.getInstance();
      
      private var _maxFrequency:uint = 0;
      
      private var _resubscribeAttempts:int = 5;
      
      private var _resubscribeInterval:int = 5000;
      
      private var _subscribed:Boolean;
      
      private var _timestamp:Number = -1;
      
      public function AbstractConsumer()
      {
         // method body index: 2698 method index: 3169
         super();
         _log = Log.getLogger("mx.messaging.Consumer");
         _agentType = "consumer";
      }
      
      override mx_internal function setClientId(param1:String) : void
      {
         // method body index: 2699 method index: 3170
         var _loc2_:Boolean = false;
         if(super.clientId != param1)
         {
            _loc2_ = false;
            if(this.subscribed)
            {
               this.unsubscribe();
               _loc2_ = true;
            }
            super.mx_internal::setClientId(param1);
            if(_loc2_)
            {
               this.subscribe(param1);
            }
         }
      }
      
      override public function set destination(param1:String) : void
      {
         // method body index: 2700 method index: 3171
         var _loc2_:Boolean = false;
         if(destination != param1)
         {
            _loc2_ = false;
            if(this.subscribed)
            {
               this.unsubscribe();
               _loc2_ = true;
            }
            super.destination = param1;
            if(_loc2_)
            {
               this.subscribe();
            }
         }
      }
      
      public function get maxFrequency() : uint
      {
         // method body index: 2701 method index: 3172
         return this._maxFrequency;
      }
      
      public function set maxFrequency(param1:uint) : void
      {
         // method body index: 2702 method index: 3173
         var _loc2_:PropertyChangeEvent = PropertyChangeEvent.createUpdateEvent(this,"maxFrequency",this._maxFrequency,param1);
         this._maxFrequency = param1;
         dispatchEvent(_loc2_);
      }
      
      public function get resubscribeAttempts() : int
      {
         // method body index: 2703 method index: 3174
         return this._resubscribeAttempts;
      }
      
      public function set resubscribeAttempts(param1:int) : void
      {
         // method body index: 2704 method index: 3175
         var _loc2_:PropertyChangeEvent = null;
         if(this._resubscribeAttempts != param1)
         {
            if(param1 == 0)
            {
               this.stopResubscribeTimer();
            }
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"resubscribeAttempts",this._resubscribeAttempts,param1);
            this._resubscribeAttempts = param1;
            dispatchEvent(_loc2_);
         }
      }
      
      public function get resubscribeInterval() : int
      {
         // method body index: 2705 method index: 3176
         return this._resubscribeInterval;
      }
      
      public function set resubscribeInterval(param1:int) : void
      {
         // method body index: 2706 method index: 3177
         var _loc2_:PropertyChangeEvent = null;
         var _loc3_:String = null;
         if(this._resubscribeInterval != param1)
         {
            if(param1 < 0)
            {
               _loc3_ = this.resourceManager.getString("messaging","resubscribeIntervalNegative");
               throw new ArgumentError(_loc3_);
            }
            if(param1 == 0)
            {
               this.stopResubscribeTimer();
            }
            else if(this._resubscribeTimer != null)
            {
               this._resubscribeTimer.delay = param1;
            }
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"resubscribeInterval",this._resubscribeInterval,param1);
            this._resubscribeInterval = param1;
            dispatchEvent(_loc2_);
         }
      }
      
      public function get subscribed() : Boolean
      {
         // method body index: 2707 method index: 3178
         return this._subscribed;
      }
      
      protected function setSubscribed(param1:Boolean) : void
      {
         // method body index: 2708 method index: 3179
         var _loc2_:PropertyChangeEvent = null;
         if(this._subscribed != param1)
         {
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"subscribed",this._subscribed,param1);
            this._subscribed = param1;
            if(this._subscribed)
            {
               ConsumerMessageDispatcher.getInstance().registerSubscription(this);
               if(channelSet != null && channelSet.currentChannel != null && channelSet.currentChannel is PollingChannel)
               {
                  PollingChannel(channelSet.currentChannel).enablePolling();
               }
            }
            else
            {
               ConsumerMessageDispatcher.getInstance().unregisterSubscription(this);
               if(channelSet != null && channelSet.currentChannel != null && channelSet.currentChannel is PollingChannel)
               {
                  PollingChannel(channelSet.currentChannel).disablePolling();
               }
            }
            dispatchEvent(_loc2_);
         }
      }
      
      public function get timestamp() : Number
      {
         // method body index: 2709 method index: 3180
         return this._timestamp;
      }
      
      public function set timestamp(param1:Number) : void
      {
         // method body index: 2710 method index: 3181
         var _loc2_:PropertyChangeEvent = null;
         if(this._timestamp != param1)
         {
            _loc2_ = PropertyChangeEvent.createUpdateEvent(this,"timestamp",this._timestamp,param1);
            this._timestamp = param1;
            dispatchEvent(_loc2_);
         }
      }
      
      override public function acknowledge(param1:AcknowledgeMessage, param2:IMessage) : void
      {
         // method body index: 2711 method index: 3182
         var _loc3_:CommandMessage = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:IMessage = null;
         if(_disconnectBarrier)
         {
            return;
         }
         if(!param1.headers[AcknowledgeMessage.ERROR_HINT_HEADER] && param2 is CommandMessage)
         {
            _loc3_ = param2 as CommandMessage;
            _loc4_ = int(_loc3_.operation);
            if(_loc4_ == CommandMessage.MULTI_SUBSCRIBE_OPERATION)
            {
               if(param2.headers.DSlastUnsub != null)
               {
                  _loc4_ = int(CommandMessage.UNSUBSCRIBE_OPERATION);
               }
               else
               {
                  _loc4_ = int(CommandMessage.SUBSCRIBE_OPERATION);
               }
            }
            switch(_loc4_)
            {
               case CommandMessage.UNSUBSCRIBE_OPERATION:
                  if(Log.isInfo())
                  {
                     _log.info("\'{0}\' {1} acknowledge for unsubscribe.",id,_agentType);
                  }
                  super.mx_internal::setClientId(null);
                  this.setSubscribed(false);
                  param1.clientId = null;
                  super.acknowledge(param1,param2);
                  break;
               case CommandMessage.SUBSCRIBE_OPERATION:
                  this.stopResubscribeTimer();
                  if(param1.timestamp > this._timestamp)
                  {
                     this._timestamp = param1.timestamp - 1;
                  }
                  if(Log.isInfo())
                  {
                     _log.info("\'{0}\' {1} acknowledge for subscribe. Client id \'{2}\' new timestamp {3}",id,_agentType,param1.clientId,this._timestamp);
                  }
                  super.mx_internal::setClientId(param1.clientId);
                  this.setSubscribed(true);
                  super.acknowledge(param1,param2);
                  break;
               case CommandMessage.POLL_OPERATION:
                  if(param1.body != null && param1.body is Array)
                  {
                     _loc5_ = param1.body as Array;
                     for each(_loc6_ in _loc5_)
                     {
                        this.messageHandler(MessageEvent.createEvent(MessageEvent.MESSAGE,_loc6_));
                     }
                  }
                  super.acknowledge(param1,param2);
            }
         }
         else
         {
            super.acknowledge(param1,param2);
         }
      }
      
      override public function disconnect() : void
      {
         // method body index: 2712 method index: 3183
         this._shouldBeSubscribed = false;
         this.stopResubscribeTimer();
         this.setSubscribed(false);
         super.disconnect();
      }
      
      override public function fault(param1:ErrorMessage, param2:IMessage) : void
      {
         // method body index: 2713 method index: 3184
         if(_disconnectBarrier)
         {
            return;
         }
         if(param1.headers[ErrorMessage.RETRYABLE_HINT_HEADER])
         {
            if(this._resubscribeTimer == null)
            {
               if(this._subscribeMsg != null && param1.correlationId == this._subscribeMsg.messageId)
               {
                  this._shouldBeSubscribed = false;
               }
               super.fault(param1,param2);
            }
         }
         else
         {
            super.fault(param1,param2);
         }
      }
      
      override public function channelConnectHandler(param1:ChannelEvent) : void
      {
         // method body index: 2714 method index: 3185
         super.channelConnectHandler(param1);
         if(connected && channelSet != null && channelSet.currentChannel != null && !channelSet.currentChannel.realtime && Log.isWarn())
         {
            _log.warn("\'{0}\' {1} connected over a non-realtime channel \'{2}\'" + " which means channel is not automatically receiving updates via polling or server push.",id,_agentType,channelSet.currentChannel.id);
         }
      }
      
      override public function channelDisconnectHandler(param1:ChannelEvent) : void
      {
         // method body index: 2715 method index: 3186
         this.setSubscribed(false);
         super.channelDisconnectHandler(param1);
         if(this._shouldBeSubscribed && !param1.rejected)
         {
            this.startResubscribeTimer();
         }
      }
      
      override public function channelFaultHandler(param1:ChannelFaultEvent) : void
      {
         // method body index: 2716 method index: 3187
         if(!param1.channel.connected)
         {
            this.setSubscribed(false);
         }
         super.channelFaultHandler(param1);
         if(this._shouldBeSubscribed && !param1.rejected && !param1.channel.connected)
         {
            this.startResubscribeTimer();
         }
      }
      
      public function receive(param1:Number = 0) : void
      {
         // method body index: 2717 method index: 3188
         var _loc2_:CommandMessage = null;
         if(clientId != null)
         {
            _loc2_ = new CommandMessage();
            _loc2_.operation = CommandMessage.POLL_OPERATION;
            _loc2_.destination = destination;
            internalSend(_loc2_);
         }
      }
      
      public function subscribe(param1:String = null) : void
      {
         // method body index: 2718 method index: 3189
         var _loc2_:Boolean = param1 != null && super.clientId != param1 ? true : false;
         if(this.subscribed && _loc2_)
         {
            this.unsubscribe();
         }
         this.stopResubscribeTimer();
         this._shouldBeSubscribed = true;
         if(_loc2_)
         {
            super.mx_internal::setClientId(param1);
         }
         if(Log.isInfo())
         {
            _log.info("\'{0}\' {1} subscribe.",id,_agentType);
         }
         this._subscribeMsg = this.buildSubscribeMessage();
         internalSend(this._subscribeMsg);
      }
      
      public function unsubscribe(param1:Boolean = false) : void
      {
         // method body index: 2719 method index: 3190
         this._shouldBeSubscribed = false;
         if(this.subscribed)
         {
            if(channelSet != null)
            {
               channelSet.removeEventListener(destination,this.messageHandler);
            }
            if(Log.isInfo())
            {
               _log.info("\'{0}\' {1} unsubscribe.",id,_agentType);
            }
            internalSend(this.buildUnsubscribeMessage(param1));
         }
         else
         {
            this.stopResubscribeTimer();
         }
      }
      
      mx_internal function messageHandler(param1:MessageEvent) : void
      {
         // method body index: 2720 method index: 3191
         var _loc3_:CommandMessage = null;
         var _loc2_:IMessage = param1.message;
         if(_loc2_ is CommandMessage)
         {
            _loc3_ = _loc2_ as CommandMessage;
            switch(_loc3_.operation)
            {
               case CommandMessage.SUBSCRIPTION_INVALIDATE_OPERATION:
                  this.setSubscribed(false);
                  break;
               default:
                  if(Log.isWarn())
                  {
                     _log.warn("\'{0}\' received a CommandMessage \'{1}\' that could not be handled.",id,CommandMessage.getOperationAsString(_loc3_.operation));
                  }
            }
            return;
         }
         if(_loc2_.timestamp > this._timestamp)
         {
            this._timestamp = _loc2_.timestamp;
         }
         if(_loc2_ is ErrorMessage)
         {
            dispatchEvent(MessageFaultEvent.createEvent(ErrorMessage(_loc2_)));
         }
         else
         {
            dispatchEvent(MessageEvent.createEvent(MessageEvent.MESSAGE,_loc2_));
         }
      }
      
      protected function buildSubscribeMessage() : CommandMessage
      {
         // method body index: 2721 method index: 3192
         var _loc1_:CommandMessage = new CommandMessage();
         _loc1_.operation = CommandMessage.SUBSCRIBE_OPERATION;
         _loc1_.clientId = clientId;
         _loc1_.destination = destination;
         if(this.maxFrequency > 0)
         {
            _loc1_.headers[CommandMessage.MAX_FREQUENCY_HEADER] = this.maxFrequency;
         }
         return _loc1_;
      }
      
      protected function buildUnsubscribeMessage(param1:Boolean) : CommandMessage
      {
         // method body index: 2722 method index: 3193
         var _loc2_:CommandMessage = new CommandMessage();
         _loc2_.operation = CommandMessage.UNSUBSCRIBE_OPERATION;
         _loc2_.clientId = clientId;
         _loc2_.destination = destination;
         if(param1)
         {
            _loc2_.headers[CommandMessage.PRESERVE_DURABLE_HEADER] = param1;
         }
         return _loc2_;
      }
      
      protected function resubscribe(param1:TimerEvent) : void
      {
         // method body index: 2723 method index: 3194
         var _loc2_:ErrorMessage = null;
         if(this._resubscribeAttempts != -1 && this._currentAttempt >= this._resubscribeAttempts)
         {
            this.stopResubscribeTimer();
            this._shouldBeSubscribed = false;
            _loc2_ = new ErrorMessage();
            _loc2_.faultCode = "Client.Error.Subscribe";
            _loc2_.faultString = this.resourceManager.getString("messaging","consumerSubscribeError");
            _loc2_.faultDetail = this.resourceManager.getString("messaging","failedToSubscribe");
            _loc2_.correlationId = this._subscribeMsg.messageId;
            this.fault(_loc2_,this._subscribeMsg);
            return;
         }
         if(Log.isDebug())
         {
            _log.debug("\'{0}\' {1} trying to resubscribe.",id,_agentType);
         }
         this._resubscribeTimer.delay = this._resubscribeInterval;
         ++this._currentAttempt;
         internalSend(this._subscribeMsg,false);
      }
      
      protected function startResubscribeTimer() : void
      {
         // method body index: 2724 method index: 3195
         if(this._shouldBeSubscribed && this._resubscribeTimer == null)
         {
            if(this._resubscribeAttempts != 0 && this._resubscribeInterval > 0)
            {
               if(Log.isDebug())
               {
                  _log.debug("\'{0}\' {1} starting resubscribe timer.",id,_agentType);
               }
               this._resubscribeTimer = new Timer(1);
               this._resubscribeTimer.addEventListener(TimerEvent.TIMER,this.resubscribe);
               this._resubscribeTimer.start();
               this._currentAttempt = 0;
            }
         }
      }
      
      protected function stopResubscribeTimer() : void
      {
         // method body index: 2725 method index: 3196
         if(this._resubscribeTimer != null)
         {
            if(Log.isDebug())
            {
               _log.debug("\'{0}\' {1} stopping resubscribe timer.",id,_agentType);
            }
            this._resubscribeTimer.removeEventListener(TimerEvent.TIMER,this.resubscribe);
            this._resubscribeTimer.reset();
            this._resubscribeTimer = null;
         }
      }
   }
}

