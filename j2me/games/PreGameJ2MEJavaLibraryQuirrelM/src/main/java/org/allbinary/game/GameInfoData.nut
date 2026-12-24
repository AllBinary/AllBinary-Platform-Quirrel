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
// package org.allbinary.game

::GameInfoData <- class(::JObject) {
    static jclassname = "GameInfoData";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInfoData"];
    GAME_TYPE = null;
    GAME_MODE = null;
    PLAYER_TYPE = null;
    HIGHEST_LEVEL = null;
    CURRENT_LEVEL = null;
    SOFTWARE_INFORMATION = null;

    function initFields_GameInfoData() {
        this.GAME_TYPE = "GAME_TYPE";
        this.GAME_MODE = "GAME_MODE";
        this.PLAYER_TYPE = "PLAYER_TYPE";
        this.HIGHEST_LEVEL = "HIGHEST_LEVEL";
        this.CURRENT_LEVEL = "CURRENT_LEVEL";
        this.SOFTWARE_INFORMATION = "SOFTWARE_INFORMATION";
    }
    function staticGet_instance() {
        if (::GameInfoData.jclinitstate[0] != 3) {
            ::jclinit(::GameInfoData);
            if (!("GameInfoData.instance" in ::jstatic)) {
                ::jstatic["GameInfoData.instance"] <- null;
                ::jstatic["GameInfoData.instance"] <- ::GameInfoData().jinit_GameInfoData_0();
            }
        }
        return ::jstatic["GameInfoData.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInfoData.jclinitstate[0] != 3) ::jclinit(::GameInfoData);
        ::jstatic["GameInfoData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInfoData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameInfoData.staticGet_instance();
    }
    

    function jinit_GameInfoData_0() {
        if (::GameInfoData.jclinitstate[0] != 3) ::jclinit(::GameInfoData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInfoData();
        return this;
    }
}


