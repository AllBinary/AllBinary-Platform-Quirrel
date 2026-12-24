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
// package org.allbinary.game.score.remote

::RemoteHighScoresData <- class(::JObject) {
    static jclassname = "RemoteHighScoresData";
    static jpackage = "org.allbinary.game.score.remote";
    static jinterfaces = " ";
    static jclinitstate = [0, "RemoteHighScoresData"];
    HIGH_SCORES = null;
    CUSTOMER_USER_NAME = null;
    DISPLAY_NAME = null;
    SCORE = null;
    GAME_INFO = null;
    GAME_CONFIGURATION = null;

    function initFields_RemoteHighScoresData() {
        this.HIGH_SCORES = "HIGH_SCORES";
        this.CUSTOMER_USER_NAME = "CUSTOMER_USER_NAME";
        this.DISPLAY_NAME = "DISPLAY_NAME";
        this.SCORE = "SCORE";
        this.GAME_INFO = "GAME_INFO";
        this.GAME_CONFIGURATION = "GAME_CONFIGURATION";
    }

    function jinit_RemoteHighScoresData_0() {
        if (::RemoteHighScoresData.jclinitstate[0] != 3) ::jclinit(::RemoteHighScoresData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RemoteHighScoresData();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::RemoteHighScoresData.jclinitstate[0] != 3) {
            ::jclinit(::RemoteHighScoresData);
            if (!("RemoteHighScoresData.SINGLETON" in ::jstatic)) {
                ::jstatic["RemoteHighScoresData.SINGLETON"] <- null;
                ::jstatic["RemoteHighScoresData.SINGLETON"] <- ::RemoteHighScoresData().jinit_RemoteHighScoresData_0();
            }
        }
        return ::jstatic["RemoteHighScoresData.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RemoteHighScoresData.jclinitstate[0] != 3) ::jclinit(::RemoteHighScoresData);
        ::jstatic["RemoteHighScoresData.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RemoteHighScoresData, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::RemoteHighScoresData.staticGet_SINGLETON();
    }
}


