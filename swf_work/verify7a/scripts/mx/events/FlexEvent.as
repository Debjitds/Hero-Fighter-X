package mx.events
{
   import flash.events.Event;
   import mx.core.mx_internal;
   
   use namespace mx_internal;
   
   public class FlexEvent extends Event
   {
      
      // method body index: 1384 method index: 1746
      mx_internal static const VERSION:String = // method body index: 1384 method index: 1746
      "4.6.0.23201";
      
      public static const ADD:String = // method body index: 1384 method index: 1746
      "add";
      
      public static const ADD_FOCUS_MANAGER:String = // method body index: 1384 method index: 1746
      "addFocusManager";
      
      public static const APPLICATION_COMPLETE:String = // method body index: 1384 method index: 1746
      "applicationComplete";
      
      public static const BUTTON_DOWN:String = // method body index: 1384 method index: 1746
      "buttonDown";
      
      public static const BACK_KEY_PRESSED:String = // method body index: 1384 method index: 1746
      "backKeyPressed";
      
      public static const CHANGE_END:String = // method body index: 1384 method index: 1746
      "changeEnd";
      
      public static const CHANGE_START:String = // method body index: 1384 method index: 1746
      "changeStart";
      
      public static const CHANGING:String = // method body index: 1384 method index: 1746
      "changing";
      
      public static const CREATION_COMPLETE:String = // method body index: 1384 method index: 1746
      "creationComplete";
      
      public static const CONTENT_CREATION_COMPLETE:String = // method body index: 1384 method index: 1746
      "contentCreationComplete";
      
      public static const CURSOR_UPDATE:String = // method body index: 1384 method index: 1746
      "cursorUpdate";
      
      public static const DATA_CHANGE:String = // method body index: 1384 method index: 1746
      "dataChange";
      
      public static const ENTER:String = // method body index: 1384 method index: 1746
      "enter";
      
      public static const ENTER_FRAME:String = // method body index: 1384 method index: 1746
      "flexEventEnterFrame";
      
      public static const ENTER_STATE:String = // method body index: 1384 method index: 1746
      "enterState";
      
      public static const EXIT_STATE:String = // method body index: 1384 method index: 1746
      "exitState";
      
      public static const FLEX_WINDOW_ACTIVATE:String = // method body index: 1384 method index: 1746
      "flexWindowActivate";
      
      public static const FLEX_WINDOW_DEACTIVATE:String = // method body index: 1384 method index: 1746
      "flexWindowDeactivate";
      
      public static const HIDE:String = // method body index: 1384 method index: 1746
      "hide";
      
      public static const IDLE:String = // method body index: 1384 method index: 1746
      "idle";
      
      public static const INIT_COMPLETE:String = // method body index: 1384 method index: 1746
      "initComplete";
      
      public static const INIT_PROGRESS:String = // method body index: 1384 method index: 1746
      "initProgress";
      
      public static const INITIALIZE:String = // method body index: 1384 method index: 1746
      "initialize";
      
      public static const INVALID:String = // method body index: 1384 method index: 1746
      "invalid";
      
      public static const LOADING:String = // method body index: 1384 method index: 1746
      "loading";
      
      public static const MENU_KEY_PRESSED:String = // method body index: 1384 method index: 1746
      "menuKeyPressed";
      
      public static const MUTED_CHANGE:String = // method body index: 1384 method index: 1746
      "mutedChange";
      
      public static const NAVIGATOR_STATE_LOADING:String = // method body index: 1384 method index: 1746
      "navigatorStateLoading";
      
      public static const NAVIGATOR_STATE_SAVING:String = // method body index: 1384 method index: 1746
      "navigatorStateSaving";
      
      public static const NEW_CHILD_APPLICATION:String = // method body index: 1384 method index: 1746
      "newChildApplication";
      
      public static const PREINITIALIZE:String = // method body index: 1384 method index: 1746
      "preinitialize";
      
      public static const PRELOADER_DONE:String = // method body index: 1384 method index: 1746
      "preloaderDone";
      
      public static const PRELOADER_DOC_FRAME_READY:String = // method body index: 1384 method index: 1746
      "preloaderDocFrameReady";
      
      public static const READY:String = // method body index: 1384 method index: 1746
      "ready";
      
      public static const RENDER:String = // method body index: 1384 method index: 1746
      "flexEventRender";
      
      public static const REMOVE:String = // method body index: 1384 method index: 1746
      "remove";
      
      public static const REPEAT:String = // method body index: 1384 method index: 1746
      "repeat";
      
      public static const REPEAT_END:String = // method body index: 1384 method index: 1746
      "repeatEnd";
      
      public static const REPEAT_START:String = // method body index: 1384 method index: 1746
      "repeatStart";
      
      public static const SELECTION_CHANGE:String = // method body index: 1384 method index: 1746
      "selectionChange";
      
      public static const SHOW:String = // method body index: 1384 method index: 1746
      "show";
      
      public static const STATE_CHANGE_COMPLETE:String = // method body index: 1384 method index: 1746
      "stateChangeComplete";
      
      public static const STATE_CHANGE_INTERRUPTED:String = // method body index: 1384 method index: 1746
      "stateChangeInterrupted";
      
      public static const TRANSFORM_CHANGE:String = // method body index: 1384 method index: 1746
      "transformChange";
      
      public static const TRANSITION_START:String = // method body index: 1384 method index: 1746
      "transitionStart";
      
      public static const TRANSITION_END:String = // method body index: 1384 method index: 1746
      "transitionEnd";
      
      public static const UPDATE_COMPLETE:String = // method body index: 1384 method index: 1746
      "updateComplete";
      
      public static const URL_CHANGED:String = // method body index: 1384 method index: 1746
      "urlChanged";
      
      public static const VALID:String = // method body index: 1384 method index: 1746
      "valid";
      
      public static const VALUE_COMMIT:String = // method body index: 1384 method index: 1746
      "valueCommit";
      
      public function FlexEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         // method body index: 1385 method index: 1747
         super(param1,param2,param3);
      }
      
      override public function clone() : Event
      {
         // method body index: 1386 method index: 1748
         return new FlexEvent(type,bubbles,cancelable);
      }
   }
}

