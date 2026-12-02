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

::DiagonalDownRightTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DiagonalDownRightTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";

    function initFields_DiagonalDownRightTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("DiagonalDownRightTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["DiagonalDownRightTouchInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["DiagonalDownRightTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["DiagonalDownRightTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DiagonalDownRightTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::DiagonalDownRightTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DiagonalDownRightTouchInputToGameKeyEventAction.staticSet_instance(::DiagonalDownRightTouchInputToGameKeyEventAction().jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0());
        }
        return ::DiagonalDownRightTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Diagonal Down Right Action", ::TouchMotionGestureFactory.getInstance_0().DIAGONAL_DOWN_RIGHT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DiagonalDownRightTouchInputToGameKeyEventAction();
        return this;
    }
}


