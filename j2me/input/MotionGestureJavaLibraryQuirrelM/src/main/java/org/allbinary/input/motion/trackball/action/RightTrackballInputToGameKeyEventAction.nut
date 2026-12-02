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
// package org.allbinary.input.motion.trackball.action

::RightTrackballInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "RightTrackballInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.trackball.action";
    static jinterfaces = " ";

    function initFields_RightTrackballInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("RightTrackballInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["RightTrackballInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["RightTrackballInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["RightTrackballInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["RightTrackballInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::RightTrackballInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::RightTrackballInputToGameKeyEventAction.staticSet_instance(::RightTrackballInputToGameKeyEventAction().jinit_RightTrackballInputToGameKeyEventAction_0());
        }
        return ::RightTrackballInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_RightTrackballInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Right Action", ::TrackballMotionGestureFactory.getInstance_0().RIGHT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_RightTrackballInputToGameKeyEventAction();
        return this;
    }
}


