/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullGameCanvasRunnable <- class(::JObject) {
    static jclassname = "NullGameCanvasRunnable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " GameCanvasRunnableInterface ";
    static jclinitstate = [0, "NullGameCanvasRunnable"];
    gameStateFactory = null;

    function initFields_NullGameCanvasRunnable() {
        this.gameStateFactory = ::GameStateFactory.getInstance_0();
    }

    function jinit_NullGameCanvasRunnable_0() {
        if (::NullGameCanvasRunnable.jclinitstate[0] != 3) ::jclinit(::NullGameCanvasRunnable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullGameCanvasRunnable();
        return this;
    }
    function staticGet_NULL_GAME_CANVAS_RUNNABLE() {
        if (::NullGameCanvasRunnable.jclinitstate[0] != 3) {
            ::jclinit(::NullGameCanvasRunnable);
            if (!("NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE" in ::jstatic)) {
                ::jstatic["NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE"] <- null;
                ::jstatic["NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE"] <- ::NullGameCanvasRunnable().jinit_NullGameCanvasRunnable_0();
            }
        }
        return ::jstatic["NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE"];
    }
    function staticSet_NULL_GAME_CANVAS_RUNNABLE(value) {
        if (::NullGameCanvasRunnable.jclinitstate[0] != 3) ::jclinit(::NullGameCanvasRunnable);
        ::jstatic["NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullGameCanvasRunnable, ["NULL_GAME_CANVAS_RUNNABLE"]);
    }
    

    function getTitle_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function isInitialized_0() {
        return false;
    }
    

    function isPaused_0() {
        return false;
    }
    

    function unPause_0() {
    }
    

    function pause_0() {
    }
    

    function isHighScoreSubmitted_0() {
        return false;
    }
    

    function setHighScoreSubmitted_1(highScoreSubmitted) {
    }
    

    function processGameOver_0() {
    }
    

    function isGameOver_0() {
        return false;
    }
    

    function initCommands_1(cmdListener) {
    }
    

    function getCurrentStateHashtable_0() {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
    

    function getLoadStateHashtable_0() {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
    

    function setLoadStateHashtable_1(hashtable) {
    }
    

    function getType_0() {
        return ::jint(-1);
    }
    

    function setGameState_1(gameState) {
    }
    

    function getGameState_0() {
        return this.gameStateFactory.NO_GAME_STATE;
    }
    

    function itemStateChanged_1(item) {
    }
    

    function paint_1(graphics) {
    }
    

    function paintThreed_1(graphics) {
    }
    

    function isRunning_0() {
        return false;
    }
    

    function setRunning_1(isRunning) {
    }
    

    function setThread_1(thread) {
    }
    

    function run_0() {
    }
}


