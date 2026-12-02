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
// package org.allbinary.game.score.displayable

::HighScoresCanvas <- class(::GameCommandCanvas) {
    static jclassname = "HighScoresCanvas";
    static jpackage = "org.allbinary.game.score.displayable";
    static jinterfaces = " HighScoresResultsListener ";
    paintable = null;
    highScoreCommandsFactory = null;
    waitPaintable = null;
    highScoresPaintable = null;
    highScoresFactoryInterface = null;
    colorFillPaintable = null;
    highScoresHelper = null;
    gameInfo = null;
    highScoresCanvasInputProcessor = null;
    currentCommand = null;
    hasPainted = false;

    function initFields_HighScoresCanvas() {
        this.paintable = ::NullPaintable.getInstance_0();
        this.highScoreCommandsFactory = ::HighScoreCommandsFactory.getInstance_0();
        this.waitPaintable = ::SimpleTextPaintable().jinit_SimpleTextPaintable_2(this.commonStrings.PLEASE_WAIT_FOR_SERVER, ::BasicColorFactory.getInstance_0().WHITE);
        ;
        ;
        ;
        this.highScoresHelper = ::HighScoresHelperBase().jinit_HighScoresHelperBase_0();
        ;
        ;
        this.currentCommand = this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[0];
        this.hasPainted = false;
    }
    function staticGet_NAME() {
        if (!("HighScoresCanvas.NAME" in ::jstatic)) {
            ::jstatic["HighScoresCanvas.NAME"] <- null;
            ::jstatic["HighScoresCanvas.NAME"] <- "HighScoresCanvas";
        }
        return ::jstatic["HighScoresCanvas.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["HighScoresCanvas.NAME"] <- value;
        return value;
    };
    

    function jinit_HighScoresCanvas_6(commandListener, allBinaryGameLayerManager, gameInfo, paintable, highScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface) {
        ::GameCommandCanvas.jinit_GameCommandCanvas_4.call(this, commandListener, ::HighScoresCanvas.staticGet_NAME(), allBinaryGameLayerManager.getBackgroundBasicColor_0(), allBinaryGameLayerManager.getForegroundBasicColor_0());
        this.initFields_HighScoresCanvas();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.highScoresPaintable = paintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresCanvasInputProcessor = highScoresCanvasInputProcessorFactoryInterface.getInstance_1(this);
        this.gameInfo = gameInfo;
        this.waitPaintable.setBasicColorP_1(allBinaryGameLayerManager.getForegroundBasicColor_0());
        this.getHighScoresPaintable_0().setBasicColorP_1(allBinaryGameLayerManager.getForegroundBasicColor_0());
        this.colorFillPaintable = ::ColorFillPaintableFactory.getInstance_0().getInstance_2(allBinaryGameLayerManager.getBackgroundBasicColor_0(), false);
        if ((this.highScoresHelper.getHighScoresArray_0().len() == ::NoHighScoresFactory.getInstance_0().NO_HIGH_SCORES.len())) {
            this.setPaintable_1(this.waitPaintable);
        } else {
            this.logUtil.putF_3("Show HighScores that are already loaded", this, this.commonStrings.CONSTRUCTOR);
            this.updateCommand_1(this.currentCommand);
            this.setPaintable_1(this.getHighScoresPaintable_0());
        }
        ::SecondaryThreadPool.getInstance_0().runTask_1(::HighScoreRunnable().jinit_HighScoreRunnable_1(this));
        return this;
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommand_1(::GameCommandsFactory.getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener_1(cmdListener);
    }
    

    function open_0() {
        ::GameCommandCanvas.open_0.call(this);
        this.highScoresCanvasInputProcessor.open_0();
    }
    

    function close_0() {
        ::GameCommandCanvas.close_0.call(this);
        this.highScoresCanvasInputProcessor.close_0();
    }
    

    function paint_1(graphics) {
        this.colorFillPaintable.paint_1(graphics);
        this.paintable.paint_1(graphics);
        if ((this.waitPaintable != this.paintable)) {
            this.highScoresCanvasInputProcessor.paint_1(graphics);
        }
        ::GameCommandCanvas.paint_1.call(this, graphics);
        this.hasPainted = true;
    }
    

    function executeUpdate_0() {
        try {
            this.highScoresFactoryInterface.fetchHighScores_2(this.getGameInfo_0(), this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getHighScoresPaintable_0() {
        return this.highScoresPaintable;
    }
    

    function setHighScoresArray_1(highScoresArray) {
        try {
            if ((highScoresArray != null)) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).appendint_1(highScoresArray.len()), "toString_0"), this, "setHighScoresArray");
            } else {
                this.logUtil.putF_3(this.commonStrings.START, this, "setHighScoresArray");
            }
            this.highScoresHelper.setHighScoresArray_1(highScoresArray);
            this.updateCommand_1(this.currentCommand);
            this.setPaintable_1(this.getHighScoresPaintable_0());
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function updateCommand_1(command) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(::jcall(this.stringUtil, "toString_1", command)), "toString_0"), this, this.commonStrings.UPDATE);
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        if (this.highScoreCommandsFactory.isHighScoreCommand_1(command)) {
            local index = this.highScoreCommandsFactory.getIndex_1(command);
            local nextIndex = ::jint(index + 1);
            local highScoresArray = this.highScoresHelper.getHighScoresArray_0();
            if ((nextIndex >= highScoresArray.len())) {
                nextIndex = 0;
            }
            if ((highScoresArray.len() > 0)) {
                this.getHighScoresPaintable_0().setHighScores_1(highScoresArray[index]);
            } else {
                this.getHighScoresPaintable_0().setHighScores_1(::NullHighScoresSingletonFactory.getInstance_0());
            }
            if ((index != nextIndex)) {
                this.removeAllCommands_0();
                this.addCommand_1(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
                this.addCommand_1(this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[nextIndex]);
            }
        }
        this.currentCommand = command;
        this.close_0();
        ::GameCommandCanvas.initMenu_0.call(this);
        this.open_0();
        this.repaintBehavior.onChangeRepaint_1(this);
    }
    

    function getGameInfo_0() {
        return this.gameInfo;
    }
    

    function setPaintable_1(paintable) {
        this.paintable = paintable;
        this.repaintBehavior.onChangeRepaint_1(this);
    }
}


