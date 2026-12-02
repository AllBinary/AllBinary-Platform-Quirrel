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
// package org.allbinary.game.displayable.canvas

::BasicMenuInputProcessor <- class(::PlayerGameInput) {
    static jclassname = "BasicMenuInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " BaseMotionGestureEventListener ";
    motionGestureEventList = null;
    canvas = null;

    function initFields_BasicMenuInputProcessor() {
        this.motionGestureEventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.canvas = ::NullCanvas.staticGet_NULL_CANVAS();
    }
    

    function jinit_BasicMenuInputProcessor_3(gameKeyEventList, playerInputId, gameCanvas) {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, gameKeyEventList, ::BasicArrayListD().jinit_BasicArrayListD_0(), playerInputId);
        this.initFields_BasicMenuInputProcessor();
        this.canvas = gameCanvas;
        return this;
    }
    

    function onMotionGestureEvent_1(motionGestureEvent) {
        this.motionGestureEventList.add_1(motionGestureEvent);
    }
    

    function onScrolledMotionGestureEvent_1(motionGestureEvent) {
    }
    

    function setCanvas_1(canvas) {
        this.canvas = canvas;
    }
    

    function getCanvas_0() {
        return this.canvas;
    }
    

    function processInputList_0() {
        return ::jint(-1);
    }
}


