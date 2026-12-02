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
// package org.allbinary.input.motion.gyro.action

::UpOrientationInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "UpOrientationInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.gyro.action";
    static jinterfaces = " ";

    function initFields_UpOrientationInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("UpOrientationInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["UpOrientationInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["UpOrientationInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["UpOrientationInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["UpOrientationInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::UpOrientationInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::UpOrientationInputToGameKeyEventAction.staticSet_instance(::UpOrientationInputToGameKeyEventAction().jinit_UpOrientationInputToGameKeyEventAction_0());
        }
        return ::UpOrientationInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_UpOrientationInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Up Action", ::OrientationMotionGestureFactory.getInstance_0().UP, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_UpOrientationInputToGameKeyEventAction();
        return this;
    }
}


