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

::LeftTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "LeftTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "LeftTouchInputToGameKeyEventAction"];

    function initFields_LeftTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::LeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::LeftTouchInputToGameKeyEventAction);
            if (!("LeftTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["LeftTouchInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["LeftTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["LeftTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::LeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::LeftTouchInputToGameKeyEventAction);
        ::jstatic["LeftTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LeftTouchInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::LeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::LeftTouchInputToGameKeyEventAction);
        if ((::LeftTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::LeftTouchInputToGameKeyEventAction.staticSet_instance(::LeftTouchInputToGameKeyEventAction().jinit_LeftTouchInputToGameKeyEventAction_0());
        }
        return ::LeftTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_LeftTouchInputToGameKeyEventAction_0() {
        if (::LeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::LeftTouchInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Left Action", ::TouchMotionGestureFactory.getInstance_0().LEFT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_LeftTouchInputToGameKeyEventAction();
        return this;
    }
}


