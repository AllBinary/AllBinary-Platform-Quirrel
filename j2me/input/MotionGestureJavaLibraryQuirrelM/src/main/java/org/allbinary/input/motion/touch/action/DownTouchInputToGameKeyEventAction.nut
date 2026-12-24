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
// package org.allbinary.input.motion.touch.action

::DownTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DownTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "DownTouchInputToGameKeyEventAction"];

    function initFields_DownTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::DownTouchInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::DownTouchInputToGameKeyEventAction);
            if (!("DownTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["DownTouchInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["DownTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["DownTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::DownTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DownTouchInputToGameKeyEventAction);
        ::jstatic["DownTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DownTouchInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::DownTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DownTouchInputToGameKeyEventAction);
        if ((::DownTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DownTouchInputToGameKeyEventAction.staticSet_instance(::DownTouchInputToGameKeyEventAction().jinit_DownTouchInputToGameKeyEventAction_0());
        }
        return ::DownTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DownTouchInputToGameKeyEventAction_0() {
        if (::DownTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DownTouchInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Down Action", ::TouchMotionGestureFactory.getInstance_0().DOWN, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DownTouchInputToGameKeyEventAction();
        return this;
    }
}


