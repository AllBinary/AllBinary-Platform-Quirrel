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
// package org.allbinary.game.combat.canvas

::CombatGameCanvas <- class(::AllBinaryGameCanvas) {
    static jclassname = "CombatGameCanvas";
    static jpackage = "org.allbinary.game.combat.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "CombatGameCanvas"];

    function initFields_CombatGameCanvas() {
    }
    function staticGet_basicLayerProcessor() {
        if (::CombatGameCanvas.jclinitstate[0] != 3) {
            ::jclinit(::CombatGameCanvas);
            if (!("CombatGameCanvas.basicLayerProcessor" in ::jstatic)) {
                ::jstatic["CombatGameCanvas.basicLayerProcessor"] <- null;
                ::jstatic["CombatGameCanvas.basicLayerProcessor"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["CombatGameCanvas.basicLayerProcessor"];
    }
    function staticSet_basicLayerProcessor(value) {
        if (::CombatGameCanvas.jclinitstate[0] != 3) ::jclinit(::CombatGameCanvas);
        ::jstatic["CombatGameCanvas.basicLayerProcessor"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CombatGameCanvas, ["basicLayerProcessor"]);
    }
    

    function jinit_CombatGameCanvas_5(cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) {
        if (::CombatGameCanvas.jclinitstate[0] != 3) ::jclinit(::CombatGameCanvas);
        ::AllBinaryGameCanvas.jinit_AllBinaryGameCanvas_5.call(this, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered);
        this.initFields_CombatGameCanvas();
        return this;
    }
    

    function CombatGameCanvas_init_0() {
        ::DestroyEventCircularStaticPool.getInstance_0().init_1(this);
        ::ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Destroy Events");
    }
    

    function initApp_1(abeClientInformation) {
        this.CombatGameCanvas_init_0();
        ::AllBinaryGameCanvas.initApp_1.call(this, abeClientInformation);
    }
    

    function initConfigurablePortion_1(portion) {
        ::DestroyedLayerProcessor.init_0();
        ::ProgressCanvasFactory.getInstance_0().addNormalPortion_2(portion, "Basic Processors");
        local features = ::Features.getInstance_0();
        local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        if ((features.isFeature_1(gameFeatureFactory.DROPPED_ITEMS) && features.isFeature_1(gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH))) {
            ::CombatGameCanvas.staticSet_basicLayerProcessor(::jnewarray(2, null));
            ::CombatGameCanvas.staticGet_basicLayerProcessor()[0] = ::DestroyedLayerProcessor.getInstance_0();
            ::CombatGameCanvas.staticGet_basicLayerProcessor()[1] = ::DropLayerProcessor.getInstance_0();
        } else {
            ::CombatGameCanvas.staticSet_basicLayerProcessor(::jnewarray(1, null));
            ::CombatGameCanvas.staticGet_basicLayerProcessor()[0] = ::DestroyedLayerProcessor.getInstance_0();
        }
    }
    

    function processPlayingGame_0() {
        ::AllBinaryGameCanvas.processPlayingGame_0.call(this);
        for (local index = ::CombatGameCanvas.staticGet_basicLayerProcessor().len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            ::CombatGameCanvas.staticGet_basicLayerProcessor()[index].process_1(this.gameLayerManager);
        }
    }
    

    function cleanupGame_0() {
        ::AllBinaryGameCanvas.cleanupGame_0.call(this);
        for (local index = ::CombatGameCanvas.staticGet_basicLayerProcessor().len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            ::CombatGameCanvas.staticGet_basicLayerProcessor()[index].getList_0().clear_0();
        }
        ::GroupLayerManagerListener.getInstance_0().clear_0();
        ::GroupLayerManagerListener.getInstance_0().log_0();
        ::DestroyedEventHandler.getInstance_0().removeAllListeners_0();
        this.cleanupManager_0();
    }
    

    function cleanupManager_0() {
        this.gameLayerManager.cleanup_0();
    }
}


