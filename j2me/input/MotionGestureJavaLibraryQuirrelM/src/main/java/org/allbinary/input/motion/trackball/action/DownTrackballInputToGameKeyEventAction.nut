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

::DownTrackballInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DownTrackballInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.trackball.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "DownTrackballInputToGameKeyEventAction"];

    function initFields_DownTrackballInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::DownTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::DownTrackballInputToGameKeyEventAction);
            if (!("DownTrackballInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["DownTrackballInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["DownTrackballInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["DownTrackballInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::DownTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DownTrackballInputToGameKeyEventAction);
        ::jstatic["DownTrackballInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DownTrackballInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::DownTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DownTrackballInputToGameKeyEventAction);
        if ((::DownTrackballInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DownTrackballInputToGameKeyEventAction.staticSet_instance(::DownTrackballInputToGameKeyEventAction().jinit_DownTrackballInputToGameKeyEventAction_0());
        }
        return ::DownTrackballInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DownTrackballInputToGameKeyEventAction_0() {
        if (::DownTrackballInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DownTrackballInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Down Action", ::TrackballMotionGestureFactory.getInstance_0().DOWN, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DownTrackballInputToGameKeyEventAction();
        return this;
    }
}


