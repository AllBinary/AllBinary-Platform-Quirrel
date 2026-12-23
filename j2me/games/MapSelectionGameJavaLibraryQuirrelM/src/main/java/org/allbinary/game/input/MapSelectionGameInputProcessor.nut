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

::MapSelectionGameInputProcessor <- class(::Processor) {
    static jclassname = "MapSelectionGameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " GameInputProcessorInterface PlayerGameInputCompositeInterface ";
    logUtil = null;
    gameCanvas = null;
    raceTrackGeographicMapInterfaceFactoryInterface = null;
    preGameSelectorPaintable = null;
    inputTimeHelper = null;
    playerGameInput = null;
    lockedIndex = 0;
    abRunnable = null;

    function initFields_MapSelectionGameInputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        this.inputTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(650);
        ;
        ;
        this.abRunnable = ::MapSelectionGameInputProcessor_MapSelectionRunnable().jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_2(this, this);
    }
    

    function jinit_MapSelectionGameInputProcessor_4(gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_MapSelectionGameInputProcessor();
        this.gameCanvas = gameCanvas;
        this.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface;
        this.preGameSelectorPaintable = mapSelectorPaintable;
        this.playerGameInput = ::GameInputProcessorComposite().jinit_GameInputProcessorComposite_2("Map Selection", this);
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
                    this.preGameSelectorPaintable.getPreGameSelectionForm_0().processInputKey_1(key);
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
            list.clear_0();
        }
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

::MapSelectionGameInputProcessor_MapSelectionRunnable <- class(::ABRunnable) {
    static jclassname = "MapSelectionGameInputProcessor_MapSelectionRunnable";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    jouter = null;
    inputProcessor = null;

    function initFields_MapSelectionGameInputProcessor_MapSelectionRunnable() {
            ;
            ;
    }
        

        function jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_2(jouter, inputProcessor) {
            ::ABRunnable.jinit_ABRunnable_0.call(this);
            this.initFields_MapSelectionGameInputProcessor_MapSelectionRunnable();
            this.jouter = jouter;
            this.inputProcessor = inputProcessor;
            return this;
        }
        

        function run_0() {
            try {
                this.setRunning_1(true);
                ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
                local track = ::jint(this.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0() + 1);
                local wave = this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack_1(track);
                this.inputProcessor.gameCanvas.getLayerManager_0().getGameInfo_0().setCurrentLevel_1(wave);
                this.inputProcessor.gameCanvas.buildGameInit_1(false);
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


