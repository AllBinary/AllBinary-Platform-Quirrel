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

::DownOrientationInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DownOrientationInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.gyro.action";
    static jinterfaces = " ";

    function initFields_DownOrientationInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("DownOrientationInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["DownOrientationInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["DownOrientationInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["DownOrientationInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DownOrientationInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::DownOrientationInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DownOrientationInputToGameKeyEventAction.staticSet_instance(::DownOrientationInputToGameKeyEventAction().jinit_DownOrientationInputToGameKeyEventAction_0());
        }
        return ::DownOrientationInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DownOrientationInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Down Action", ::OrientationMotionGestureFactory.getInstance_0().DOWN, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DownOrientationInputToGameKeyEventAction();
        return this;
    }
}


