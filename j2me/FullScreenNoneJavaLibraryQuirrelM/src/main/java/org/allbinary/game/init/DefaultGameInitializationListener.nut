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
// package org.allbinary.game.init

::DefaultGameInitializationListener <- class(::JObject) {
    static jclassname = "DefaultGameInitializationListener";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " GameInitializedListenerInterface ";
    logUtil = null;
    swtJOGLProcessor = null;
    firstTime = false;

    function initFields_DefaultGameInitializationListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.swtJOGLProcessor = ::SWTJOGLProcessor.getInstance_0();
        this.firstTime = true;
    }
    

    function jinit_DefaultGameInitializationListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DefaultGameInitializationListener();
        local gameInitializedEventHandler = ::GameInitializedEventHandler.getInstance_0();
        gameInitializedEventHandler.removeAllListeners_0();
        gameInitializedEventHandler.addListenerInterface_1(this);
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onGameInitialized_1(gameInitializedEvent) {
        local ON_GAME_INITIALIZED = "onGameInitialized";
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            this.logUtil.putF_3(commonStrings.START, this, ON_GAME_INITIALIZED);
            while (!this.swtJOGLProcessor.isHolderCreated_0()) {
                this.logUtil.putF_3(commonStrings.UPDATE, this, ON_GAME_INITIALIZED);
                ::Thread.sleep_1(20);
            }
            ::FeatureResourceInitializationUtil.getInstance_0().init_1(gameInitializedEvent.getLevel_0());
            if (this.firstTime) {
                this.firstTime = false;
            } else {
                this.swtJOGLProcessor.onSurfaceChanged_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(commonStrings.EXCEPTION, this, ON_GAME_INITIALIZED, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


