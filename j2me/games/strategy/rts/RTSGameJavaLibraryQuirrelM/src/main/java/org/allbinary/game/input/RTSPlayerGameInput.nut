/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

::RTSPlayerGameInput <- class(::PlayerGameInput) {
    static jclassname = "RTSPlayerGameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    inputProcessorArray = null;
    removeInputProcessorArray = null;
    inputList = null;
    isSingleKeyProcessing = false;
    gameCanvas = null;
    motionGestureInputList = null;
    scrollPlayerGameInput = null;
    selectedRTSLayerPlayerGameInput = null;
    towerInfoPaintable = null;
    rtsPlayerLayerInterface = null;
    layerPositionFinderInterface = null;
    selectedRtsFormInput = null;

    function initFields_RTSPlayerGameInput() {
        this.inputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        this.removeInputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        ;
        this.isSingleKeyProcessing = (::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) || ::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS));
        ;
        this.motionGestureInputList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        ;
        ;
        ;
        this.selectedRtsFormInput = ::NullRTSFormInputFactory.getInstance_0();
    }
    

    function jinit_RTSPlayerGameInput_7(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface) {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, inputList, ::BasicArrayListD().jinit_BasicArrayListD_0(), playerInputId);
        this.initFields_RTSPlayerGameInput();
        this.initInputProcessors_0();
        this.gameCanvas = gameCanvas;
        this.inputList = inputList;
        this.towerInfoPaintable = towerInfoPaintable;
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.selectedRTSLayerPlayerGameInput = ::SelectedRTSLayersPlayerGameInput().jinit_SelectedRTSLayersPlayerGameInput_5(this.getRTSLayerInfoPaintable_0(), this.getRtsPlayerLayerInterface_0(), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface);
        if ((this.rtsPlayerLayerInterface != ::NullRTSLayer.staticGet_NULL_RTS_LAYER())) {
            this.setSelectedRtsFormInput_1(this.rtsPlayerLayerInterface.getRTSFormInput_0());
        }
        local geographicMapCompositeInterface = this.gameCanvas.getLayerManager_0();
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.scrollPlayerGameInput = ::ScrollMapPlayerGameInput().jinit_ScrollMapPlayerGameInput_3(geographicMapInterface, this.inputList, playerInputId);
        this.layerPositionFinderInterface = layerPositionFinderInterface;
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
        if ((this.selectedRtsFormInput != ::NullRTSFormInputFactory.getInstance_0())) {
            this.selectedRtsFormInput.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
        }
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onDisplayChangeEvent");
            this.getRTSLayerInfoPaintable_0().update_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function left_0() {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(::Canvas.staticGet_LEFT());
    }
    

    function right_0() {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(::Canvas.staticGet_RIGHT());
    }
    

    function initInputProcessors_0() {
        { let jix1 = ::Canvas.staticGet_LEFT(); this.inputProcessorArray[jix1] = ::RTSPlayerLeftGameInputProcessor().jinit_RTSPlayerLeftGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM0(); this.inputProcessorArray[jix1] = this.inputProcessorArray[::Canvas.staticGet_LEFT()] };
        { let jix1 = ::Canvas.staticGet_RIGHT(); this.inputProcessorArray[jix1] = ::RTSPlayerRightGameInputProcessor().jinit_RTSPlayerRightGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_POUND(); this.inputProcessorArray[jix1] = this.inputProcessorArray[::Canvas.staticGet_RIGHT()] };
        { let jix1 = ::Canvas.staticGet_KEY_NUM1(); this.removeInputProcessorArray[jix1] = ::RTSPlayerFireGameInputProcessor().jinit_RTSPlayerFireGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM3(); this.removeInputProcessorArray[jix1] = this.removeInputProcessorArray[::Canvas.staticGet_KEY_NUM1()] };
        { let jix1 = ::Canvas.staticGet_KEY_NUM3(); this.removeInputProcessorArray[jix1] = this.removeInputProcessorArray[::Canvas.staticGet_KEY_NUM1()] };
        { let jix1 = ::Canvas.staticGet_LEFT(); this.removeInputProcessorArray[jix1] = this.removeInputProcessorArray[::Canvas.staticGet_KEY_NUM1()] };
        { let jix1 = ::Canvas.staticGet_RIGHT(); this.removeInputProcessorArray[jix1] = this.removeInputProcessorArray[::Canvas.staticGet_KEY_NUM1()] };
        { let jix1 = ::Canvas.staticGet_KEY_NUM0(); this.removeInputProcessorArray[jix1] = this.removeInputProcessorArray[::Canvas.staticGet_KEY_NUM1()] };
        { let jix1 = ::Canvas.staticGet_KEY_POUND(); this.removeInputProcessorArray[jix1] = this.removeInputProcessorArray[::Canvas.staticGet_KEY_NUM1()] };
        ::GameInputProcessorUtil.init_1(this.inputProcessorArray);
        ::GameInputProcessorUtil.init_1(this.removeInputProcessorArray);
    }
    

    function processInput_1(layerManager) {
        try {
            this.processMotionInput_1(layerManager);
            local size = this.inputList.size_0();
            local key = 0;
            for (local index = 0; (index < size); index++) {
                local gameKeyEvent = this.inputList.get_1(index);
                key = gameKeyEvent.getKey_0();
                this.getScrollPlayerGameInput_0().processInputKey_1(key);
                this.getSelectedBuildingPlayerGameInput_0().processInputKey_1(key);
                this.inputProcessorArray[key].processEvent_2(layerManager, gameKeyEvent);
                this.removeInputProcessorArray[key].processEvent_2(layerManager, gameKeyEvent);
            }
            if (this.isIsSingleKeyProcessing_0()) {
                this.clear_0();
            } else {
                this.update_0();
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function processMotionInput_1(layerManager) {
    }
    

    function select_1(motionGestureEvent) {
        local point = motionGestureEvent.getCurrentPoint_0();
        local geographicMapCompositeInterface = this.gameCanvas.getLayerManager_0();
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local x = ::jint(point.getX_0() + allBinaryTiledLayer.getXP_0());
        local y = ::jint(point.getY_0() + allBinaryTiledLayer.getYP_0());
        local geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(x, y);
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::SelectSound.getInstance_0());
            local layer = this.layerPositionFinderInterface.getLayerInterface_1(geographicMapCellPosition);
            if ((layer == ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER())) {
                layer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
            } else {
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(layer.getXP_0(), layer.getYP_0());
            }
            local foundRTSLayer = layer;
            this.setSelectedRTSLayer_2(foundRTSLayer, geographicMapCellPosition);
        } else {
            local commonLabels = ::CommonLabels.getInstance_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Off Of Map -").append_1(commonLabels.WIDTH_LABEL).appendint_1(allBinaryTiledLayer.getWidth_0()).append_1(commonLabels.HEIGHT_LABEL).appendint_1(allBinaryTiledLayer.getHeight_0()), "toString_0"), this, "select");
        }
    }
    

    function setSelectedRTSLayer_2(rtsLayer, geographicMapCellPosition) {
        this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(rtsLayer);
    }
    

    function paint_1(graphics) {
        local geographicMapCellPosition = this.getSelectedRtsFormInput_0().getSelectedGeographicCellPosition_0();
        local geographicMapCompositeInterface = this.gameCanvas.getLayerManager_0();
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        graphics.setColor_1(::jcall(::BasicColorFactory.getInstance_0().GREEN, "intValue_0"));
        local list = this.getSelectedBuildingPlayerGameInput_0().getPaintSelectedRTSLayersList_0();
        local width = 0;
        local height = 0;
        if ((list.size_0() > 0)) {
            for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
                local rtsLayer = list.get_1(index);
                width = rtsLayer.getWidth_0();
                height = rtsLayer.getHeight_0();
                graphics.drawRect_4(::jint(rtsLayer.getXP_0() - allBinaryTiledLayer.getXP_0()), ::jint(rtsLayer.getYP_0() - allBinaryTiledLayer.getYP_0()), width, height);
            }
        } else if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local point = geographicMapCellPosition.getPoint_0();
            width = allBinaryTiledLayer.getCellWidth_0();
            height = allBinaryTiledLayer.getCellHeight_0();
            graphics.drawRect_4(::jint(point.getX_0() - allBinaryTiledLayer.getXP_0()), ::jint(point.getY_0() - allBinaryTiledLayer.getYP_0()), width, height);
        }
    }
    

    function updatePaintable_0() {
    }
    

    function getSelectedBuildingPlayerGameInput_0() {
        return this.selectedRTSLayerPlayerGameInput;
    }
    

    function getSelectedRtsFormInput_0() {
        return this.selectedRtsFormInput;
    }
    

    function setSelectedRtsFormInput_1(selectedRtsFormInput) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("RTSFormInput: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", selectedRtsFormInput)), "toString_0"), this, "setSelectedRtsFormInput");
        this.selectedRtsFormInput = selectedRtsFormInput;
    }
    

    function getRtsPlayerLayerInterface_0() {
        return this.rtsPlayerLayerInterface;
    }
    

    function getRTSLayerInfoPaintable_0() {
        return this.towerInfoPaintable;
    }
    

    function getMotionGestureInputList_0() {
        return this.motionGestureInputList;
    }
    

    function getGameCanvas_0() {
        return this.gameCanvas;
    }
    

    function isIsSingleKeyProcessing_0() {
        return this.isSingleKeyProcessing;
    }
    

    function getScrollPlayerGameInput_0() {
        return this.scrollPlayerGameInput;
    }
}


