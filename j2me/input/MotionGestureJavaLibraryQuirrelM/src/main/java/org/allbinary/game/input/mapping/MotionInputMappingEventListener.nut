/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping

::MotionInputMappingEventListener <- class(::JObject) {
    static jclassname = "MotionInputMappingEventListener";
    static jpackage = "org.allbinary.game.input.mapping";
    static jinterfaces = " InputMappingEventListenerInterface ";

    function initFields_MotionInputMappingEventListener() {
    }

    function jinit_MotionInputMappingEventListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionInputMappingEventListener();
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onInputMappingEvent_1(inputMappingEvent) {
        ::GameKeyCompleteMotionGestureInputEventFactory.getInstance_0().updateAll_0();
        ::BasicTouchInputFactory.getInstance_0().updateAll_1(inputMappingEvent.getInputToGameKeyMapping_0());
    }
}


