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
// package org.allbinary.game.input

::PlayerGameInput <- class(::GameInput) {
    static jclassname = "PlayerGameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " GameKeyEventListenerInterface ";
    gameInputStrings = null;
    playerInputId = 0;

    function initFields_PlayerGameInput() {
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        ;
    }
    

    function jinit_PlayerGameInput_3(gameKeyEventList, removalGameKeyEventList, playerInputId) {
        ::GameInput.jinit_GameInput_2.call(this, gameKeyEventList, removalGameKeyEventList);
        this.initFields_PlayerGameInput();
        this.playerInputId = playerInputId;
        return this;
    }
    

    function onPressGameKeyEvent_1(gameKeyEvent) {
        this.add_1(gameKeyEvent);
        this.addForRemoval_1(gameKeyEvent);
    }
    

    function onDownGameKeyEvent_1(gameKeyEvent) {
        this.add_1(gameKeyEvent);
    }
    

    function onDownKeyEvent_1(gameKeyEvent) {
        this.add_1(gameKeyEvent);
        this.addForRemoval_1(gameKeyEvent);
    }
    

    function onDownKey_1(gameKeyEvent) {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(gameKeyEvent, "toString_0")), "toString_0"), this, this.gameInputStrings.ON_DOWN_GAME_KEY);
    }
    

    function onUpGameKeyEvent_1(gameKeyEvent) {
        this.addForRemoval_1(gameKeyEvent);
    }
    

    function onUpKeyEvent_1(gameKeyEvent) {
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function getPlayerInputId_0() {
        return this.playerInputId;
    }
}


