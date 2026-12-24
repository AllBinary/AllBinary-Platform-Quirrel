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

::UpTrackballInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "UpTrackballInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.trackball.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "UpTrackballInputToGameKeyEventAction"];

    function initFields_UpTrackballInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::UpTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::UpTrackballInputToGameKeyEventAction);
            if (!("UpTrackballInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["UpTrackballInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["UpTrackballInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["UpTrackballInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::UpTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::UpTrackballInputToGameKeyEventAction);
        ::jstatic["UpTrackballInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UpTrackballInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::UpTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::UpTrackballInputToGameKeyEventAction);
        if ((::UpTrackballInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::UpTrackballInputToGameKeyEventAction.staticSet_instance(::UpTrackballInputToGameKeyEventAction().jinit_UpTrackballInputToGameKeyEventAction_0());
        }
        return ::UpTrackballInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_UpTrackballInputToGameKeyEventAction_0() {
        if (::UpTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::UpTrackballInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Up Action", ::TrackballMotionGestureFactory.getInstance_0().UP, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_UpTrackballInputToGameKeyEventAction();
        return this;
    }
}


