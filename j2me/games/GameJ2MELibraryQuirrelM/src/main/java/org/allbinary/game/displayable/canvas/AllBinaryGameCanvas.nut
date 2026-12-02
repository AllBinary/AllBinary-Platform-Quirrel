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

::AllBinaryGameCanvas <- class(::RunnableCanvas) {
    static jclassname = "AllBinaryGameCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface ";
    basicColorFactory = null;
    basicSetColorUtil = null;
    touchFeatureFactory = null;
    openGLFeatureFactory = null;
    touchButtonFactory = null;
    gameAdStateFactory = null;
    gameStrings = null;
    gameInputStrings = null;
    gameStateFactory = null;
    gameTickTimeDelayHelper = null;
    gameTickDisplayInfoSingleton = null;
    gameRunnable = null;
    gamePauseRunnable = null;
    formUtil = null;
    myFormUtil = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    gameSpecificPaintable = null;
    sensorGameUpdateProcessor = null;
    endGameInfo = null;
    startIntermissionInterface = null;
    endLevelIntermissionInterface = null;
    gameLayerManager = null;
    gameState = null;
    gameOver = false;
    initialized = false;
    gameStateTimeHelper = null;
    highScoresHelper = null;
    highScoreSubmitted = false;
    realHighScoresPaintable = null;
    highScoresPaintable = null;
    localPlayerGameInputList = null;
    isCheating = false;
    hashtable = null;
    isSingleKeyRepeatableProcessing = false;
    gameInitializationInterfaceFactoryInterface = null;
    touchButtonsPaintable = null;
    touchPaintable = null;
    cheatProcessor = null;
    gameInputProcessor = null;
    endGameProcessor = null;
    realEndGameProcessor = null;
    startIntermissionProcessor = null;
    realStartIntermissionProcessor = null;
    endGamePaintable = null;
    endGameStatePaintable = null;
    nonBotPaintable = null;
    intermissionPaintable = null;
    startIntermissionPaintable = null;
    mainStateProcessor = null;
    processGameProcessor = null;
    highScoresFactoryInterface = null;
    startLevel = 0;
    mainMenuInputProcessor = null;
    popupMenuInputProcessor = null;
    menuInputProcessor = null;
    menuForm = null;
    formPaintable = null;
    openMenuPaintable = null;
    menuPaintable = null;
    currentTouchInputFactory = null;
    colorFillPaintable = null;
    baseGameStatistics = null;
    primaryPlayerQueue = null;
    secondaryPlayerQueue = null;
    BUILD_GAME = null;
    gameTypeFactory = null;
    screenCapture = null;
    basicMotionGesturesHandler = null;
    gameKeyEventHandler = null;
    gameBehavior = null;
    menuBehavior = null;
    progressPaintable = null;
    fontHeightP = 0;
    gameCanvasStartListener = null;
    rawGameInputProcessor = null;
    rawInputProcessor = null;
    inputProcessor = null;
    YIELD_SLEEP = 0;

    function initFields_AllBinaryGameCanvas() {
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.touchFeatureFactory = ::TouchFeatureFactory.getInstance_0();
        this.openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        this.touchButtonFactory = ::TouchButtonFactory.getInstance_0();
        this.gameAdStateFactory = ::GameAdStateFactory.getInstance_0();
        this.gameStrings = ::GameStrings.getInstance_0();
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        this.gameStateFactory = ::GameStateFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.gameRunnable = ::GameCanvasRunnable().jinit_GameCanvasRunnable_1(this);
        this.gamePauseRunnable = ::GameCanvasPauseRunnable().jinit_GameCanvasPauseRunnable_1(this);
        this.formUtil = ::FormUtil.getInstance_0();
        this.myFormUtil = ::MyFormUtil.getInstance_0();
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.gameSpecificPaintable = ::NullPaintable.getInstance_0();
        this.sensorGameUpdateProcessor = ::SingleSensorGameUpdateProcessor().jinit_SingleSensorGameUpdateProcessor_0();
        this.endGameInfo = ::EndGameInfo().jinit_EndGameInfo_0();
        this.startIntermissionInterface = ::Intermission().jinit_Intermission_0();
        this.endLevelIntermissionInterface = ::Intermission().jinit_Intermission_0();
        this.gameLayerManager = ::AllBinaryGameLayerManager.getNullInstance_0();
        this.gameState = this.gameStateFactory.NO_GAME_STATE;
        this.gameOver = false;
        this.initialized = false;
        this.gameStateTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        ;
        this.highScoreSubmitted = false;
        this.realHighScoresPaintable = ::HighScoresPaintable().jinit_HighScoresPaintable_0();
        this.highScoresPaintable = ::NullPaintable.getInstance_0();
        this.localPlayerGameInputList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.isCheating = false;
        this.hashtable = this.stdUtil.NULL_TABLE;
        this.isSingleKeyRepeatableProcessing = false;
        this.gameInitializationInterfaceFactoryInterface = ::BasicBuildGameInitializerFactory.staticGet_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY();
        this.touchButtonsPaintable = ::NullPaintable.getInstance_0();
        this.touchPaintable = ::NullPaintable.getInstance_0();
        this.cheatProcessor = ::NoPlayerGameInput.getInstance_0();
        this.gameInputProcessor = ::Processor.getInstance_0();
        this.endGameProcessor = ::Processor.getInstance_0();
        this.realEndGameProcessor = ::Processor.getInstance_0();
        this.startIntermissionProcessor = ::Processor.getInstance_0();
        this.realStartIntermissionProcessor = ::Processor.getInstance_0();
        this.endGamePaintable = ::NullPaintable.getInstance_0();
        this.endGameStatePaintable = ::NullPaintable.getInstance_0();
        this.nonBotPaintable = ::NullPaintable.getInstance_0();
        this.intermissionPaintable = ::NullPaintable.getInstance_0();
        this.startIntermissionPaintable = ::NullInitUpdatePaintable.getInstance_0();
        this.mainStateProcessor = ::Processor.getInstance_0();
        this.processGameProcessor = ::Processor.getInstance_0();
        ;
        this.startLevel = 0;
        this.mainMenuInputProcessor = ::NoMenuInputProcessor.getInstance_0();
        this.popupMenuInputProcessor = ::NoMenuInputProcessor.getInstance_0();
        this.menuInputProcessor = ::NoMenuInputProcessor.getInstance_0();
        this.menuForm = ::ScrollSelectionForm.getNullScrollSelectionForm_0();
        this.formPaintable = ::NullPaintable.getInstance_0();
        this.openMenuPaintable = ::NullPaintable.getInstance_0();
        this.menuPaintable = ::NullPaintable.getInstance_0();
        this.currentTouchInputFactory = ::NoButtonsTouchInputFactory.getInstance_0();
        this.colorFillPaintable = ::ColorFillPaintableFactory.getInstance_0().getInstance_2(this.basicColorFactory.BLACK, true);
        this.baseGameStatistics = ::GameStatisticsFactory.getInstance_0();
        this.primaryPlayerQueue = ::PrimaryPlayerQueueFactory.getInstance_0();
        this.secondaryPlayerQueue = ::SecondaryPlayerQueueFactory.getInstance_0();
        this.BUILD_GAME = "buildGame";
        this.gameTypeFactory = ::GameTypeFactory.getInstance_0();
        this.screenCapture = ::ScreenCaptureFactory.getInstance_0();
        this.basicMotionGesturesHandler = ::BasicMotionGesturesHandler.getInstance_0();
        this.gameKeyEventHandler = ::GameKeyEventHandler.getInstance_0();
        this.gameBehavior = null;
        this.menuBehavior = null;
        this.progressPaintable = ::ProgressCanvasFactory.getLazyInstance_0();
        this.fontHeightP = 0;
        this.gameCanvasStartListener = ::NullDemoPaintable.staticGet_NULL_DEMO_PAINTABLE();
        this.rawGameInputProcessor = ::GameCanvasInputProcessor().jinit_GameCanvasInputProcessor_1(this);
        this.rawInputProcessor = ::FormInputProcessor().jinit_FormInputProcessor_1(this);
        this.inputProcessor = this.getRawGameInputProcessor_0();
        this.YIELD_SLEEP = 100;
    }
    function staticGet_id() {
        if (!("AllBinaryGameCanvas.id" in ::jstatic)) {
            ::jstatic["AllBinaryGameCanvas.id"] <- 0;
            ::jstatic["AllBinaryGameCanvas.id"] <- 0;
        }
        return ::jstatic["AllBinaryGameCanvas.id"];
    }
    function staticSet_id(value) {
        ::jstatic["AllBinaryGameCanvas.id"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("AllBinaryGameCanvas.TYPE" in ::jstatic)) {
            ::jstatic["AllBinaryGameCanvas.TYPE"] <- 0;
            ::jstatic["AllBinaryGameCanvas.TYPE"] <- 2;
        }
        return ::jstatic["AllBinaryGameCanvas.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["AllBinaryGameCanvas.TYPE"] <- value;
        return value;
    };
    

    function jinit_AllBinaryGameCanvas_5(commandListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) {
        ::RunnableCanvas.jinit_RunnableCanvas_3.call(this, commandListener, ::CanvasStrings.getInstance_0().EMPTY_CHILD_NAME_LIST, true);
        this.initFields_AllBinaryGameCanvas();
        this.highScoresHelper = highScoresFactoryInterface.createHighScoresHelper_0();
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        this.init_2(gameLayerManager, buffered);
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        if (((this.gameLayerManager.getGameInfo_0().getGameType_0() == this.gameTypeFactory.BOT) || (this.gameLayerManager.getGameInfo_0().getGameType_0() == this.gameTypeFactory.NONE))) {
            this.gameBehavior = ::DemoGameBehavior.getInstance_0();
            this.menuBehavior = ::BaseMenuBehavior.getInstance_0();
        } else {
            this.gameBehavior = ::BaseGameBehavior.getInstance_0();
            this.menuBehavior = this.getInGameMenuBehavior_0();
        }
        this.initPopupMenu_0();
        this.initMenu_0();
        this.initSpecialPaint_0();
        ::DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        try {
            local font = graphics.getFont_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(this.canvasStrings.FD_WIDTH).appendint_1(::MyFontProcessor.defaultCharWidth_1(font)).append_1(this.canvasStrings.FD_HEIGHT).appendint_1(font.getHeight_0()), "toString_0"), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeightP = font.getHeight_0();
            this.myFormUtil.updateMeasurement_1(graphics);
            local popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle_0();
            local basicPopupMenuPaintable = (this.getOpenMenuPaintable_0());
            basicPopupMenuPaintable.init_1(popupMenuRectangle);
            if ((this.getPopupMenuInputProcessor_0() != ::NoMenuInputProcessor.getInstance_0())) {
                local popupMenuInputProcessor = (this.getPopupMenuInputProcessor_0());
                popupMenuInputProcessor.init_1(popupMenuRectangle);
            }
            this.myFontProcessor = ::MyFontProcessor.getInstance_0();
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
    

    function getInGameMenuBehavior_0() {
        return ::InGameMenuBehavior.getInstance_0();
    }
    

    function setCurrentThread_0() {
        if (::J2MEUtil.isHTML_0()) {
            ::RunnableCanvas.setCurrentThreadFake_0.call(this);
        } else {
            ::RunnableCanvas.setCurrentThread_0.call(this);
        }
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(::jcall(::DisplayInfoSingleton.getInstance_0(), "toString_0")), "toString_0"), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.menuBehavior.onDisplayChangeEvent_2(this, displayChangeEvent);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function updateMenuFromEvent_1(displayChangeEvent) {
        local formType = ::FormTypeFactory.getInstance_0().getFormType_0();
        local rectangle = this.formUtil.createFormRectangle_0();
        this.menuForm.init_2(rectangle, formType);
        if ((this.currentTouchInputFactory != ::NoButtonsTouchInputFactory.getInstance_0())) {
            this.touchButtonFactory.toggle_2(this.isPaused_0(), this.currentTouchInputFactory.getList_0());
        }
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function processSleep_0() {
        ::RunnableCanvas.processSleep_0.call(this);
        if (::AllBinaryMediaManager.update_0()) {
            if (!this.primaryPlayerQueue.process_0()) {
                this.secondaryPlayerQueue.process_0();
            }
        }
        if ((this.menuInputProcessor.processInputList_0() != ::jint(-1))) {
            this.runnableCanvasRefreshHelper.process_0();
        }
    }
    

    function initPopupMenu_0() {
        if ((this.popupMenuInputProcessor == ::NoMenuInputProcessor.getInstance_0())) {
            local features = ::Features.getInstance_0();
            local popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle_0();
            if (features.isFeature_1(this.touchFeatureFactory.TOUCH_ENABLED)) {
                this.setOpenMenuPaintable_1(::BasicPopupMenuPaintable().jinit_BasicPopupMenuPaintable_3(popupMenuRectangle, this.gameLayerManager.getBackgroundBasicColor_0(), this.gameLayerManager.getForegroundBasicColor_0()));
                this.setPopupMenuInputProcessor_1(::PopupMenuInputProcessor().jinit_PopupMenuInputProcessor_4(::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1), this, popupMenuRectangle));
            }
        } else {
        }
    }
    

    function initMenu_0() {
        try {
            this.menuBehavior.initMenu_1(this);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "initMenu", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function initMenu2_0() {
        this.closeMenu_0();
        local formType = ::FormTypeFactory.getInstance_0().getFormType_0();
        local gameLimitedCommandTextItemArrayFactory = ::GameLimitedCommandTextItemArrayFactory.getInstance_0();
        local commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0();
        local items = commandTextItemArrayFactory.getInstance_3(this.getCommandStack_0(), this.gameLayerManager.getBackgroundBasicColor_0(), this.gameLayerManager.getForegroundBasicColor_0());
        local rectangle = this.formUtil.createFormRectangle_0();
        this.setMenuForm_1(::CommandCurrentSelectionFormFactory.getInstance_8(::StringUtil.getInstance_0().EMPTY_STRING, items, rectangle, formType, 25, false, this.gameLayerManager.getBackgroundBasicColor_0(), this.gameLayerManager.getForegroundBasicColor_0()));
        local scrollSelectionForm = this.getMenuForm_0();
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(this.touchFeatureFactory.TOUCH_ENABLED)) {
            this.mainMenuInputProcessor = ::PopupCommandFormInputProcessor().jinit_PopupCommandFormInputProcessor_5(::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1), this, scrollSelectionForm, this.getPopupMenuInputProcessor_0());
        } else {
        }
        this.setMenuInputProcessor_1(this.getPopupMenuInputProcessor_0());
        if ((scrollSelectionForm != ::ScrollSelectionFormNoneFactory.getInstance_0())) {
            this.setFormPaintable_1(::FormPaintable().jinit_FormPaintable_1(scrollSelectionForm));
        } else {
        }
        this.closeMenu_0();
    }
    

    function updateMenu_0() {
        try {
            this.menuBehavior.updateMenu_1(this);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "initMenu", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function updateMenu2_0() {
        local scrollSelectionForm = this.getMenuForm_0();
        scrollSelectionForm.deleteAll_0();
        local gameLimitedCommandTextItemArrayFactory = ::GameLimitedCommandTextItemArrayFactory.getInstance_0();
        local commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0();
        local items = commandTextItemArrayFactory.getInstance_3(this.getCommandStack_0(), this.gameLayerManager.getBackgroundBasicColor_0(), this.gameLayerManager.getForegroundBasicColor_0());
        local size = items.len();
        for (local index = 0; (index < size); index++) {
            scrollSelectionForm.append_1(items[index]);
        }
        local formType = ::FormTypeFactory.getInstance_0().getFormType_0();
        local rectangle = this.formUtil.createFormRectangle_0();
        scrollSelectionForm.init_2(rectangle, formType);
    }
    

    function pause_0() {
        this.gameBehavior.pause_1(this);
        this.closeMenu_0();
        ::RunnableCanvas.pause_0.call(this);
        this.touchButtonFactory.toggle_2(this.isPaused_0(), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0());
        this.tsUtil.gc_0();
    }
    

    function unPause_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.gameStrings.UNPAUSE);
        this.closeMenu_0();
        this.tsUtil.gc_0();
        ::RunnableCanvas.unPause_0.call(this);
        this.touchButtonFactory.toggle_2(this.isPaused_0(), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0());
        this.gameBehavior.unPause_1(this);
    }
    

    function isPausable_0() {
        if ((::CurrentDisplayableFactory.getInstance_0().getUsedRunnable_0() == ::NullWaitGameRunnable.getInstance_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function popupMenu_0() {
        this.menuBehavior.popupMenu_1(this);
    }
    

    function popupMenu2_0() {
        this.primaryPlayerQueue.add_1(::SelectSound.getInstance_0());
        this.setMenuPaintable_1(this.getFormPaintable_0());
        this.setMenuInputProcessor_1(this.mainMenuInputProcessor);
        this.basicMotionGesturesHandler.addListenerInterface_1(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.addListener_1(this.mainMenuInputProcessor);
    }
    

    function toggleMenu_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.gameStrings.TOGGLE_MENU);
        if ((this.getMenuPaintable_0() == this.getOpenMenuPaintable_0())) {
            this.pause_0();
            this.updateMenu_0();
            this.popupMenu_0();
        } else if ((this.getMenuPaintable_0() == this.getFormPaintable_0())) {
            this.primaryPlayerQueue.add_1(::SelectSound.getInstance_0());
            this.unPause_0();
        }
    }
    

    function closeMenu_0() {
        this.menuBehavior.closeMenu_1(this);
    }
    

    function closeMenu2_0() {
        this.setMenuPaintable_1(this.getOpenMenuPaintable_0());
        this.basicMotionGesturesHandler.removeListener_1(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.removeListener_1(this.mainMenuInputProcessor);
        this.setMenuInputProcessor_1(this.getPopupMenuInputProcessor_0());
    }
    

    function open_0() {
        this.basicMotionGesturesHandler.addListenerInterface_1(this.menuInputProcessor);
        this.gameKeyEventHandler.addListener_1(this.menuInputProcessor);
    }
    

    function close_0() {
        this.basicMotionGesturesHandler.removeListener_1(this.menuInputProcessor);
        this.gameKeyEventHandler.removeListener_1(this.menuInputProcessor);
        this.primaryPlayerQueue.clear_0();
        this.secondaryPlayerQueue.clear_0();
    }
    

    function processorInit_0() {
        this.setMainStateProcessor_1(::Processor.getInstance_0());
        this.setProcessGameProcessorInit_0();
    }
    

    function setProcessGameProcessorInit_0() {
        this.setProcessGameProcessor_1(::GameProcessor().jinit_GameProcessor_1(this));
    }
    

    function initSpecialPaint_0() {
        this.menuBehavior.initSpecialPaint_1(this);
    }
    

    function init_2(gameLayerManager, buffered) {
        this.gameStateTimeHelper.setStartTimeTNT_0();
        this.setHighScoreSubmitted_1(false);
        this.setLayerManager_1(gameLayerManager);
        if (!buffered) {
            local BUFF_MESSAGE = "XXX Not Buffering Causes Concurrency Issues XXX";
            this.logUtil.putF_3(BUFF_MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        } else {
            throw ::Exception().jinit_Exception_1("Buffering is disabled");
        }
        this.setGameInputProcessor_1(::Processor.getInstance_0());
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(::GameFeatureFactory.getInstance_0().CHEATING)) {
            this.isCheating = true;
            this.cheatProcessor = ::CheatGameInputProcessor().jinit_CheatGameInputProcessor_1(this);
            this.gameKeyEventHandler.addListener_1(this.cheatProcessor);
        } else {
            this.isCheating = false;
            this.cheatProcessor = ::NoPlayerGameInput.getInstance_0();
        }
        this.realEndGameProcessor = ::EndGameProcessor().jinit_EndGameProcessor_1(this);
        this.setEndGameProcessor_1(::Processor.getInstance_0());
        this.realStartIntermissionProcessor = ::StartIntermissionProcessor().jinit_StartIntermissionProcessor_1(this);
        this.startIntermissionProcessor = ::Processor.getInstance_0();
        this.setEndGameStatePaintable_1(::EndGamePaintable().jinit_EndGamePaintable_1(this));
        this.setEndGamePaintable_1(::NullPaintable.getInstance_0());
        this.setIntermissionPaintable_1(::NullPaintable.getInstance_0());
        this.getStartIntermissionInterface_0().setListener_1(this);
    }
    

    function notifyIntermission_1(enable) {
        if (enable) {
            this.startIntermissionProcessor = this.realStartIntermissionProcessor;
        } else {
            this.startIntermissionProcessor = ::Processor.getInstance_0();
        }
        if (enable) {
            this.setIntermissionPaintable_1(this.getStartIntermissionPaintable_0());
        } else {
            this.setIntermissionPaintable_1(::NullPaintable.getInstance_0());
        }
    }
    

    function mediaInit_0() {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    function initConfigurable_1(abeClientInformation) {
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.addNormalPortion_2(50, "Setting Configurables");
        ::GameInitializationUtil.getInstance_0().initGame_3(abeClientInformation, this, this.gameInitializationInterfaceFactoryInterface);
        local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        local changedGameFeatureListener = ::ChangedGameFeatureListener.getInstance_0();
        if (changedGameFeatureListener.isChangedFeature_1(gameFeatureFactory.SOUND)) {
            local features = ::Features.getInstance_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Sound Changing To: ").appendboolean_1(features.isFeature_1(gameFeatureFactory.SOUND)), "toString_0"), this, "initConfigurable");
            this.mediaInit_0();
            changedGameFeatureListener.remove_1(gameFeatureFactory.SOUND);
        }
        local sensorFeatureFactory = ::SensorFeatureFactory.getInstance_0();
        if (((changedGameFeatureListener.isChangedFeature_1(sensorFeatureFactory.ORIENTATION_SENSORS) || changedGameFeatureListener.isChangedFeature_1(sensorFeatureFactory.NO_ORIENTATION)) || changedGameFeatureListener.isChangedFeature_1(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))) {
            changedGameFeatureListener.remove_1(sensorFeatureFactory.NO_ORIENTATION);
            changedGameFeatureListener.remove_1(sensorFeatureFactory.ORIENTATION_SENSORS);
            changedGameFeatureListener.remove_1(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS);
        }
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        this.loadResourceLoadingLevel_1(resourceLoadingLevelFactory.LOAD_GAME);
    }
    

    function initApp_1(abeClientInformation) {
        this.initConfigurable_1(abeClientInformation);
        this.processorInit_0();
        this.sensorGameUpdateProcessor.process_1(this.gameLayerManager);
        this.sensorGameUpdateProcessor.sendNotifications_1(this.gameLayerManager);
        this.initTouch_0();
    }
    

    function initTouch_0() {
        local gameInitializedEvent = ::GameInitializationUtil.getInstance_0().EVENT;
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        gameInitializedEvent.setResourceLoadingLevel_1(resourceLoadingLevelFactory.LOAD_TOUCH);
        ::GameInitializedEventHandler.getInstance_0().fireEvent_1(gameInitializedEvent);
        this.touchButtonFactory.defaultList_0();
        this.updateTouch_0();
        this.postInitTouch_0();
    }
    

    function updateCurrentTouchInputFactory_1(nextTouchInput) {
        if ((nextTouchInput != this.currentTouchInputFactory)) {
            this.currentTouchInputFactory = nextTouchInput;
            ::PreLogUtil.put_3(::jcall(this.currentTouchInputFactory, "toString_0"), this, this.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY);
            this.touchButtonFactory.toggle_2(this.isPaused_0(), this.currentTouchInputFactory.getList_0());
        }
    }
    

    function updateTouch_0() {
        this.gameBehavior.updateTouch_1(this);
    }
    

    function updateTouch2_0() {
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            if ((::jint(this.gameLayerManager.getGameInfo_0().getCurrentLevel_0() - this.getStartLevel_0()) == 1)) {
                this.setTouchPaintableP_1(::NullPaintable.getInstance_0());
            }
        }
    }
    

    function postInitTouch_0() {
        this.setTouchButtonsPaintable_1(::TouchButtonsPaintableFactory.getInstance_1(this.gameLayerManager.getForegroundBasicColor_0()));
        this.updateScreenButtonPaintable_0();
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommands_0();
        this.setCommandListener_1(cmdListener);
    }
    

    function addCommands_0() {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        local myCommandsFactory = ::MyCommandsFactory.getInstance_0();
        if ((::DebugFactory.getInstance_0() != ::NoDebug.getInstance_0())) {
            this.addCommand_1(gameCommandsFactory.START_TRACE);
        }
        this.addCommand_1(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand_1(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand_1(gameCommandsFactory.QUIT_COMMAND);
        local isOverScan = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0();
        if (::J2MEUtil.isHTML_0()) {
        } else if (::SWTUtil.staticGet_isSWT()) {
        } else if (!isOverScan) {
            if ((::TouchScreenFactory.getInstance_0().isTouch_0() && ::InGameFeatures().jinit_InGameFeatures_0().isAny_0())) {
                this.addCommand_1(::InGameOptionsForm.staticGet_DISPLAY());
            }
            this.addCommand_1(gameCommandsFactory.SAVE);
            this.addCommand_1(gameCommandsFactory.DISPLAY_LOAD_FORM);
        }
    }
    

    function itemStateChanged_1(item) {
        try {
            local itemLabel = item.getLabel_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonLabels.ITEM_LABEL).append_1(itemLabel), "toString_0"), this, "itemStateChanged");
            if (::jinstanceof(item, "ChoiceGroup")) {
                local gameFeatureUtil = ::GameFeatureUtil.getInstance_0();
                if (gameFeatureUtil.isExclusive_1(itemLabel)) {
                    gameFeatureUtil.updateExclusiveForChoiceGroup_1(item);
                } else {
                    gameFeatureUtil.updateMultiple_1(item);
                }
            }
            this.sensorGameUpdateProcessor.process_1(this.gameLayerManager);
            this.updateTouch_0();
            this.updateScreenButtonPaintable_0();
            this.sensorGameUpdateProcessor.sendNotifications_1(this.gameLayerManager);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "itemStateChanged", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function updateScreenButtonPaintable_0() {
        this.gameBehavior.updateScreenButtonPaintable_1(this);
    }
    

    function updateScreenButtonPaintable2_0() {
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP_1(this.getTouchButtonsPaintable_0());
            this.setStartLevel_1(this.gameLayerManager.getGameInfo_0().getCurrentLevel_0());
        } else if (features.isFeature_1(this.touchFeatureFactory.SHOW_SCREEN_BUTTONS)) {
            this.setTouchPaintableP_1(this.getTouchButtonsPaintable_0());
        } else if (features.isFeature_1(this.touchFeatureFactory.HIDE_SCREEN_BUTTONS)) {
            this.setTouchPaintableP_1(::NullPaintable.getInstance_0());
        } else {
            this.setTouchPaintableP_1(::NullPaintable.getInstance_0());
        }
    }
    

    function getLayerManager_0() {
        return this.gameLayerManager;
    }
    

    function setLayerManager_1(layerManager) {
        this.gameLayerManager = layerManager;
    }
    

    function isGameOver_0() {
        return this.gameOver;
    }
    

    function setGameOver_1(gameOver) {
        this.gameOver = gameOver;
    }
    

    function processGameOver_0() {
        ::PreLogUtil.put_3(this.commonStrings.START, this, this.gameStrings.SET_GAME_OVER);
        this.setGameOver_1(true);
        this.removePauseCommand_0();
        this.setGameState_1(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
        this.setEndGamePaintable_1(this.getEndGameStatePaintable_0());
    }
    

    function isHighScoreSubmitted_0() {
        return this.highScoreSubmitted;
    }
    

    function setHighScoreSubmitted_1(highScoreSubmitted) {
        this.highScoreSubmitted = highScoreSubmitted;
        if (highScoreSubmitted) {
            this.highScoresHelper.setSelectedHighScores_1(::NullHighScoresSingletonFactory.getInstance_0());
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("isHighScoreSubmitted: ").appendboolean_1(highScoreSubmitted), "toString_0"), this, "setHighScoreSubmitted");
    }
    

    function getGameState_0() {
        return this.gameState;
    }
    

    function setGameState_1(gameState) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameStrings.GAME_STATE).append_1(::jcall(this.stringUtil, "toString_1", gameState)), "toString_0"), this, this.gameStrings.SET_GAME_STATE);
        this.gameState = gameState;
        this.gameStateTimeHelper.setStartTimeTNT_0();
        this.updateEndGameProcessor_0();
        this.updateGameKeyEventProcessor_0();
        this.gameBehavior.setGameState_1(this);
    }
    

    function updateGameState_0() {
        local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
        gameAdState.processAdState_2(this.gameState, this.gameLayerManager.getGameInfo_0().getGameType_0());
        if ((this.gameState != this.gameStateFactory.PLAYING_GAME_STATE)) {
            gameAdState.processPageAdState_0();
        }
    }
    

    function updateGameKeyEventProcessor_0() {
        if (((this.getGameState_0() != this.gameStateFactory.PLAYING_GAME_STATE) || this.isCheating)) {
        } else {
        }
    }
    

    function removeAllGameKeyInputListenersOnBuild_0() {
        this.removeAllGameKeyInputListeners_0();
    }
    

    function removeAllGameKeyInputListeners_0() {
        this.gameBehavior.removeAllGameKeyInputListeners_1(this);
    }
    

    function removeAllGameKeyInputListeners2_0() {
        this.logUtil.putF_3("Remove PlayerInput Listeners", this, "removeAllGameKeyInputListeners");
        for (local index = ::jint(this.localPlayerGameInputList.size_0() - 1); (index >= 0); index--) {
            local playerGameInput = this.localPlayerGameInputList.get_1(index);
            this.removeKeyInputListener_1(playerGameInput);
            playerGameInput.removeNonAIInputGameKeyEvents_0();
        }
    }
    

    function removeKeyInputListener_1(playerGameInput) {
        this.gameKeyEventHandler.removeListener_1(playerGameInput);
    }
    

    function updateEndGameProcessor_0() {
        this.gameBehavior.updateEndGameProcessor_1(this);
    }
    

    function updateEndGameProcessor2_0() {
        if (((this.getGameState_0() == this.gameStateFactory.SHOW_END_RESULT_GAME_STATE) || (this.getGameState_0() == this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE))) {
            this.setEndGameProcessor_1(this.realEndGameProcessor);
        } else {
            this.setEndGameProcessor_1(::Processor.getInstance_0());
        }
    }
    

    function buildGameInit_1(isPortion) {
    }
    

    function cleanupGame_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CLEANUP);
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.addNormalPortion_2(10, "Cleaning Up");
        this.primaryPlayerQueue.clear_0();
        this.secondaryPlayerQueue.clear_0();
        ::GameLevelDisplayChangeEventListenersFactory.getInstance_0().clear_0();
    }
    

    function loadResourceLoadingLevel_1(resourceLoadingLevel) {
        local gameInitializedEvent = ::GameInitializationUtil.getInstance_0().EVENT;
        gameInitializedEvent.setResourceLoadingLevel_1(resourceLoadingLevel);
        ::GameInitializedEventHandler.getInstance_0().fireEvent_1(gameInitializedEvent);
    }
    

    function loadResources_1(level) {
        local gameInitializedEvent = ::GameInitializationUtil.getInstance_0().EVENT;
        gameInitializedEvent.setLevel_1(level);
        ::GameInitializedEventHandler.getInstance_0().fireEvent_1(gameInitializedEvent);
    }
    

    function updateColor_0() {
    }
    

    function buildGame_1(portion) {
        this.screenCapture.endRecording_0();
        this.screenCapture.startRecording_0();
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        local features = ::Features.getInstance_0();
        progressCanvas.addNormalPortion_2(portion, "Generic Build");
        this.removeAllGameKeyInputListenersOnBuild_0();
        this.updateTouch_0();
        progressCanvas.addNormalPortion_2(portion, "High Scores");
        this.highScoresFactoryInterface.fetchHighScores_2(this.gameLayerManager.getGameInfo_0(), this.highScoresHelper);
        this.setHighScoresPaintable_1(::NullPaintable.getInstance_0());
        progressCanvas.addNormalPortion_2(portion, "Finishing.");
        this.getEndGameInfoP_0().update_2(this.getLayerManager_0().getGameInfo_0(), this);
        this.isSingleKeyRepeatableProcessing = features.isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS);
        this.setGameOver_1(false);
        progressCanvas.addNormalPortion_2(portion, "Finishing..");
        this.updateColor_0();
        this.getStartIntermissionPaintable_0().update_0();
        if (!this.isRunningInAnotherThread_0()) {
            return;
        }
        progressCanvas.addNormalPortion_2(portion, "Finishing...");
        if ((this.isMainCanvas_0() || !this.isInitialized_0())) {
            if (features.isFeature_1(::MainFeatureFactory.getInstance_0().LOAD_ONDEMAND)) {
                if ((this.getCustomCommandListener_0() != null)) {
                    progressCanvas.end_0();
                }
            } else {
                progressCanvas.end_0();
            }
            this.setInitialized_1(true);
        }
        if ((this.getCustomCommandListener_0() == ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER())) {
            this.logUtil.putF_3("Show Game Paintable in DemoCanvas Thread", this, this.BUILD_GAME);
            this.gameCanvasStartListener.showGamePaintable_0();
        } else {
            this.logUtil.putF_3("No GameCanvasStartListener", this, this.BUILD_GAME);
        }
        this.colorFillPaintable.setBasicColorP_1(this.gameLayerManager.getBackgroundBasicColor_0());
        this.gameBehavior.buildGame_1(this);
    }
    

    function buildGame2_0() {
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS).appendint_1(this.localPlayerGameInputList.size_0()), "toString_0"), this, this.BUILD_GAME);
        local playerGameInput = null;
        for (local index = ::jint(this.localPlayerGameInputList.size_0() - 1); (index >= 0); index--) {
            playerGameInput = this.localPlayerGameInputList.get_1(index);
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUT).append_1(::jcall(playerGameInput, "toString_0")), "toString_0"), this, this.BUILD_GAME);
            playerGameInput.removeNonAIInputGameKeyEvents_0();
            this.addKeyInputListener_1(playerGameInput);
        }
    }
    

    function addKeyInputListener_1(playerGameInput) {
        ::GameKeyEventHandler.getInstance_0().addListenerForPlayer_2(playerGameInput, playerGameInput.getPlayerInputId_0());
    }
    

    function setGameCanvasStartListener_1(gameCanvasStartListener) {
        this.gameCanvasStartListener = gameCanvasStartListener;
    }
    

    function loadState_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.LOAD);
        local hashtable = this.getLoadStateHashtable_0();
        if (((hashtable != null) && (hashtable.size_0() > 0))) {
            local levelAsString = hashtable.get_1(::GameInfo.staticGet_LEVEL_NAME());
            local level = ::jcall(::Integer.valueOf_1(levelAsString), "intValue_0");
            local gameInfo = this.gameLayerManager.getGameInfo_0();
            gameInfo.setCurrentLevel_1(level);
        }
    }
    

    function getLoadStateHashtable_0() {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonLabels.START_LABEL).append_1(::jcall(this.stringUtil, "toString_1", this.hashtable)), "toString_0"), this, "getLoadStateHashtable");
        return this.hashtable;
    }
    

    function setLoadStateHashtable_1(hashtable) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonLabels.START_LABEL).append_1(::jcall(this.stringUtil, "toString_1", hashtable)), "toString_0"), this, "setLoadStateHashtable");
        this.hashtable = hashtable;
    }
    

    function getCurrentStateHashtable_0() {
        local hashtable = this.stdUtil.createHashtable_0();
        local level = this.gameLayerManager.getGameInfo_0().getCurrentLevel_0();
        hashtable.put_2(::jcall(::GameInfo.staticGet_LEVEL_NAME(), "toString_0"), ::Integer.toString_1(level));
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("End: ").append_1(::jcall(this.stringUtil, "toString_1", hashtable)), "toString_0"), this, "getCurrentStateHashtable");
        return hashtable;
    }
    

    function paintGameOver_1(graphics) {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    function draw_1(graphics) {
        this.colorFillPaintable.paint_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.gameLayerManager.getForegroundBasicColor_0());
        this.gameSpecificPaintable.paint_1(graphics);
    }
    

    function clear_1(graphics) {
        this.colorFillPaintable.paint_1(graphics);
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        this.baseGameStatistics.nextRefresh_0();
        this.draw_1(graphics);
        this.menuPaintable.paint_1(graphics);
        this.progressPaintable.paint_1(graphics);
    }
    

    function paintThreed_1(graphics) {
    }
    

    function processEndLevelIntermissionGameState_0() {
    }
    

    function nonBotPaint_1(graphics) {
        this.endGamePaintable.paint_1(graphics);
        this.intermissionPaintable.paint_1(graphics);
        this.paintIntermission_1(graphics);
        this.touchPaintable.paint_1(graphics);
    }
    

    function paintIntermission_1(graphics) {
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
        this.inputProcessor.keyPressedByDevice_2(keyCode, deviceId);
    }
    

    function keyRepeatedByDevice_2(keyCode, deviceId) {
        if (this.isSingleKeyRepeatableProcessing) {
            this.inputProcessor.keyPressedByDevice_2(keyCode, deviceId);
        }
    }
    

    function keyReleasedByDevice_2(keyCode, deviceId) {
        this.inputProcessor.keyReleasedByDevice_3(this, keyCode, deviceId);
    }
    

    function handleRawKey_3(keyCode, deviceId, repeated) {
    }
    

    function endProgress_1(isProgress) {
        local portion = 30;
        if ((isProgress && this.isMainCanvas_0())) {
            local myCommandsFactory = ::MyCommandsFactory.getInstance_0();
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            progressCanvas.start_0();
            this.getCustomCommandListener_0().commandAction_2(myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        return portion;
    }
    

    function processPlayingGame_0() {
        this.cheatProcessor.update_0();
        this.sensorGameUpdateProcessor.getInputSensor_0().update_0();
        this.gameInputProcessor.process_0();
        this.gameLayerManager.process_0();
        this.startIntermissionProcessor.process_0();
    }
    

    function threadInit_0() {
    }
    

    function processGame_0() {
        ::RunnableCanvas.process_0.call(this);
        if (::AllBinaryMediaManager.update_0()) {
            if (!this.primaryPlayerQueue.process_0()) {
                this.secondaryPlayerQueue.process_0();
            }
        }
        this.mainStateProcessor.process_0();
        this.menuInputProcessor.processInputList_0();
        this.endGameProcessor.process_0();
        this.baseGameStatistics.nextFrame_0();
    }
    

    function notifyDonePainting_0() {
        {
            this.threadObjectUtil.notifyObject_1(this);
        }
    }
    

    function shouldWait_0() {
        local features = ::Features.getInstance_0();
        if (::AndroidUtil.isAndroid_0()) {
        } else if (features.isFeature_1(this.openGLFeatureFactory.OPENGL_2D)) {
        } else {
            if (features.isDefault_1(this.openGLFeatureFactory.OPENGL)) {
                local openGLImageSpecificFactory = ::OpenGLImageSpecificFactory.getInstance_0();
                while (openGLImageSpecificFactory.updating) {
                    ::Thread.sleep_1(this.YIELD_SLEEP);
                }
            }
        }
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            progressCanvas.addNormalPortion_2(50, "Game Thread");
            this.setCurrentThread_0();
            this.setRunning_1(true);
            if ((this.getCustomCommandListener_0() == ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER())) {
                ::Thread.sleep_1(this.YIELD_SLEEP);
            }
            this.shouldWait_0();
            this.threadInit_0();
            if ((this.getCustomCommandListener_0() == ::NullCommandListener.staticGet_NULL_COMMAND_LISTENER())) {
                ::Thread.sleep_1(this.YIELD_SLEEP);
            }
            this.open_0();
            local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
            gameAdState.init_0();
            gameAdState.setGameIsReady_1(true);
            this.gameBehavior.run_1(this);
            this.logUtil.putF_3(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function run2_0() {
        local features = ::Features.getInstance_0();
        if ((features.isDefault_1(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || ::J2MEUtil.isHTML_0())) {
            if (features.isDefault_1(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                this.logUtil.putF_3(::jcall(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD, "getName_0"), this, this.commonStrings.RUN);
            }
            if (::J2MEUtil.isHTML_0()) {
                this.logUtil.putF_3(::GraphicsStrings.getInstance_0().HTML, this, this.commonStrings.RUN);
            }
            local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
            currentDisplayableFactory.setRunnable_1(this.gameRunnable);
            currentDisplayableFactory.setDisplayable_1(this);
            ::OpenGLThreadUtil.getInstance_0().onResume_0();
        } else if (features.isDefault_1(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            this.logUtil.putF_3(::jcall(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS, "getName_0"), this, this.commonStrings.RUN);
            ::OpenGLThreadUtil.getInstance_0().onResume_0();
            while (this.isRunning_0()) {
                this.run3_0();
            }
            this.end_0();
        } else {
            this.logUtil.putF_3("this thread", this, this.commonStrings.RUN);
            while (this.isRunning_0()) {
                this.run3_0();
            }
            this.end_0();
        }
    }
    

    function run3_0() {
        this.loopTimeHelper.setStartTime_1(this.gameTickTimeDelayHelper.setStartTime_0());
        this.gameTickDisplayInfoSingleton.update_0();
        this.processGame_0();
        this.processLoopSleep_0();
    }
    

    function setRunning_1(running) {
        ::RunnableCanvas.setRunning_1.call(this, running);
        try {
            local features = ::Features.getInstance_0();
            if (running) {
            } else {
                if ((features.isDefault_1(this.openGLFeatureFactory.OPENGL) || ::SWTUtil.staticGet_isSWT())) {
                    if ((this.gameLayerManager.getGameInfo_0().getGameType_0() != this.gameTypeFactory.BOT)) {
                        local currentDisplayableFactory = ::CurrentDisplayableFactory.getInstance_0();
                        currentDisplayableFactory.clearRunnable_0();
                    }
                    this.end_0();
                }
            }
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
            } else {
                throw jcaught6;
            }
        }
    }
    

    function end_0() {
        this.screenCapture.endRecording_0();
        this.baseGameStatistics.add_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(this.baseGameStatistics, "toString_0")).append_1(::CommonSeps.getInstance_0().NEW_LINE), "toString_0"));
        this.baseGameStatistics.init_0();
        this.gameKeyEventHandler.removeListener_1(this.cheatProcessor);
        this.close_0();
        this.removeAllGameKeyInputListeners_0();
        this.endGameThread_0();
    }
    

    function endGameThread_0() {
        ::DisplayChangeEventHandler.getInstance_0().removeListener_1(this);
        ::GameLevelDisplayChangeEventListenersFactory.getInstance_0().clear_0();
        local gameAdState = this.gameAdStateFactory.getCurrentInstance_0();
        gameAdState.notPlayingAdState_0();
    }
    

    function createHighScore_1(score) {
        local gameInfo = this.gameLayerManager.getGameInfo_0();
        return ::HighScore().jinit_HighScore_4(0, "NONE", ::GameInfo().jinit_GameInfo_5(gameInfo.getGameType_0(), gameInfo.getGameMode_0(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, 0, 0), score);
    }
    

    function setHighScore_5(abeClientInformation, name, score, autoSubmit, isLast) {
        this.gameBehavior.setHighScore_6(abeClientInformation, this, name, score, autoSubmit, isLast);
    }
    

    function setHighScore2_5(abeClientInformation, name, score, autoSubmit, isLast) {
        local highScore = this.createHighScore_1(score);
        local textBox = ::HighScoreTextBox().jinit_HighScoreTextBox_9(this.highScoresFactoryInterface, this.highScoresHelper, abeClientInformation, this.gameLayerManager.getGameInfo_0(), this.getCustomCommandListener_0(), name, highScore, this.gameLayerManager.getBackgroundBasicColor_0(), this.gameLayerManager.getForegroundBasicColor_0());
        if (isLast) {
            this.getCustomCommandListener_0().commandAction_2(::GameCommandsFactory.getInstance_0().SET_MENU_DISPLAYABLE, textBox);
        }
        if (autoSubmit) {
            ::SecondaryThreadPool.getInstance_0().runTask_1(::SaveHighScoreRunnable().jinit_SaveHighScoreRunnable_2(isLast, textBox));
        }
    }
    

    function getGameStateTimeHelper_0() {
        return this.gameStateTimeHelper;
    }
    

    function setInitialized_1(initialized) {
        this.initialized = initialized;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
    

    function getSourceId_0() {
        return ::AllBinaryGameCanvas.staticGet_id();
    }
    

    function setProgressPaintable_1(paintable) {
        this.progressPaintable = paintable;
    }
    

    function getStartIntermissionInterface_0() {
        return this.startIntermissionInterface;
    }
    

    function getEndLevelIntermissionInterface_0() {
        return this.endLevelIntermissionInterface;
    }
    

    function setTouchPaintableP_1(paintable) {
        this.touchPaintable = paintable;
    }
    

    function getTouchPaintableP_0() {
        return this.touchPaintable;
    }
    

    function setEndGamePaintable_1(endGamePaintable) {
        this.endGamePaintable = endGamePaintable;
    }
    

    function getEndGamePaintable_0() {
        return this.endGamePaintable;
    }
    

    function setIntermissionPaintable_1(intermissionPaintable) {
        this.intermissionPaintable = intermissionPaintable;
    }
    

    function getIntermissionPaintable_0() {
        return this.intermissionPaintable;
    }
    

    function getEndGameInfoP_0() {
        return this.endGameInfo;
    }
    

    function setHighScoresPaintable_1(highScoresPaintable) {
        this.highScoresPaintable = highScoresPaintable;
    }
    

    function getHighScoresPaintable_0() {
        return this.highScoresPaintable;
    }
    

    function getRealHighScoresPaintable_0() {
        return this.realHighScoresPaintable;
    }
    

    function clearPlayerGameInputList_0() {
        local playerGameInput = null;
        for (local index = ::jint(this.localPlayerGameInputList.size_0() - 1); (index >= 0); index--) {
            playerGameInput = this.localPlayerGameInputList.get_1(index);
            this.gameKeyEventHandler.removeListener_1(playerGameInput);
        }
        this.localPlayerGameInputList.clear_0();
    }
    

    function addPlayerGameInput_1(playerGameInput) {
        this.localPlayerGameInputList.add_1(playerGameInput);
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
    

    function getStartLevel_0() {
        return this.startLevel;
    }
    

    function setStartLevel_1(startLevel) {
        this.startLevel = startLevel;
    }
    

    function setTouchButtonsPaintable_1(touchButtonsPaintable) {
        this.touchButtonsPaintable = touchButtonsPaintable;
    }
    

    function getTouchButtonsPaintable_0() {
        return this.touchButtonsPaintable;
    }
    

    function setGameInputProcessor_1(gameInputProcessor) {
        this.gameInputProcessor = gameInputProcessor;
    }
    

    function getGameInputProcessor_0() {
        return this.gameInputProcessor;
    }
    

    function setEndGameProcessor_1(endGameProcessor) {
        this.endGameProcessor = endGameProcessor;
    }
    

    function getEndGameProcessor_0() {
        return this.endGameProcessor;
    }
    

    function setEndGameStatePaintable_1(endGameStatePaintable) {
        this.endGameStatePaintable = endGameStatePaintable;
    }
    

    function getEndGameStatePaintable_0() {
        return this.endGameStatePaintable;
    }
    

    function setNonBotPaintableP_1(nonBotPaintable) {
        this.nonBotPaintable = nonBotPaintable;
    }
    

    function getNonBotPaintableP_0() {
        return this.nonBotPaintable;
    }
    

    function setStartIntermissionPaintable_1(startIntermissionPaintable) {
        this.startIntermissionPaintable = startIntermissionPaintable;
    }
    

    function getStartIntermissionPaintable_0() {
        return this.startIntermissionPaintable;
    }
    

    function setMainStateProcessor_1(mainStateProcessor) {
        this.mainStateProcessor = mainStateProcessor;
    }
    

    function getMainStateProcessor_0() {
        return this.mainStateProcessor;
    }
    

    function setProcessGameProcessor_1(processGameProcessor) {
        this.processGameProcessor = processGameProcessor;
    }
    

    function getProcessGameProcessor_0() {
        return this.processGameProcessor;
    }
    

    function setOpenMenuPaintable_1(openMenuPaintable) {
        this.openMenuPaintable = openMenuPaintable;
    }
    

    function getOpenMenuPaintable_0() {
        return this.openMenuPaintable;
    }
    

    function setPopupMenuInputProcessor_1(popupMenuInputProcessor) {
        this.popupMenuInputProcessor = popupMenuInputProcessor;
    }
    

    function getPopupMenuInputProcessor_0() {
        return this.popupMenuInputProcessor;
    }
    

    function getSensorGameUpdateProcessor_0() {
        return this.sensorGameUpdateProcessor;
    }
    

    function getRawGameInputProcessor_0() {
        return this.rawGameInputProcessor;
    }
    

    function getRawInputProcessor_0() {
        return this.rawInputProcessor;
    }
    

    function setInputProcessor_1(inputProcessor) {
        this.inputProcessor = inputProcessor;
    }
    

    function getInputProcessor_0() {
        return this.inputProcessor;
    }
    

    function setMenuPaintable_1(menuPaintable) {
        this.menuPaintable = menuPaintable;
    }
    

    function getMenuPaintable_0() {
        return this.menuPaintable;
    }
    

    function setFormPaintable_1(formPaintable) {
        this.formPaintable = formPaintable;
    }
    

    function getFormPaintable_0() {
        return this.formPaintable;
    }
    

    function setGameSpecificPaintableP_1(gameSpecificPaintable) {
        this.gameSpecificPaintable = gameSpecificPaintable;
    }
    

    function getGameSpecificPaintableP_0() {
        return this.gameSpecificPaintable;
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
    

    function getType_0() {
        return ::AllBinaryGameCanvas.staticGet_TYPE();
    }
    

    function getTitle_0() {
        return ::RunnableCanvas.getTitle_0.call(this);
    }
    

    function isPaused_0() {
        return ::RunnableCanvas.isPaused_0.call(this);
    }
}


