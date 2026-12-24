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

::UpTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "UpTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "UpTouchInputToGameKeyEventAction"];

    function initFields_UpTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::UpTouchInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::UpTouchInputToGameKeyEventAction);
            if (!("UpTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["UpTouchInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["UpTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["UpTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::UpTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::UpTouchInputToGameKeyEventAction);
        ::jstatic["UpTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UpTouchInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::UpTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::UpTouchInputToGameKeyEventAction);
        if ((::UpTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::UpTouchInputToGameKeyEventAction.staticSet_instance(::UpTouchInputToGameKeyEventAction().jinit_UpTouchInputToGameKeyEventAction_0());
        }
        return ::UpTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_UpTouchInputToGameKeyEventAction_0() {
        if (::UpTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::UpTouchInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Up Action", ::TouchMotionGestureFactory.getInstance_0().UP, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_UpTouchInputToGameKeyEventAction();
        return this;
    }
}


