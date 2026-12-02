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

::DiagonalDownLeftTouchInputToGameKeyEventAction <- class(::GameKeyCompleteMotionGestureInputEvent) {
    static jclassname = "DiagonalDownLeftTouchInputToGameKeyEventAction";
    static jpackage = "org.allbinary.input.motion.touch.action";
    static jinterfaces = " ";

    function initFields_DiagonalDownLeftTouchInputToGameKeyEventAction() {
    }
    function staticGet_instance() {
        if (!("DiagonalDownLeftTouchInputToGameKeyEventAction.instance" in ::jstatic)) {
            ::jstatic["DiagonalDownLeftTouchInputToGameKeyEventAction.instance"] <- null;
            ::jstatic["DiagonalDownLeftTouchInputToGameKeyEventAction.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
        }
        return ::jstatic["DiagonalDownLeftTouchInputToGameKeyEventAction.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DiagonalDownLeftTouchInputToGameKeyEventAction.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        if ((::DiagonalDownLeftTouchInputToGameKeyEventAction.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::DiagonalDownLeftTouchInputToGameKeyEventAction.staticSet_instance(::DiagonalDownLeftTouchInputToGameKeyEventAction().jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0());
        }
        return ::DiagonalDownLeftTouchInputToGameKeyEventAction.staticGet_instance();
    }
    

    function jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0() {
        ::GameKeyCompleteMotionGestureInputEvent.jinit_GameKeyCompleteMotionGestureInputEvent_3.call(this, "Diagonal Down Left Action", ::TouchMotionGestureFactory.getInstance_0().DIAGONAL_DOWN_LEFT, ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        this.initFields_DiagonalDownLeftTouchInputToGameKeyEventAction();
        return this;
    }
}


