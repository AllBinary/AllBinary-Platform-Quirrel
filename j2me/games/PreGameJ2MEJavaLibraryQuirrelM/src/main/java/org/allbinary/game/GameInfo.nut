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

::GameInfo <- class(::JObject) {
    static jclassname = "GameInfo";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInfo"];
    logUtil = null;
    gameInfoData = null;
    gameType = null;
    gameMode = null;
    playerType = null;
    highestLevel = 0;
    currentLevel = 0;
    NEW_LEVEL = null;
    SET_CURRENT_LEVEL = null;
    NEXT_GAME_LEVEL = null;

    function initFields_GameInfo() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.gameInfoData = ::GameInfoData.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        this.NEW_LEVEL = "New Level: ";
        this.SET_CURRENT_LEVEL = "setCurrentLevel";
        this.NEXT_GAME_LEVEL = "nextGameLevel";
    }
    function staticGet_NONE() {
        if (::GameInfo.jclinitstate[0] != 3) {
            ::jclinit(::GameInfo);
            if (!("GameInfo.NONE" in ::jstatic)) {
                ::jstatic["GameInfo.NONE"] <- null;
                ::jstatic["GameInfo.NONE"] <- ::GameInfo().jinit_GameInfo_5(::GameTypeFactory.getInstance_0().NONE, ::GameMode.staticGet_NONE(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, ::jint(-1), ::jint(-1));
            }
        }
        return ::jstatic["GameInfo.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GameInfo.jclinitstate[0] != 3) ::jclinit(::GameInfo);
        ::jstatic["GameInfo.NONE"] <- value;
        return value;
    };
    function staticGet_LEVEL_NAME() {
        if (!("GameInfo.LEVEL_NAME" in ::jstatic)) ::jstatic["GameInfo.LEVEL_NAME"] <- "LEVEL";
        return ::jstatic["GameInfo.LEVEL_NAME"];
    }
    function staticSet_LEVEL_NAME(value) {
        if (::GameInfo.jclinitstate[0] != 3) ::jclinit(::GameInfo);
        ::jstatic["GameInfo.LEVEL_NAME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInfo, ["NONE", "LEVEL_NAME"]);
    }
    

    function jinit_GameInfo_5(gameType, gameMode, playerType, highestLevel, currentLevel) {
        if (::GameInfo.jclinitstate[0] != 3) ::jclinit(::GameInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInfo();
        this.gameType = gameType;
        this.gameMode = gameMode;
        this.setHighestLevel_1(highestLevel);
        this.currentLevel = currentLevel;
        this.playerType = playerType;
        return this;
    }
    

    function getGameType_0() {
        return this.gameType;
    }
    

    function getGameMode_0() {
        return this.gameMode;
    }
    

    function getPlayerType_0() {
        return this.playerType;
    }
    

    function getHighestLevel_0() {
        return this.highestLevel;
    }
    

    function setHighestLevel_1(highestLevel) {
        this.highestLevel = highestLevel;
    }
    

    function getCurrentLevel_0() {
        return this.currentLevel;
    }
    

    function setCurrentLevel_1(currentLevel) {
        this.currentLevel = currentLevel;
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.NEW_LEVEL).appendint_1(this.getCurrentLevel_0()), "toString_0"), this, this.SET_CURRENT_LEVEL);
    }
    

    function nextGameLevel_0() {
        if ((this.getCurrentLevel_0() < this.getHighestLevel_0())) {
            this.currentLevel += (this.currentLevel != 2147483647 ? 1 : -4294967295);
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().NEXT).append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.NEW_LEVEL).appendint_1(this.getCurrentLevel_0()), "toString_0"), this, this.NEXT_GAME_LEVEL);
    }
    

    function previousGameLevel_0() {
        if ((this.getCurrentLevel_0() > 1)) {
            this.currentLevel -= (this.currentLevel != -2147483648 ? 1 : -4294967295);
        }
    }
    

    function isLastLevel_0() {
        if ((this.getCurrentLevel_0() >= this.getHighestLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function toHashtable_0() {
        local hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        hashtable.put_2(this.gameInfoData.GAME_TYPE, ::jcall(this.getGameType_0(), "toString_0"));
        hashtable.put_2(this.gameInfoData.GAME_MODE, ::jcall(this.gameMode, "toString_0"));
        hashtable.put_2(this.gameInfoData.PLAYER_TYPE, ::jcall(this.playerType, "toString_0"));
        hashtable.put_2(this.gameInfoData.HIGHEST_LEVEL, ::Integer.toString_1(this.getHighestLevel_0()));
        hashtable.put_2(this.gameInfoData.CURRENT_LEVEL, ::Integer.toString_1(this.currentLevel));
        return hashtable;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuffer.append_1(this.gameInfoData.GAME_TYPE);
        stringBuffer.append_1(commonSeps.EQUALS);
        stringBuffer.append_1(::jcall(this.getGameType_0(), "toString_0"));
        stringBuffer.append_1(commonSeps.COMMA_SEP);
        stringBuffer.append_1(this.gameInfoData.GAME_MODE);
        stringBuffer.append_1(commonSeps.EQUALS);
        stringBuffer.append_1(::jcall(this.gameMode, "toString_0"));
        stringBuffer.append_1(commonSeps.COMMA_SEP);
        stringBuffer.append_1(this.gameInfoData.PLAYER_TYPE);
        stringBuffer.append_1(commonSeps.EQUALS);
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.playerType));
        stringBuffer.append_1(commonSeps.COMMA_SEP);
        stringBuffer.append_1(this.gameInfoData.HIGHEST_LEVEL);
        stringBuffer.append_1(commonSeps.EQUALS);
        stringBuffer.appendint_1(this.getHighestLevel_0());
        stringBuffer.append_1(commonSeps.COMMA_SEP);
        stringBuffer.append_1(this.gameInfoData.CURRENT_LEVEL);
        stringBuffer.append_1(commonSeps.EQUALS);
        stringBuffer.appendint_1(this.currentLevel);
        return ::jcall(stringBuffer, "toString_0");
    }
}


