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

::NullGameCanvas <- class(::AllBinaryGameCanvas) {
    static jclassname = "NullGameCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullGameCanvas"];
    runningNull = false;

    function initFields_NullGameCanvas() {
        this.runningNull = true;
    }
    function staticGet_instance() {
        if (::NullGameCanvas.jclinitstate[0] != 3) {
            ::jclinit(::NullGameCanvas);
            if (!("NullGameCanvas.instance" in ::jstatic)) {
                ::jstatic["NullGameCanvas.instance"] <- null;
                ::jstatic["NullGameCanvas.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["NullGameCanvas.instance"];
    }
    function staticSet_instance(value) {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        ::jstatic["NullGameCanvas.instance"] <- value;
        return value;
    };
    function staticGet_NO_GAME() {
        if (!("NullGameCanvas.NO_GAME" in ::jstatic)) ::jstatic["NullGameCanvas.NO_GAME"] <- "No Background Game";
        return ::jstatic["NullGameCanvas.NO_GAME"];
    }
    function staticSet_NO_GAME(value) {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        ::jstatic["NullGameCanvas.NO_GAME"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("NullGameCanvas.TYPE" in ::jstatic)) ::jstatic["NullGameCanvas.TYPE"] <- 1;
        return ::jstatic["NullGameCanvas.TYPE"];
    }
    function staticSet_TYPE(value) {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        ::jstatic["NullGameCanvas.TYPE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullGameCanvas, ["instance", "NO_GAME", "TYPE"]);
    }
    

    function createNull_0() {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        try {
            return ::NullGameCanvas().jinit_NullGameCanvas_1(::AllBinaryGameLayerManager.getNullInstance_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::LogUtil.getInstance_0().put_4(::CommonStrings.getInstance_0().EXCEPTION, "NullGameCanvas", ::CommonStrings.getInstance_0().GET_INSTANCE, e);
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstance_0() {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        if ((::NullGameCanvas.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::NullGameCanvas.staticSet_instance(::NullGameCanvas.createNull_0());
        }
        return ::NullGameCanvas.staticGet_instance();
    }
    

    function createCanvas_1(gameLayerManager) {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        local nullGameCanvas = ::NullGameCanvas().jinit_NullGameCanvas_1(gameLayerManager);
        nullGameCanvas.setInitialized_1(true);
        nullGameCanvas.setTitle_1(::NullGameCanvas.staticGet_NO_GAME());
        return nullGameCanvas;
    }
    

    function jinit_NullGameCanvas_1(gameLayerManager) {
        if (::NullGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullGameCanvas);
        ::AllBinaryGameCanvas.jinit_AllBinaryGameCanvas_5.call(this, ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER(), gameLayerManager, ::NoHighScoresFactory.getInstance_0(), ::BasicBuildGameInitializerFactory.staticGet_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY(), false);
        this.initFields_NullGameCanvas();
        ::AllBinaryGameCanvas.setWait_1.call(this, 1200);
        return this;
    }
    

    function isGameOver_0() {
        return false;
    }
    

    function setRunning_1(running) {
        this.runningNull = running;
    }
    

    function isRunning_0() {
        return this.runningNull;
    }
    

    function pause_0() {
        this.setPaused_1(true);
    }
    

    function unPause_0() {
        this.setPaused_1(false);
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.setCommandListener_1(cmdListener);
    }
    

    function buildGameInit_1(isProgress) {
    }
    

    function draw_1_jGraphics_(graphics) {
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getType_0() {
        return ::NullGameCanvas.staticGet_TYPE();
    }
}


