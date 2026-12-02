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

::StartCanvas <- class(::RunnableCanvas) {
    static jclassname = "StartCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener ";
    basicColorFactory = null;
    features = null;
    openGLFeatureFactory = null;
    myCommandsFactory = null;
    gameAdStateFactory = null;
    gameStateFactory = null;
    gameInputStrings = null;
    formUtil = null;
    basicGameDemoPaintable = null;
    specialAnimationInterface = null;
    paintedSpecialAnimationInterface = null;
    fullScreenUtil = null;
    highScoresHelper = null;
    realHighScoresPaintable = null;
    highScoresPaintable = null;
    state = 0;
    timeDelayHelper = null;
    highScoresFactoryInterface = null;
    menuInputProcessor = null;
    menuForm = null;
    gameInitializationInterfaceFactoryInterface = null;
    initialized = false;
    defaultPaintableInterface = null;
    paintableInterface = null;
    overlayPaintable = null;
    tempWait = 0;
    inputToGameKeyMapping = null;
    gameRunnable = null;
    progressPaintable = null;
    isSingleKeyRepeatableProcessing = false;
    NONE = null;
    gameKeyEventFactory = null;
    SET_STATE = null;
    baseGameStatistics = null;

    function initFields_StartCanvas() {
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        this.myCommandsFactory = ::MyCommandsFactory.getInstance_0();
        this.gameAdStateFactory = ::GameAdStateFactory.getInstance_0();
        this.gameStateFactory = ::GameStateFactory.getInstance_0();
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        this.formUtil = ::FormUtil.getInstance_0();
        this.basicGameDemoPaintable = ::StatePaintableFactory.getInstance_0();
        this.specialAnimationInterface = ::SpecialAnimation.getInstance_0();
        this.paintedSpecialAnimationInterface = ::SpecialAnimation.getInstance_0();
        this.fullScreenUtil = ::FullScreenUtil.getInstance_0();
        this.highScoresHelper = ::HighScoresHelper().jinit_HighScoresHelper_0();
        this.realHighScoresPaintable = ::HighScoresPaintable().jinit_HighScoresPaintable_0();
        this.highScoresPaintable = ::NullPaintable.getInstance_0();
        this.state = 0;
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(6000);
        ;
        this.menuInputProcessor = ::NoMenuInputProcessor.getInstance_0();
        this.menuForm = ::ScrollSelectionForm.getNullScrollSelectionForm_0();
        ;
        this.initialized = false;
        this.defaultPaintableInterface = ::NullPaintable.getInstance_0();
        this.paintableInterface = ::NullPaintable.getInstance_0();
        ;
        this.tempWait = ::NullWaitGameRunnable.getInstance_0().WAIT;
        this.inputToGameKeyMapping = ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0();
        this.gameRunnable = ::NullWaitGameRunnable.getInstance_0();
        this.progressPaintable = ::ProgressCanvasFactory.getLazyInstance_0();
        this.isSingleKeyRepeatableProcessing = this.features.isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS);
        this.NONE = ::GameKeyFactory.getInstance_0().NONE;
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        this.SET_STATE = "setState";
        this.baseGameStatistics = ::GameStatisticsFactory.getInstance_0();
    }
    function staticGet_id() {
        if (!("StartCanvas.id" in ::jstatic)) {
            ::jstatic["StartCanvas.id"] <- 0;
            ::jstatic["StartCanvas.id"] <- 0;
        }
        return ::jstatic["StartCanvas.id"];
    }
    function staticSet_id(value) {
        ::jstatic["StartCanvas.id"] <- value;
        return value;
    };
    function staticGet_BOT_GAME_STATS() {
        if (!("StartCanvas.BOT_GAME_STATS" in ::jstatic)) {
            ::jstatic["StartCanvas.BOT_GAME_STATS"] <- null;
            ::jstatic["StartCanvas.BOT_GAME_STATS"] <- "Bot Game Statistics: ";
        }
        return ::jstatic["StartCanvas.BOT_GAME_STATS"];
    }
    function staticSet_BOT_GAME_STATS(value) {
        ::jstatic["StartCanvas.BOT_GAME_STATS"] <- value;
        return value;
    };
    

    function jinit_StartCanvas_7(abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) {
        ::RunnableCanvas.jinit_RunnableCanvas_3.call(this, commandListener, ::CurrentDisplayableFactory.getInstance_0().DEFAULT_CHILD_NAME_LIST, true);
        this.initFields_StartCanvas();
        this.setWait_1(::NullWaitGameRunnable.getInstance_0().WAIT);
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        ::GameInitializationUtil.getInstance_0().initDemo_3(abeClientInformation, this, gameInitializationInterfaceFactoryInterface);
        ::ResizableListenerHandler.getInstance_0().fireEvent_1(false);
        this.overlayPaintable = overlayPaintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.setDefaultPaintableInterface_1(paintable);
        this.setPaintableInterface_1(this.getDefaultPaintableInterface_0());
        if (isContinue) {
            this.addCommand_1(::GameCommandsFactory.getInstance_0().CONTINUE_COMMAND);
        }
        if (::ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(::GameFeatureFactory.getInstance_0().SOUND)) {
            this.mediaInit_0();
        }
        ::DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this);
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        try {
            local scrollSelectionForm = this.getMenuForm_0();
            if ((scrollSelectionForm != null)) {
                local formType = ::FormTypeFactory.getInstance_0().getFormType_0();
                local rectangle = this.formUtil.createFormRectangle_0();
                scrollSelectionForm.init_2(rectangle, formType);
            }
            this.overlayPaintable.init_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getCustomCommands_0() {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        if (::J2MEUtil.isHTML_0()) {
            local commandArray = [gameCommandsFactory.START_COMMAND, ::HighScoreCommands.getInstance_0().DISPLAY, ::GameInputMappingCanvas.staticGet_DISPLAY(), gameCommandsFactory.DISPLAY_ABOUT];
            return commandArray;
        } else {
            local commandList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            commandList.add_1(gameCommandsFactory.START_COMMAND);
            local inApplicationPurchaseFactory = ::InApplicationPurchaseFactory.getInstance_0();
            if (inApplicationPurchaseFactory.isEnabled_0()) {
                local list = ::LockableFeatureFactory.getInstance_0().getList_0();
                if (((list.size_0() > 0) && !inApplicationPurchaseFactory.isPurchased_1(list.get_1(0)))) {
                    commandList.add_1(gameCommandsFactory.BUY_COMMAND);
                }
            }
            commandList.add_1(::HighScoreCommands.getInstance_0().DISPLAY);
            try {
                local isOverScan = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0();
                if (::SWTUtil.staticGet_isSWT()) {
                    commandList.add_1(::GameInputMappingCanvas.staticGet_DISPLAY());
                } else if (!isOverScan) {
                    commandList.add_1(gameCommandsFactory.DISPLAY_OPTIONS);
                    commandList.add_1(gameCommandsFactory.DISPLAY_LOAD_FORM);
                    commandList.add_1(::GameInputMappingCanvas.staticGet_DISPLAY());
                }
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                } else {
                    throw jcaught1;
                }
            }
            commandList.add_1(gameCommandsFactory.DISPLAY_ABOUT);
            local commandArray = commandList.toArray_0();
            return commandArray;
        }
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        local commandArray = this.getCustomCommands_0();
        local size = commandArray.len();
        for (local index = 0; (index < size); index++) {
            this.addCommand_1(commandArray[index]);
        }
        ::CustomGameMenuUtil.add_1(this);
        this.setCommandListener_1(cmdListener);
    }
    

    function initPostPaint_0() {
    }
    

    function mediaInit_0() {
        ::AllBinaryMediaManager.init_1(::EarlySoundsFactory.getInstance_0());
    }
    

    function itemStateChanged_1(item) {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    function initMenu_0() {
        this.close_0();
        this.open_0();
    }
    

    function open_0() {
        ::BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.getMenuInputProcessor_0());
        ::GameKeyEventHandler.getInstance_0().addListener_1(this.getMenuInputProcessor_0());
    }
    

    function close_0() {
        ::BasicMotionGesturesHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0());
        ::GameKeyEventHandler.getInstance_0().removeListener_1(this.getMenuInputProcessor_0());
    }
    

    function getSourceId_0() {
        return ::StartCanvas.staticGet_id();
    }
    

    function keyPressed_1(keyCode) {
        this.keyPressedByDevice_2(keyCode, 0);
    }
    

    function keyReleased_1(keyCode) {
        this.keyReleasedByDevice_2(keyCode, 0);
    }
    

    function keyRepeated_1(keyCode) {
        this.keyRepeatedByDevice_2(keyCode, 0);
    }
    

    function keyPressedByDevice_2(keyCode, deviceId) {
        this.addGameKeyEvent_2(keyCode, false);
    }
    

    function keyReleasedByDevice_2(keyCode, deviceId) {
        this.removeGameKeyEvent_2(keyCode, false);
    }
    

    function keyRepeatedByDevice_2(keyCode, deviceId) {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent_2(keyCode, true);
        }
    }
    

    function addGameKeyEvent_2(keyCode, repeated) {
        try {
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(this, keyCode);
            if ((gameKey != this.NONE)) {
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this, gameKey);
                ::DownGameKeyEventHandler.getInstance_0().fireEvent_1(gameKeyEvent);
            } else {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.NO_KEY).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function removeGameKeyEvent_2(keyCode, repeated) {
        try {
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(this, keyCode);
            if ((gameKey != this.NONE)) {
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this, gameKey);
                ::UpGameKeyEventHandler.getInstance_0().fireEvent_1(gameKeyEvent);
            } else {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.NO_KEY).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function pause_0() {
        this.close_0();
        this.setPaused_1(true);
    }
    

    function unPause_0() {
        this.open_0();
        this.setPaused_1(false);
    }
    

    function isPausable_0() {
        if ((::CurrentDisplayableFactory.getInstance_0().getUsedRunnable_0() == ::NullWaitGameRunnable.getInstance_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function isGameOver_0() {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.NOT_IMPLEMENTED).append_1(" since not a game"), "toString_0"), this, "isGameOver");
        return false;
    }
    

    function setLoadStateHashtable_1(hashtable) {
        this.logUtil.putF_3("Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable");
    }
    

    function getLoadStateHashtable_0() {
        this.logUtil.putF_3("Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable");
        return this.stdUtil.NULL_TABLE;
    }
    

    function getCurrentStateHashtable_0() {
        this.logUtil.putF_3("Trying to save the AI lol", this, "getCurrentStateHashtable");
        return this.stdUtil.NULL_TABLE;
    }
    

    function setHighScoreSubmitted_1(isNotUsed) {
    }
    

    function paint_1(graphics) {
        this.paintableInterface.paint_1(graphics);
        this.paintedSpecialAnimationInterface.paintXY_3(graphics, 0, 0);
        this.highScoresPaintable.paint_1(graphics);
        this.getBasicGameDemoPaintable_0().paint_1(graphics);
        this.overlayPaintable.paint_1(graphics);
        this.progressPaintable.paint_1(graphics);
    }
    

    function paintThreed_1(graphics) {
        this.paintableInterface.paintThreed_1(graphics);
        this.paintedSpecialAnimationInterface.paintThreedXYZ_4(graphics, 0, 0, 0);
    }
    

    function processGameOver_0() {
        this.logUtil.putF_3("Not Implemented since not a game", this, "setGameOver");
    }
    

    function demoStateChange_0() {
        local newState = ::jint(this.state + 1);
        if ((newState > 2)) {
            newState = 0;
        } else if ((newState == 2)) {
            if (!this.highScoresHelper.isAnyHighScores_0()) {
                newState = 0;
            } else {
                local highScores = this.highScoresHelper.getNextHighScores_0();
                if ((highScores == ::NullHighScoresSingletonFactory.getInstance_0())) {
                    newState = 0;
                } else {
                    this.getRealHighScoresPaintable_0().setHighScores_1(highScores);
                }
            }
        }
        this.setState_1(newState);
        this.updateDemoState_0();
    }
    

    function updateDemoState_0() {
        ::PreLogUtil.put_3(::jcall(::SmallIntegerSingletonFactory.getInstance_0().createInstance_1(this.state), "toString_0"), this, this.SET_STATE);
        this.getBasicGameDemoPaintable_0().setState_1(this.state);
        if ((this.state == 0)) {
            this.highScoresPaintable = ::NullPaintable.getInstance_0();
            this.paintedSpecialAnimationInterface = this.getSpecialAnimationInterface_0();
            this.getSpecialAnimationInterface_0().reset_0();
        } else if ((this.state == 1)) {
            this.paintedSpecialAnimationInterface = ::SpecialAnimation.getInstance_0();
        } else if ((this.state == 2)) {
            this.highScoresPaintable = this.getRealHighScoresPaintable_0();
        }
        local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
        gameAdState.processPageAdState_0();
    }
    

    function getNextRandom_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function createGameLayerManager_1(randomValue) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function createRunnable_1(randomLevel) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function createCanvas_0() {
        this.highScoresPaintable = ::NullPaintable.getInstance_0();
        local randomLevel = this.getNextRandom_0();
    }
    

    function start_0() {
    }
    

    function preDemoProcess_0() {
        this.overlayPaintable.update_0();
    }
    

    function process_0() {
        this.getMenuInputProcessor_0().processInputList_0();
        this.preDemoProcess_0();
        if ((this.state == 0)) {
            local indexedAnimationBehavior = this.getSpecialAnimationInterface_0().getAnimationBehavior_0();
            if ((indexedAnimationBehavior.loopIndex < 1)) {
                this.timeDelayHelper.setStartTimeTNT_0();
            }
            local demoGameMidlet = this.getCustomCommandListener_0();
        }
    }
    

    function startDemoGame_0() {
    }
    

    function processGame_0() {
        this.gameRunnable.run_0();
        this.specialAnimationInterface.nextFrame_0();
        this.process_0();
    }
    

    function run_0() {
        this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
        try {
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            progressCanvas.addNormalPortion_2(50, "Demo Thread");
            this.setCurrentThread_0();
            this.setRunning_1(true);
            if (this.features.isFeature_1(::MainFeatureFactory.getInstance_0().LOAD_ONDEMAND)) {
                progressCanvas.end_0();
            } else {
                progressCanvas.addNormalPortion_2(50, "Demo Thread Running");
            }
            this.fullScreenUtil.initOnRun_2(this, this.getCustomCommandListener_0());
            this.initMenu_0();
            this.initPostPaint_0();
            this.updateDemoState_0();
            if (this.features.isDefault_1(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                ::OpenGLThreadUtil.getInstance_0().onResume_0();
            }
            if ((this.features.isDefault_1(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || ::J2MEUtil.isHTML_0())) {
            } else {
                while (this.isRunning_0()) {
                    this.loopTimeHelper.setStartTimeTNT_0();
                    this.processGame_0();
                    this.processLoopSleep_0();
                }
                this.end_0();
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught4;
            }
        }
        this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
    }
    

    function setRunning_1(running) {
        ::RunnableCanvas.setRunning_1.call(this, running);
        try {
            if ((((this.features.isDefault_1(this.openGLFeatureFactory.OPENGL) || ::J2MEUtil.isHTML_0())) && !running)) {
                local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
                currentDisplayableFactory.clearRunnable_0();
                this.end_0();
            }
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function end_0() {
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        this.baseGameStatistics.add_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::StartCanvas.staticGet_BOT_GAME_STATS()).append_1(::jcall(this.baseGameStatistics, "toString_0")).append_1(::CommonSeps.getInstance_0().NEW_LINE), "toString_0"));
        this.baseGameStatistics.init_0();
        if (this.features.isFeature_1(::MainFeatureFactory.getInstance_0().LOAD_ONDEMAND)) {
            progressCanvas.start_0();
        }
        this.logUtil.putF_3("Demo End", this, this.commonStrings.RUN);
        this.close_0();
        ::DisplayChangeEventHandler.getInstance_0().removeListener_1(this);
    }
    

    function setGameState_1(gameState) {
    }
    

    function getGameState_0() {
        return this.gameStateFactory.PLAYING_GAME_STATE;
    }
    

    function getState_0() {
        return this.state;
    }
    

    function setState_1(state) {
        this.state = state;
    }
    

    function isHighScoreSubmitted_0() {
        this.logUtil.putF_3("Wow the AI got a high score!", this, "isHighScoreSubmitted");
        return false;
    }
    

    function getRealHighScoresPaintable_0() {
        return this.realHighScoresPaintable;
    }
    

    function setSpecialAnimationInterface_1(specialAnimationInterface) {
        specialAnimationInterface.setFrame_1(0);
        this.specialAnimationInterface = specialAnimationInterface;
    }
    

    function getSpecialAnimationInterface_0() {
        return this.specialAnimationInterface;
    }
    

    function setPaintableInterface_1(paintableInterface) {
        this.paintableInterface = paintableInterface;
    }
    

    function getPaintableInterface_0() {
        return this.paintableInterface;
    }
    

    function setDefaultPaintableInterface_1(defaultPaintableInterface) {
        this.defaultPaintableInterface = defaultPaintableInterface;
    }
    

    function getDefaultPaintableInterface_0() {
        return this.defaultPaintableInterface;
    }
    

    function getHighScoresFactoryInterface_0() {
        return this.highScoresFactoryInterface;
    }
    

    function setMenuInputProcessor_1(menuInputProcessor) {
        this.menuInputProcessor = menuInputProcessor;
    }
    

    function getMenuInputProcessor_0() {
        return this.menuInputProcessor;
    }
    

    function getMenuForm_0() {
        return this.menuForm;
    }
    

    function setMenuForm_1(menuForm) {
        this.menuForm = menuForm;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
    

    function getOverlayPaintable_0() {
        return this.overlayPaintable;
    }
    

    function setBasicGameDemoPaintable_1(basicGameDemoPaintable) {
        this.basicGameDemoPaintable = basicGameDemoPaintable;
    }
    

    function getBasicGameDemoPaintable_0() {
        return this.basicGameDemoPaintable;
    }
    

    function setTempWait_1(tempWait) {
        this.tempWait = tempWait;
    }
    

    function getTempWait_0() {
        return this.tempWait;
    }
    

    function isSingleThread_0() {
        return (::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0() || ::SWTUtil.staticGet_isSWT());
    }
    

    function isRunningInAnotherThread_0() {
        local features = ::Features.getInstance_0();
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if (features.isDefault_1(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
            return true;
        } else {
            return this.isRunning_0();
        }
    }
    

    function getGameInitializationInterfaceFactoryInterface_0() {
        return this.gameInitializationInterfaceFactoryInterface;
    }
    

    function getTitle_0() {
        return ::RunnableCanvas.getTitle_0.call(this);
    }
    

    function isPaused_0() {
        return ::RunnableCanvas.isPaused_0.call(this);
    }
    

    function getType_0() {
        return ::RunnableCanvas.getType_0.call(this);
    }
}


