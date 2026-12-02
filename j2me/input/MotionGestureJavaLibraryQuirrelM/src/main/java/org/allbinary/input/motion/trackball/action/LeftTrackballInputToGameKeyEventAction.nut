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

::LeftTrackballInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "LeftTrackballInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.trackball.action";
    static jinterfaces = " ";

    function initFields_LeftTrackballInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("LeftTrackballInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["LeftTrackballInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["LeftTrackballInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["LeftTrackballInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LeftTrackballInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::LeftTrackballInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::LeftTrackballInputToGameKeyEventAction.staticSet_instance(::LeftTrackballInputToGameKeyEventAction().jinit_LeftTrackballInputToGameKeyEventAction_0());
        }
        return ::LeftTrackballInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_LeftTrackballInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Left Action", ::TrackballMotionGestureFactory.getInstance_0().LEFT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_LeftTrackballInputToGameKeyEventAction();
        return this;
    }
}


