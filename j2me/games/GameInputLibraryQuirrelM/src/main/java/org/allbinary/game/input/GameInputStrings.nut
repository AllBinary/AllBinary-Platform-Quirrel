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

::GameInputStrings <- class(::JObject) {
    static jclassname = "GameInputStrings";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputStrings"];
    PROCESS_INPUT = null;
    KEY_PRESSED = null;
    KEY_RELEASED = null;
    KEY_REPEATED = null;
    ON_PRESS_GAME_KEY = null;
    ON_DOWN_GAME_KEY = null;
    ON_UP_GAME_KEY = null;
    NO_KEY = null;
    ADD_KEY_EVENT = null;
    REMOVE_KEY_EVENT = null;
    STRAFE_LEFT = null;
    STRAFE_RIGHT = null;
    PROCESS_MOTION_INPUT = null;
    UDPATE_CURRENT_TOUCH_INPUT_FACTORY = null;
    ENABLE_PLAYER_GAME_INPUTS = null;
    ENABLE_PLAYER_GAME_INPUT = null;

    function initFields_GameInputStrings() {
        this.PROCESS_INPUT = "processInput";
        this.KEY_PRESSED = "keyPressed";
        this.KEY_RELEASED = "keyReleased";
        this.KEY_REPEATED = "keyRepeated";
        this.ON_PRESS_GAME_KEY = "onPressGameKeyEvent";
        this.ON_DOWN_GAME_KEY = "onDownGameKeyEvent";
        this.ON_UP_GAME_KEY = "onUpGameKeyEvent";
        this.NO_KEY = "Key Code Not Mapped For Game: ";
        this.ADD_KEY_EVENT = "addGameKeyEvent";
        this.REMOVE_KEY_EVENT = "removeGameKeyEvent";
        this.STRAFE_LEFT = "strafeLeft";
        this.STRAFE_RIGHT = "strafeRight";
        this.PROCESS_MOTION_INPUT = "processMotionInput";
        this.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = "updateCurrentTouchInputFactory";
        this.ENABLE_PLAYER_GAME_INPUTS = "Enabling PlayerGameInputs: ";
        this.ENABLE_PLAYER_GAME_INPUT = "Enabling PlayerGameInput: ";
    }

    function jinit_GameInputStrings_0() {
        if (::GameInputStrings.jclinitstate[0] != 3) ::jclinit(::GameInputStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputStrings();
        return this;
    }
    function staticGet_instance() {
        if (::GameInputStrings.jclinitstate[0] != 3) {
            ::jclinit(::GameInputStrings);
            if (!("GameInputStrings.instance" in ::jstatic)) {
                ::jstatic["GameInputStrings.instance"] <- null;
                ::jstatic["GameInputStrings.instance"] <- ::GameInputStrings().jinit_GameInputStrings_0();
            }
        }
        return ::jstatic["GameInputStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInputStrings.jclinitstate[0] != 3) ::jclinit(::GameInputStrings);
        ::jstatic["GameInputStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameInputStrings.staticGet_instance();
    }
}


