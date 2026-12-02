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

::GameInfoCopyFactory <- class(::JObject) {
    static jclassname = "GameInfoCopyFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";

    function initFields_GameInfoCopyFactory() {
    }

    function jinit_GameInfoCopyFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInfoCopyFactory();
        return this;
    }
    

    function getInstanceMaxLevel_2(gameInfo, maxLevel) {
        return ::GameInfo().jinit_GameInfo_5(gameInfo.getGameType_0(), gameInfo.getGameMode_0(), gameInfo.getPlayerType_0(), maxLevel, gameInfo.getCurrentLevel_0());
    }
    

    function getInstance_1(gameInfo) {
        return ::GameInfo().jinit_GameInfo_5(gameInfo.getGameType_0(), gameInfo.getGameMode_0(), gameInfo.getPlayerType_0(), gameInfo.getHighestLevel_0(), gameInfo.getCurrentLevel_0());
    }
}


