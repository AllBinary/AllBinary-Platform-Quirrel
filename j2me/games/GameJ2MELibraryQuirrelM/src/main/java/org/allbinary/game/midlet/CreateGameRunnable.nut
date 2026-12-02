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

::CreateGameRunnable <- class(::JObject) {
    static jclassname = "CreateGameRunnable";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " Runnable ";
    logUtil = null;
    commonStrings = null;
    demoGameMidlet = null;
    hashtable = null;
    startGameMidletEvent = null;

    function initFields_CreateGameRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_CreateGameRunnable_2(demoGameMidlet, hashtable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CreateGameRunnable();
        this.demoGameMidlet = demoGameMidlet;
        this.hashtable = hashtable;
        this.startGameMidletEvent = ::DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, ::DemoGameMidletStateFactory.getInstance_0().START_GAME);
        return this;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            this.demoGameMidlet.commandAction_2(::MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, progressCanvas);
            this.demoGameMidlet.stopGameCanvasRunnableInterface_0();
            this.demoGameMidlet.setGameCanvasRunnableInterface_1(this.demoGameMidlet.createGameCanvasRunnableInterface_0());
            this.demoGameMidlet.getGameCanvasRunnableInterface_0().setLoadStateHashtable_1(this.hashtable);
            this.demoGameMidlet.startGameCanvasRunnableInterface_0();
            ::DemoGameMidletEventHandler.getInstance_0().fireEvent_1(this.startGameMidletEvent);
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


