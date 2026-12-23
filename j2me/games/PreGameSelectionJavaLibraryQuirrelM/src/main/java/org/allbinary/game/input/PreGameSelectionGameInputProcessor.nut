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
// package org.allbinary.game.input

::PreGameSelectionGameInputProcessor <- class(::Processor) {
    static jclassname = "PreGameSelectionGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " GameInputProcessorInterface PlayerGameInputCompositeInterface ";
    logUtil = null;
    gameCanvas = null;
    preGameSelectorPaintable = null;
    inputTimeHelper = null;
    nextGameState = null;
    playerGameInput = null;
    lockedIndex = 0;
    abRunnable = null;

    function initFields_PreGameSelectionGameInputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.inputTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(650);
        ;
        ;
        ;
        this.abRunnable = ::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable().jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_2(this, this);
    }
    

    function jinit_PreGameSelectionGameInputProcessor_4(gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_PreGameSelectionGameInputProcessor();
        this.gameCanvas = gameCanvas;
        this.preGameSelectorPaintable = preGameSelectorPaintable;
        this.nextGameState = nextGameState;
        this.playerGameInput = ::GameInputProcessorComposite().jinit_GameInputProcessorComposite_2("Pre Game Selection", this);
        this.lockedIndex = lockedIndex;
        return this;
    }
    

    function process_0() {
        this.getPlayerGameInput_0().update_0();
    }
    

    function onInput_1(list) {
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = list.get_1(index);
            local key = ::GameKeyEventUtil.getKey_1(anyType);
            if (((((key == ::Canvas.staticGet_LEFT()) || (key == ::Canvas.staticGet_RIGHT())) || (key == ::Canvas.staticGet_UP())) || (key == ::Canvas.staticGet_DOWN()))) {
                if (this.inputTimeHelper.isTimeTNT_0()) {
                    ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
                    this.getPreGameSelectorPaintable_0().getPreGameSelectionForm_0().processInputKey_1(key);
                    break;
                }
            } else if ((key == ::Canvas.staticGet_KEY_NUM0())) {
                local selectedIndex = this.preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0();
                if (((selectedIndex < this.lockedIndex) || !::LockedUtil.getInstance_0().isLocked_0())) {
                    if (!this.abRunnable.isRunning_0()) {
                        this.abRunnable.setRunning_1(true);
                        ::ThreadObjectUtil.getInstance_0().processThread_1(this.abRunnable);
                    }
                    break;
                } else {
                    ::LockedFeatureNotificationUtil.getInstance_0().fire_0();
                }
            }
        }
        list.clear_0();
    }
    

    function getPreGameSelectorPaintable_0() {
        return this.preGameSelectorPaintable;
    }
    

    function processInput_1(layerManager) {
    }
    

    function initInputProcessors_0() {
    }
    

    function getName_0() {
        return this.toString_0();
    }
    

    function getPlayerGameInput_0() {
        return this.playerGameInput;
    }
}

::PreGameSelectionGameInputProcessor_PreGameSelectionRunnable <- class(::ABRunnable) {
    static jclassname = "PreGameSelectionGameInputProcessor_PreGameSelectionRunnable";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    jouter = null;
    inputProcessor = null;

    function initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable() {
            ;
            ;
    }
        

        function jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_2(jouter, inputProcessor) {
            ::ABRunnable.jinit_ABRunnable_0.call(this);
            this.initFields_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable();
            this.jouter = jouter;
            this.inputProcessor = inputProcessor;
            return this;
        }
        

        function run_0() {
            try {
                this.setRunning_1(true);
                ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
                this.inputProcessor.gameCanvas.setGameState_1(this.inputProcessor.nextGameState);
                ::GameKeyEventHandler.getInstance_0().removeListener_1(this.inputProcessor.getPlayerGameInput_0());
                this.setRunning_1(false);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.setRunning_1(false);
                local logUtil = ::LogUtil.getInstance_0();
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}


