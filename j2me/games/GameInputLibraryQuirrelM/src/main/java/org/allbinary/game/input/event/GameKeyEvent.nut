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
// package org.allbinary.game.input.event

::GameKeyEvent <- class(::AllBinaryEventObject) {
    static jclassname = "GameKeyEvent";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyEvent"];
    sourceId = 0;
    repeated = false;
    key = 0;
    gameActionKey = 0;
    originalKey = 0;

    function initFields_GameKeyEvent() {
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_NONE() {
        if (::GameKeyEvent.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyEvent);
            if (!("GameKeyEvent.NONE" in ::jstatic)) {
                ::jstatic["GameKeyEvent.NONE"] <- null;
                ::jstatic["GameKeyEvent.NONE"] <- ::GameKeyEvent().jinit_GameKeyEvent_6(::NullUtil.getInstance_0().NULL_OBJECT, ::jint(-1), ::jint(-1), ::jint(-1), ::jint(-1), false);
            }
        }
        return ::jstatic["GameKeyEvent.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GameKeyEvent.jclinitstate[0] != 3) ::jclinit(::GameKeyEvent);
        ::jstatic["GameKeyEvent.NONE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyEvent, ["NONE"]);
    }
    

    function createEvent_3(anyType, sourceId, key) {
        if (::GameKeyEvent.jclinitstate[0] != 3) ::jclinit(::GameKeyEvent);
        return ::GameKeyEvent().jinit_GameKeyEvent_6(anyType, sourceId, 0, 0, key, false);
    }
    

    function jinit_GameKeyEvent_6(anyType, sourceId, originalKey, gameActionKey, key, repeated) {
        if (::GameKeyEvent.jclinitstate[0] != 3) ::jclinit(::GameKeyEvent);
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_GameKeyEvent();
        this.sourceId = sourceId;
        this.setOriginalKey_1(originalKey);
        this.key = key;
        this.setGameActionKey_1(gameActionKey);
        this.setRepeatEvents_1(repeated);
        return this;
    }
    

    function init_1(anyType) {
        this.setSource_1(anyType);
    }
    

    function setRepeatEvents_1(repeated) {
        this.repeated = repeated;
    }
    

    function hasRepeatEvents_0() {
        return this.repeated;
    }
    

    function getKey_0() {
        return this.key;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("\nKey: ");
        stringBuffer.appendint_1(this.getKey_0());
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getOriginalKey_0() {
        return this.originalKey;
    }
    

    function setOriginalKey_1(originalKey) {
        this.originalKey = originalKey;
    }
    

    function getGameActionKey_0() {
        return this.gameActionKey;
    }
    

    function setGameActionKey_1(gameActionKey) {
        this.gameActionKey = gameActionKey;
    }
    

    function getSourceId_0() {
        return this.sourceId;
    }
}


