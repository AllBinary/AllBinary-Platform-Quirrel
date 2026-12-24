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

::DiagonalUpLeftTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DiagonalUpLeftTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "DiagonalUpLeftTouchInputToGameKeyEventAction"];

    function initFields_DiagonalUpLeftTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) {
            ::jclinit(::DiagonalUpLeftTouchInputToGameKeyEventAction);
            if (!("DiagonalUpLeftTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
                ::jstatic["DiagonalUpLeftTouchInputToGameKeyEventAction.instance"] <- null;
                ::jstatic["DiagonalUpLeftTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["DiagonalUpLeftTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        if (::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DiagonalUpLeftTouchInputToGameKeyEventAction);
        ::jstatic["DiagonalUpLeftTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DiagonalUpLeftTouchInputToGameKeyEventAction, ["instance"]);
    }
    

    function getInstance_0() {
        if (::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DiagonalUpLeftTouchInputToGameKeyEventAction);
        if ((::DiagonalUpLeftTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DiagonalUpLeftTouchInputToGameKeyEventAction.staticSet_instance(::DiagonalUpLeftTouchInputToGameKeyEventAction().jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0());
        }
        return ::DiagonalUpLeftTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0() {
        if (::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitstate[0] != 3) ::jclinit(::DiagonalUpLeftTouchInputToGameKeyEventAction);
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Diagonal Up Left Action", ::TouchMotionGestureFactory.getInstance_0().DIAGONAL_UP_LEFT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DiagonalUpLeftTouchInputToGameKeyEventAction();
        return this;
    }
}


