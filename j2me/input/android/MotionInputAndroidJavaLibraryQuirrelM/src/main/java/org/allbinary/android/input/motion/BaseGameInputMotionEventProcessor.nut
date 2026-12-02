/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion

::BaseGameInputMotionEventProcessor <- class(::MotionEventProcessor) {
    static jclassname = "BaseGameInputMotionEventProcessor";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    commonStrings = null;
    gameMotionGestureListener = null;

    function initFields_BaseGameInputMotionEventProcessor() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_BaseGameInputMotionEventProcessor_0() {
        ::MotionEventProcessor.jinit_MotionEventProcessor_0.call(this);
        this.initFields_BaseGameInputMotionEventProcessor();
        this.gameMotionGestureListener = ::GameMotionGestureListener().jinit_GameMotionGestureListener_1(::MotionGestureReceiveInterfaceFactory.getInstance_0());
        this.addListener_0();
        return this;
    }
    

    function process_1(motionEvent) {
    }
    

    function addListener_0() {
        local motionGesturesHandler = ::BasicMotionGesturesHandler.getInstance_0();
        motionGesturesHandler.addListenerInterface_1(this.gameMotionGestureListener);
    }
}


