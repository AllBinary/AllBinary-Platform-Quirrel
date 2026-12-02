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

::EndGameInfo <- class(::JObject) {
    static jclassname = "EndGameInfo";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    NORMAL_GAME_OVER_WIN = null;
    TEASER_DEMO_GAME_END_LAST_LEVEL = null;
    TEASER_DEMO_GAME_END = null;
    gameOverStr = null;
    winStr = null;

    function initFields_EndGameInfo() {
        this.NORMAL_GAME_OVER_WIN = "You Won";
        this.TEASER_DEMO_GAME_END_LAST_LEVEL = "End of Demo.";
        this.TEASER_DEMO_GAME_END = "Demo Game Over.";
        this.gameOverStr = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.winStr = this.gameOverStr;
    }

    function jinit_EndGameInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EndGameInfo();
        return this;
    }
    

    function update_2(gameInfo, myCanvas) {
        if (gameInfo.isLastLevel_0()) {
            this.setWinStr_1(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
            this.setGameOverStr_1(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
        } else {
            this.setWinStr_1(this.NORMAL_GAME_OVER_WIN);
            this.setGameOverStr_1(this.TEASER_DEMO_GAME_END);
        }
    }
    

    function getGameOverStr_0() {
        return this.gameOverStr;
    }
    

    function setGameOverStr_1(gameOverStr) {
        this.gameOverStr = gameOverStr;
    }
    

    function getWinStr_0() {
        return this.winStr;
    }
    

    function setWinStr_1(winStr) {
        this.winStr = winStr;
    }
}


