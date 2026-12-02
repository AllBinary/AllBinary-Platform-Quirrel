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
// package org.allbinary.input.motion.gesture.observer

::ResolveCompleteMotionGestureListener <- class(::JObject) {
    static jclassname = "ResolveCompleteMotionGestureListener";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " CompleteMotionGestureListenerInterface ";
    logUtil = null;

    function initFields_ResolveCompleteMotionGestureListener() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_ResolveCompleteMotionGestureListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResolveCompleteMotionGestureListener();
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3("MotionGesture to CompleteMotionGesture Reciever", this, commonStrings.CONSTRUCTOR);
        ::CompleteMotionGestureInputEventHandler.getInstance_0().addListener_1(::GameKeyFromMotionGestureEventListener().jinit_GameKeyFromMotionGestureEventListener_0());
        return this;
    }
    

    function onMotionGestureCompleted_1(list) {
        local configuration = ::MotionGestureConfigurationFactory.getInstance_0();
        local commandActionsList = configuration.getAssociateCommandActionsList_0();
        local size = commandActionsList.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            local association = commandActionsList.objectArray[index];
            if ((association.isMotionGestureArrayEquals_1(list) == true)) {
                local completeMotionGestureInputEvent = association.getCommandAction_0();
                ::CompleteMotionGestureInputEventHandler.getInstance_0().fireEvent_1(completeMotionGestureInputEvent);
                break;
            }
        }
    }
}


