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
    gameKeyEventFactory = null;
    SOURCE_ID = 0;
    gameKey = null;
    gameKeyEvent = null;
    inputToGameKeyMapping = null;

    function initFields_GameKeyCompleteMotionGestureInputEvent() {
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        this.SOURCE_ID = this.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID;
        this.gameKey = ::GameKey.staticGet_NULL_GAME_KEY();
        this.gameKeyEvent = ::GameKeyEvent.staticGet_NONE();
        ;
    }
    

    function jinit_GameKeyCompleteMotionGestureInputEvent_3(name, motionGestureInput, inputToGameKeyMapping) {
        ::CompleteMotionGestureInputEvent.jinit_CompleteMotionGestureInputEvent_2.call(this, name, motionGestureInput);
        this.initFields_GameKeyCompleteMotionGestureInputEvent();
        this.inputToGameKeyMapping = inputToGameKeyMapping;
        ::GameKeyCompleteMotionGestureInputEventFactory.getInstance_0().add_1(this);
        this.update_0();
        return this;
    }
    

    function getSourceId_0() {
        return this.SOURCE_ID;
    }
    

    function update_0() {
        try {
            this.setGameKey_1(this.inputToGameKeyMapping.getInstance_1(this.getMotionGestureInput_0().getId_0()));
            this.setGameKeyEvent_1(this.gameKeyEventFactory.getInstanceForInput_2(this, this.getGameKey_0()));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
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


