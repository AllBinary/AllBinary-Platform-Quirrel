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

::RightTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "RightTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "RightTouchInputToGameKeyEventAction"];

    function initFields_RightTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::RightTouchInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::RightTouchInputToGameKeyEventAction);
            if (!("RightTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["RightTouchInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["RightTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["RightTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::RightTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RightTouchInputToGameKeyEventAction);
        ::jstatic["RightTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RightTouchInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::RightTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RightTouchInputToGameKeyEventAction);
        if ((::RightTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::RightTouchInputToGameKeyEventAction.staticSet_instance(::RightTouchInputToGameKeyEventAction().jinit_RightTouchInputToGameKeyEventAction_0());
        }
        return ::RightTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_RightTouchInputToGameKeyEventAction_0() {
        if (::RightTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::RightTouchInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Right Action", ::TouchMotionGestureFactory.getInstance_0().RIGHT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_RightTouchInputToGameKeyEventAction();
        return this;
    }
}


