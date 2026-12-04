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

::GameMidlet <- class(::ProgressMidlet) {
    static jclassname = "GameMidlet";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " CommandListener ";
    enumerationUtil = null;
    basicColorFactory = null;
    features = null;
    midletStrings = null;
    myCommandsFactory = null;
    gameStrings = null;
    gameAdStateFactory = null;
    gameStateFactory = null;
    tsUtil = null;
    DISPLAYABLE = null;
    COMMAND_NAME = null;
    NO_COMMAND = null;
    NO_DISPLAYABLE = null;
    COMMAND_ACTION = null;
    PAUSE_APP_BACKGROUND = null;
    UN_PAUSE_APP_BACKGROUND = null;
    aboutCommandProcessor = null;
    webCommandProcessor = null;
    gameMidletStateFactory = null;
    gameStartTimeHelper = null;
    fullScreenUtil = null;
    debugInterface = null;
    allbinaryGameCanvasRunnableInterface = null;
    thread = null;
    loadGameForm = null;
    isFullScreen = false;
    resized = false;
    startedBefore = false;

    function initFields_GameMidlet() {
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.midletStrings = ::MidletStrings.getInstance_0();
        this.myCommandsFactory = ::MyCommandsFactory.getInstance_0();
        this.gameStrings = ::GameStrings.getInstance_0();
        this.gameAdStateFactory = ::GameAdStateFactory.getInstance_0();
        this.gameStateFactory = ::GameStateFactory.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.DISPLAYABLE = " Displayable: ";
        this.COMMAND_NAME = "command Name/Label: ";
        this.NO_COMMAND = "No Command";
        this.NO_DISPLAYABLE = "No Displayable";
        this.COMMAND_ACTION = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("GameMidlet::").append_1(this.midletStrings.COMMAND_ACTION), "toString_0");
        this.PAUSE_APP_BACKGROUND = "pauseAppBackground";
        this.UN_PAUSE_APP_BACKGROUND = "unPauseAppBackground";
        this.aboutCommandProcessor = ::AboutCommandProcessor.getInstance_0();
        this.webCommandProcessor = ::WebCommandProcessor.getInstance_0();
        this.gameMidletStateFactory = ::GameMidletStateFactory.getInstance_0();
        this.gameStartTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(240);
        this.fullScreenUtil = ::FullScreenUtil.getInstance_0();
        ;
        this.allbinaryGameCanvasRunnableInterface = ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE();
        this.thread = ::NullThread.staticGet_NULL_THREAD();
        ;
        this.isFullScreen = false;
        this.resized = false;
        this.startedBefore = false;
    }
    

    function jinit_GameMidlet_1(clientInformationFactory) {
        ::ProgressMidlet.jinit_ProgressMidlet_1.call(this, clientInformationFactory);
        this.initFields_GameMidlet();
        ::SmallIntegerSingletonFactory.getInstance_0().initWithRange_2(0x291, 6);
        this.loadGameForm = ::CommandForm.getNullCommandForm_0();
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.init_1(this);
        ::GameFeatureEventHandler.getInstance_0().addListenerInterface_1(::ChangedGameFeatureListener.getInstance_0());
        ::GamePersistanceSingleton.getInstance_0().clear_0();
        this.debugInterface = ::DebugFactory.getInstance_0();
        this.init_0();
        return this;
    }
    

    function init_0() {
    }
    

    function setDemo_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function createGame_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function mediaShutdown_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function stopAll_0() {
    }
    

    function pauseApp_0() {
        this.pauseAppBackground_1(true);
        local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
        gameAdState.getAdvertisements_0().stopAll_0();
    }
    

    function pauseAppBackground_1(background) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.PAUSE_APP_BACKGROUND);
        if ((this.allbinaryGameCanvasRunnableInterface != ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE())) {
            this.allbinaryGameCanvasRunnableInterface.pause_0();
        } else {
            this.logUtil.putF_3("<<<<<< Null", this, this.PAUSE_APP_BACKGROUND);
        }
        ::AllBinarySensorManager.getInstance_0().shutdown_0();
    }
    

    function unPauseApp_0() {
        this.unPauseAppBackground_1(true);
        local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
        gameAdState.getAdvertisements_0().startAll_0();
    }
    

    function unPauseAppBackground_1(background) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.UN_PAUSE_APP_BACKGROUND);
        ::AllBinarySensorManager.getInstance_0().init_0();
        local gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if ((gameCanvasRunnableInterface != ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE())) {
            gameCanvasRunnableInterface.unPause_0();
        } else {
            this.logUtil.putF_3("<<<<<< Null", this, this.UN_PAUSE_APP_BACKGROUND);
        }
    }
    

    function destroyAppInRunnable_2(unconditional, isProgress) {
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        if (isProgress) {
            progressCanvas.start_0();
            this.commandAction_2(this.myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
        }
        this.destroyApp_1(unconditional);
        if (isProgress) {
            progressCanvas.end_0();
        }
    }
    

    function destroyApp_1(unconditional) {
        local METHOD_NAME = "GameMidlet::destroyApp";
        try {
            ::PreLogUtil.put_3(::jcall(::GameStatisticsFactory.getInstance_0(), "toString_0"), this, METHOD_NAME);
            local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
            gameAdState.getAdvertisements_0().stopAll_0();
            if (!this.isDestroyed_0()) {
                this.stopGameCanvasRunnableInterface_0();
                this.setGameCanvasRunnableInterface_1(::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE());
                this.mediaShutdown_0();
            } else {
                this.logUtil.putF_3("Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, METHOD_NAME);
            }
            ::ProgressMidlet.destroyApp_1.call(this, true);
            ::PreLogUtil.put_3(this.commonStrings.END, this, METHOD_NAME);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
            } else {
                throw jcaught0;
            }
        }
        this.logUtil.putF_3(this.commonStrings.END, this, METHOD_NAME);
    }
    

    function startApp_0() {
        try {
            local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
            gameAdState.getAdvertisements_0().startAll_0();
            local START_APP = "startApp";
            this.logUtil.putF_3(this.commonStrings.START, this, START_APP);
            local gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            if ((gameCanvasRunnableInterface == ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE())) {
                this.gameMidletStateFactory.setCurrentGameState_1(this.gameStateFactory.NO_GAME_STATE);
                this.setDemo_0();
            } else {
                this.logUtil.putF_3("GameCanvasRunnableInterface is available", this, START_APP);
                if ((gameCanvasRunnableInterface == this.getCurrentDisplayable_0())) {
                    this.unPauseAppBackground_1(false);
                } else {
                    this.logUtil.putF_3("GameCanvasRunnableInterface is not current displayable", this, START_APP);
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "startApp", e);
            this.destroyApp_1(false);
            this.notifyDestroyed_0();
            } else {
                throw jcaught1;
            }
        }
    }
    

    function commandAction_2(command, displayable) {
        try {
            local displayableAsString = this.NO_DISPLAYABLE;
            if ((displayable != null)) {
                displayableAsString = ::jcall(displayable, "toString_0");
            }
            local label = this.NO_COMMAND;
            if ((command != null)) {
                label = command.getLabel_0();
            }
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.COMMAND_NAME).append_1(label).append_1(this.DISPLAYABLE).append_1(displayableAsString), "toString_0"), this, this.COMMAND_ACTION);
            local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
            local allbinaryGameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            local gameCanvasRunnableInterface = allbinaryGameCanvasRunnableInterface;
            if ((command == gameCommandsFactory.SHOW_GAME_CANVAS)) {
                if (((this.getDisplay_0().getCurrent_0() != gameCanvasRunnableInterface) && (allbinaryGameCanvasRunnableInterface.getType_0() != ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE().getType_0()))) {
                    this.setDisplay_1(gameCanvasRunnableInterface);
                }
                this.unPauseAppBackground_1(false);
            } else if ((command == gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)) {
                local menuListener = displayable;
                menuListener.close_0();
                this.setDisplay_1(gameCanvasRunnableInterface);
                this.unPauseAppBackground_1(false);
            } else if ((command == gameCommandsFactory.EXIT_COMMAND)) {
                if ((::GameMidletEventHandler.getInstance_0().getEventListenerInterfaceListP_0().size_0() == 0)) {
                    this.exitProgress_1(true);
                }
                ::GameMidletEventHandler.getInstance_0().fireEvent_1(::DemoGameMidletEvent().jinit_DemoGameMidletEvent_2(this, ::DemoGameMidletStateFactory.getInstance_0().NONE));
            } else if ((command == gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND)) {
                this.exitProgress_1(false);
            } else if ((((command == gameCommandsFactory.START_COMMAND) || (command == gameCommandsFactory.RESTART_COMMAND)) || (command == gameCommandsFactory.CONTINUE_COMMAND))) {
                if (((this.gameMidletStateFactory.getCurrentGameState_0() != this.gameStateFactory.PLAYING_GAME_STATE) || (command == gameCommandsFactory.RESTART_COMMAND))) {
                    if (this.gameStartTimeHelper.isTimeTNT_0()) {
                        if (((command == gameCommandsFactory.START_COMMAND) && this.isDemoLoading_0())) {
                            this.logUtil.putF_3("Trying to Start Game Before Loading Complete", this, this.midletStrings.COMMAND_ACTION);
                        } else {
                            this.startedBefore = true;
                            this.createGame_0();
                            this.gameMidletStateFactory.setCurrentGameState_1(this.gameStateFactory.PLAYING_GAME_STATE);
                        }
                    } else {
                        this.logUtil.putF_3("Starting Game Too Often", this, this.midletStrings.COMMAND_ACTION);
                    }
                } else {
                    this.logUtil.putF_3("Already in playing state", this, this.COMMAND_ACTION);
                }
            } else if ((command == gameCommandsFactory.BUY_COMMAND)) {
                local inApplicationPurchaseFactory = ::InApplicationPurchaseFactory.getInstance_0();
                local list = ::LockableFeatureFactory.getInstance_0().getList_0();
                local lockableFeature = list.get_1(0);
                if (((list.size_0() > 0) && !inApplicationPurchaseFactory.isPurchased_1(lockableFeature))) {
                    inApplicationPurchaseFactory.purchase_1(lockableFeature);
                } else {
                    ::TextNotificationUtil.getInstance_0().fireSuccess_1("Already Purchased");
                }
            } else if ((command == gameCommandsFactory.QUIT_COMMAND)) {
                if (this.gameStartTimeHelper.isTimeTNT_0()) {
                    if (::jinstanceof(displayable, "HighScoreTextBox")) {
                        local menuListener = displayable;
                        menuListener.close_0();
                    }
                    this.stopGameCanvasRunnableInterface_0();
                    this.gameMidletStateFactory.setCurrentGameState_1(this.gameStateFactory.NO_GAME_STATE);
                    this.setDemo_0();
                }
            } else if ((command == this.myCommandsFactory.RESUME_COMMAND)) {
                this.unPauseAppBackground_1(false);
            } else if ((command == this.myCommandsFactory.PAUSE_COMMAND)) {
                this.pauseAppBackground_1(false);
            } else if ((command == this.myCommandsFactory.SET_DISPLAYABLE)) {
                this.pauseAppBackground_1(false);
                this.setDisplay_1(displayable);
            } else if ((command == gameCommandsFactory.SET_MENU_DISPLAYABLE)) {
                this.pauseAppBackground_1(false);
                local menuListener = displayable;
                menuListener.open_0();
                this.setDisplay_1(displayable);
            } else if ((command == gameCommandsFactory.START_TRACE)) {
                this.debugInterface.start_0();
                local gameCanvas = allbinaryGameCanvasRunnableInterface;
                gameCanvas.addCommand_1(gameCommandsFactory.STOP_TRACE);
                gameCanvas.removeCommand_1(gameCommandsFactory.START_TRACE);
            } else if ((command == gameCommandsFactory.STOP_TRACE)) {
                this.pauseAppBackground_1(false);
                this.debugInterface.stop_0();
                this.unPauseAppBackground_1(false);
                local gameCanvas = allbinaryGameCanvasRunnableInterface;
                gameCanvas.addCommand_1(gameCommandsFactory.START_TRACE);
                gameCanvas.removeCommand_1(gameCommandsFactory.STOP_TRACE);
            } else if ((command == gameCommandsFactory.DEFAULT_OPTIONS)) {
                local tempDisplayable = displayable;
                if (::jinstanceof(tempDisplayable, "GameOptionsForm")) {
                    ::GameFeatureFormUtil.getInstance_0().setDefault_1(tempDisplayable);
                }
            } else if ((command == ::GameInputMappingInstructionsCanvas.staticGet_DISPLAY())) {
                local tempDisplayable = displayable;
                if (::jinstanceof(tempDisplayable, "GameInputMappingCanvas")) {
                    local gameInputMappingCanvas = tempDisplayable;
                    gameInputMappingCanvas.update_0();
                }
                this.commandAction_2(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingInstructionsCanvas_0());
            } else if (::HighScoreCommandsFactory.getInstance_0().isHighScoreCommand_1(command)) {
                local tempDisplayable = displayable;
                if (::jinstanceof(tempDisplayable, "HighScoresCanvas")) {
                    local highScoresCanvas = tempDisplayable;
                    highScoresCanvas.updateCommand_1(command);
                }
            } else if ((command == ::HighScoreCommands.getInstance_0().DISPLAY)) {
                this.commandAction_2(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.createHighScoresCanvas_0());
            } else if ((command == ::GameInputMappingInstructionsCanvas.staticGet_CLOSE())) {
                local menuListener = displayable;
                menuListener.close_0();
                this.commandAction_2(::GameInputMappingCanvas.staticGet_DISPLAY(), ::NullCanvas.staticGet_NULL_CANVAS());
            } else if ((command == ::GameInputMappingCanvas.staticGet_DISPLAY())) {
                if (::J2MEUtil.isHTML_0()) {
                    this.pauseAppBackground_1(false);
                }
                this.commandAction_2(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingCanvas_0());
            } else if ((command == ::GameInputMappingCanvas.staticGet_DEFAULT())) {
                local tempDisplayable = displayable;
                if (::jinstanceof(tempDisplayable, "GameInputMappingCanvas")) {
                    local gameInputMappingCanvas = tempDisplayable;
                    gameInputMappingCanvas.setDefault_0();
                }
            } else if ((command == ::InGameOptionsForm.staticGet_DISPLAY())) {
                this.pauseAppBackground_1(false);
                local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
                progressCanvas.addNormalPortion_2(50, "In Game Options");
                local layerManager = this.createGameLayerManager_0();
                local inGameOptionsFormFactory = ::InGameOptionsFormFactory.getInstance_0();
                inGameOptionsFormFactory.init_5(this, ::InGameFeatures().jinit_InGameFeatures_0(), "Options In Game", layerManager.getBackgroundBasicColor_0(), layerManager.getForegroundBasicColor_0());
                local inGameOptionsForm = inGameOptionsFormFactory.get_0();
                inGameOptionsForm.setItemStateListener_1(allbinaryGameCanvasRunnableInterface);
                this.commandAction_2(gameCommandsFactory.SET_MENU_DISPLAYABLE, inGameOptionsForm);
            } else if ((command == ::InGameOptionsForm.staticGet_DEFAULT())) {
                local inGameOptionsForm = ::InGameOptionsFormFactory.getInstance_0().get_0();
                ::GameFeatureFormUtil.getInstance_0().setDefault_1(inGameOptionsForm);
            } else if ((command == gameCommandsFactory.DISPLAY_OPTIONS)) {
                ::AllBinaryMediaManager.setMuted_1(true);
                this.stopAll_0();
                local mainFeatureFactory = ::MainFeatureFactory.getInstance_0();
                this.isFullScreen = this.features.isFeature_1(mainFeatureFactory.FULL_SCREEN);
                ::ResizableListenerHandler.getInstance_0().fireEvent_1(true);
                this.setResized_1(false);
                this.commandAction_2(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getGameOptionsForm_0());
            } else if ((command == gameCommandsFactory.CLOSE_OPTIONS)) {
                ::ResizableListenerHandler.getInstance_0().fireEvent_1(false);
                this.commandAction_2(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Close isFullScreen/change: ");
                stringBuffer.appendboolean_1(this.isFullScreen);
                stringBuffer.appendboolean_1(this.fullScreenUtil.isScreenChange_1(this.isFullScreen));
                stringBuffer.append_1(" isResized: ");
                stringBuffer.appendboolean_1(this.isResized_0());
                ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this, this.COMMAND_ACTION);
                if ((this.isResized_0() || this.fullScreenUtil.isScreenChange_1(this.isFullScreen))) {
                    this.updateFullScreen_0();
                }
                ::AllBinaryMediaManager.setMuted_1(false);
            } else if ((command == gameCommandsFactory.DISPLAY_LOAD_FORM)) {
                this.pauseAppBackground_1(false);
                local keyValuePersistance = ::GamePersistanceSingleton.getInstance_0();
                keyValuePersistance.clear_0();
                keyValuePersistance.loadAll_1(this.abeClientInformation);
                if ((this.getLoadGameForm_0() == ::CommandForm.getNullCommandForm_0())) {
                    local layerManager = this.createGameLayerManager_0();
                    this.setLoadGameForm_1(::LoadGameForm().jinit_LoadGameForm_4(this, "Load Game", layerManager.getBackgroundBasicColor_0(), layerManager.getForegroundBasicColor_0()));
                } else {
                    this.getLoadGameForm_0().update_0();
                }
                this.commandAction_2(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getLoadGameForm_0());
            } else if ((command == gameCommandsFactory.LOAD_FILE)) {
                local loadGameForm = this.getLoadGameForm_0();
                local index = loadGameForm.getSelectedId_0();
                if ((index != ::jint(-1))) {
                    local keyValuePersistance = ::GamePersistanceSingleton.getInstance_0();
                    this.setStartStateHashtable_1(keyValuePersistance.get_1(index));
                    local menuListener = this.getLoadGameForm_0();
                    menuListener.close_0();
                    ::PreLogUtil.put_3(::jcall(::BasicMotionGesturesHandler.getInstance_0(), "toString_0"), this, this.COMMAND_ACTION);
                    this.commandAction_2(gameCommandsFactory.START_COMMAND, ::NullCanvas.staticGet_NULL_CANVAS());
                    ::PreLogUtil.put_3(::jcall(::BasicMotionGesturesHandler.getInstance_0(), "toString_0"), this, this.COMMAND_ACTION);
                }
            } else if ((command == gameCommandsFactory.DELETE_FILE)) {
                local loadGameForm = this.getLoadGameForm_0();
                local index = loadGameForm.getSelectedText_0();
                if ((index != ::jint(-1))) {
                    local keyValuePersistance = ::GamePersistanceSingleton.getInstance_0();
                    keyValuePersistance.delete_2(this.abeClientInformation, index);
                    keyValuePersistance.clear_0();
                    keyValuePersistance.loadAllSize_2(this.abeClientInformation, 1);
                    this.getLoadGameForm_0().update_0();
                }
            } else if ((command == gameCommandsFactory.SAVE)) {
                local keyValuePersistance = ::GamePersistanceSingleton.getInstance_0();
                this.pauseAppBackground_1(false);
                keyValuePersistance.save_2(this.abeClientInformation, this.getCurrentStateHashtable_0());
                this.unPauseAppBackground_1(false);
            } else if ((command == ::HighScoreUtil.staticGet_SUBMIT_TEXTBOX_COMMAND())) {
                this.logUtil.putF_3("Submitted Score", this, this.COMMAND_ACTION);
                if (::jinstanceof(displayable, "HighScoreTextBox")) {
                    local highScoreTextBox = displayable;
                    highScoreTextBox.submitted = true;
                }
                allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted_1(true);
                this.commandAction_2(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
            } else if ((command == gameCommandsFactory.DISPLAY_ABOUT)) {
                this.aboutCommandProcessor.process_3(this, gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getAboutCanvas_0());
            } else if ((command == gameCommandsFactory.OPEN_WEB_URL)) {
                this.webCommandProcessor.process_3(this, gameCommandsFactory.OPEN_WEB_URL, ::NullCanvas.staticGet_NULL_CANVAS());
            } else if ((command == gameCommandsFactory.TOGGLE_KEYBOARD)) {
                local virtualKeyboardEventHandler = ::VirtualKeyboardEventHandler.getInstance_0();
                virtualKeyboardEventHandler.fireEvent_1(virtualKeyboardEventHandler.SHOW_EVENT);
            } else if ((::jcall(this.tsUtil, "compareTo_2", command.getLabel_0(), gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel_0()) == 0)) {
                local mainFeatureFactory = ::MainFeatureFactory.getInstance_0();
                local isFullScreen = this.features.isFeature_1(mainFeatureFactory.FULL_SCREEN);
                if (isFullScreen) {
                    this.features.removeDefault_1(mainFeatureFactory.FULL_SCREEN);
                } else {
                    this.features.addDefault_1(mainFeatureFactory.FULL_SCREEN);
                }
                this.updateFullScreen_0();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.EXCEPTION_LABEL).append_1(command.getLabel_0()), "toString_0"), this, this.midletStrings.COMMAND_ACTION, e);
            if ((command != ::GameCommandsFactory.getInstance_0().EXIT_COMMAND)) {
                this.exitProgress_1(false);
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function updateFullScreen_0() {
        local mainFeatureFactory = ::MainFeatureFactory.getInstance_0();
        local isFullScreen = this.features.isFeature_1(mainFeatureFactory.FULL_SCREEN);
        local displayable = this.getDisplay_0().getCurrent_0();
        if (::jinstanceof(displayable, "Canvas")) {
            local canvas = displayable;
            canvas.setFullScreenMode_1(isFullScreen);
        }
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function getInputMappingInstructionsCanvas_0() {
        return ::GameInputMappingInstructionsCanvas().jinit_GameInputMappingInstructionsCanvas_2(this, this.createGameLayerManager_0());
    }
    

    function getInputMappingCanvas_0() {
        return ::GameInputMappingCanvas().jinit_GameInputMappingCanvas_4(this.abeClientInformation, this, this.createGameLayerManager_0(), this.getHelpPaintable_0());
    }
    

    function getAboutCanvas_0() {
        return ::BasicPaintablesCanvas().jinit_BasicPaintablesCanvas_4(this, ::CanvasStrings.getInstance_0().ABOUT, this.createGameLayerManager_0(), ::AboutPaintableFactory.getInstance_0().paintableArray);
    }
    

    function getHelpPaintable_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function createHighScoresCanvas_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function startGameCanvasRunnableInterface_0() {
        local threadFactoryUtil = ::ThreadFactoryUtil.getInstance_0();
        this.thread = threadFactoryUtil.getInstanceGameCanvasRunnable_1(this.allbinaryGameCanvasRunnableInterface);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Thread Priority: ").appendint_1(::jint(this.thread.getPriority_0())), "toString_0"), this, "startGameCanvasRunnableInterface");
        this.allbinaryGameCanvasRunnableInterface.setThread_1(this.thread);
        threadFactoryUtil.start_1(this.thread);
    }
    

    function stopGameCanvasRunnableInterface_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        ::GameNotificationEventHandler.getInstance_0().removeAllListeners_0();
        ::ColorChangeEventHandler.getInstance_0().removeAllListeners_0();
        ::GameEventHandlerUtil.removeAllListeners_0();
        local gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if ((gameCanvasRunnableInterface != ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE())) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Set Running False: ").append_1(::jcall(gameCanvasRunnableInterface, "toString_0")), "toString_0"), this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
            gameCanvasRunnableInterface.setRunning_1(false);
        } else {
            this.logUtil.putF_3("StopGame - Could Not Stop", this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        }
        ::ThreadUtil.getInstance_0().join_1(this.thread);
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        if (this.features.isFeature_1(::MainFeatureFactory.getInstance_0().LOAD_ALL)) {
            progressCanvas.addNormalPortion_2(50, "Stopped Game Runnable");
        } else {
            progressCanvas.addNormalPortion_2(50, "Stopped Main Runnable");
        }
        this.logUtil.putF_3(this.commonStrings.END, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
    }
    

    function getGameCanvasRunnableInterface_0() {
        return this.allbinaryGameCanvasRunnableInterface;
    }
    

    function setGameCanvasRunnableInterface_1(gameCanvasRunnableInterface) {
        this.allbinaryGameCanvasRunnableInterface = gameCanvasRunnableInterface;
    }
    

    function createGameLayerManager_0() {
        local gameInfo = ::GameInfo().jinit_GameInfo_5(::GameTypeFactory.getInstance_0().SINGLE_PLAYER, ::GameMode.staticGet_SERVER(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, 1, 1);
        return ::AllBinaryGameLayerManager().jinit_AllBinaryGameLayerManager_3(this.basicColorFactory.BLACK, this.basicColorFactory.WHITE, gameInfo);
    }
    

    function getGameOptionsForm_0() {
        local layerManager = this.createGameLayerManager_0();
        return ::GameOptionsFormFactory.getInstance_0().init_4(this, "Game Options", layerManager.getBackgroundBasicColor_0(), layerManager.getForegroundBasicColor_0());
    }
    

    function save_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.SAVE);
        local hashtable = this.getCurrentStateHashtable_0();
        ::GamePersistanceSingleton.getInstance_0().save_2(this.abeClientInformation, hashtable);
    }
    

    function getCurrentStateHashtable_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "getCurrentStateHashtable");
        local hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        if ((this.allbinaryGameCanvasRunnableInterface != ::NullGameCanvasRunnable.staticGet_NULL_GAME_CANVAS_RUNNABLE())) {
            local currentHashtable = this.allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable_0();
            local enumeration = currentHashtable.keys_0();
            local key = null;
            while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
                key = this.enumerationUtil.nextElement_1(enumeration);
                hashtable.put_2(key, currentHashtable.get_1(key));
            }
        }
        return hashtable;
    }
    

    function setLoadGameForm_1(loadGameForm) {
        this.loadGameForm = loadGameForm;
    }
    

    function getLoadGameForm_0() {
        return this.loadGameForm;
    }
    

    function setResized_1(resized) {
        this.resized = resized;
    }
    

    function isResized_0() {
        return this.resized;
    }
    

    function isDemoLoading_0() {
        if (this.startedBefore) {
            return false;
        }
        local displayable = this.getDisplay_0().getCurrent_0();
        if (::jinstanceof(displayable, "DemoCanvas")) {
            local demoCanvas = displayable;
            if (demoCanvas.isDemoLoading_0()) {
                return true;
            }
        }
        return false;
    }
}


