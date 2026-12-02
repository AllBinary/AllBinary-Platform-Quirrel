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
// package org.allbinary.game.midlet

::DemoGameMidlet <- class(::GameMidlet) {
    static jclassname = "DemoGameMidlet";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";

    function initFields_DemoGameMidlet() {
    }
    

    function jinit_DemoGameMidlet_1(clientInformationFactory) {
        ::GameMidlet.jinit_GameMidlet_1.call(this, clientInformationFactory);
        this.initFields_DemoGameMidlet();
        return this;
    }
    

    function isContinue_0() {
        local hashtable = this.getStartStateHashtable_0();
        if (((hashtable != null) && (hashtable.size_0() > 0))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getHighestLevel_0() {
        return 1;
    }
    

    function createDemoGameCanvasRunnableInterface_0() {
        this.logUtil.putF_3(this.commonStrings.NOT_IMPLEMENTED, this, this.commonStrings.CREATE);
        return ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE();
    }
    

    function createGameCanvasRunnable_1(allBinaryGameLayerManager) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function createGameCanvasRunnableInterface_0() {
        return this.createGameCanvasRunnable_1(this.createGameLayerManager_0());
    }
    

    function demoSetup_0() {
    }
    

    function postDemoSetup_0() {
    }
    

    function setDemo_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "setDemo");
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.start_0();
        ::PrimaryThreadPool.getInstance_0().runTask_1(::DemoRunnable().jinit_DemoRunnable_1(this));
    }
    

    function createGame_0() {
        local CREATE_GAME = "createGame";
        this.logUtil.putF_3(this.commonStrings.START, this, CREATE_GAME);
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.start_0();
        local hashtable = this.getStartStateHashtable_0();
        this.setStartStateHashtable_1(::StdUtil.getInstance_0().NULL_TABLE);
        ::PrimaryThreadPool.getInstance_0().runTask_1(::CreateGameRunnable().jinit_CreateGameRunnable_2(this, hashtable));
        this.logUtil.putF_3(this.commonStrings.END, this, CREATE_GAME);
    }
    

    function isReady_0() {
        return true;
    }
}


