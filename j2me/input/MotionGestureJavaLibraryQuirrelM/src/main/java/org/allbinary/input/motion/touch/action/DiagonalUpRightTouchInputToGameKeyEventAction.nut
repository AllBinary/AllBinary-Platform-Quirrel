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

::DiagonalUpRightTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DiagonalUpRightTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";

    function initFields_DiagonalUpRightTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("DiagonalUpRightTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["DiagonalUpRightTouchInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["DiagonalUpRightTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["DiagonalUpRightTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DiagonalUpRightTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::DiagonalUpRightTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DiagonalUpRightTouchInputToGameKeyEventAction.staticSet_instance(::DiagonalUpRightTouchInputToGameKeyEventAction().jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0());
        }
        return ::DiagonalUpRightTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Diagonal Up Right Action", ::TouchMotionGestureFactory.getInstance_0().DIAGONAL_UP_RIGHT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DiagonalUpRightTouchInputToGameKeyEventAction();
        return this;
    }
}


