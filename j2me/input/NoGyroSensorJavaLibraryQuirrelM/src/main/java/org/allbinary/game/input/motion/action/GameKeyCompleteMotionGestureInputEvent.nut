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
// package org.allbinary.game.input.motion.action

::GameKeyCompleteMotionGestureInputEvent <- class(::CompleteMotionGestureInputEvent) {
    static jclassname = "GameKeyCompleteMotionGestureInputEvent";
    static jpackage = "org.allbinary.game.input.motion.action";
    static jinterfaces = " GameKeyEventSourceInterface ";
    gameKey = null;
    gameKeyEvent = null;

    function initFields_GameKeyCompleteMotionGestureInputEvent() {
        this.gameKey = ::GameKey.staticGet_NULL_GAME_KEY();
        this.gameKeyEvent = ::GameKeyEvent.staticGet_NONE();
    }
    

    function jinit_GameKeyCompleteMotionGestureInputEvent_3(name, motionGestureInput, inputToGameKeyMapping) {
        ::CompleteMotionGestureInputEvent.jinit_CompleteMotionGestureInputEvent_2.call(this, name, motionGestureInput);
        this.initFields_GameKeyCompleteMotionGestureInputEvent();
        return this;
    }
    

    function getSourceId_0() {
        return 0;
    }
    

    function update_0() {
    }
    

    function setGameKeyEvent_1(gameKeyEvent) {
        this.gameKeyEvent = gameKeyEvent;
    }
    

    function getGameKeyEvent_0() {
        return this.gameKeyEvent;
    }
    

    function setGameKey_1(gameKey) {
        this.gameKey = gameKey;
    }
    

    function getGameKey_0() {
        return this.gameKey;
    }
}


