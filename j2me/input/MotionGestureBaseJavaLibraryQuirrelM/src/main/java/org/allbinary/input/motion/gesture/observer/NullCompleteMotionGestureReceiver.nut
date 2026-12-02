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

::NullCompleteMotionGestureReceiver <- class(::JObject) {
    static jclassname = "NullCompleteMotionGestureReceiver";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " CompleteMotionGestureListenerInterface ";
    logUtil = null;

    function initFields_NullCompleteMotionGestureReceiver() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_NullCompleteMotionGestureReceiver_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullCompleteMotionGestureReceiver();
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3("Null Gesture Reciever", this, commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function onMotionGestureCompleted_1(list) {
    }
}


