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

::HumanRTSPlayerGameInput <- class(::RTSPlayerGameInput) {
    static jclassname = "HumanRTSPlayerGameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " BaseMotionGestureEventListener ";
    isDragging = false;
    gameStateFactory = null;
    rectangleCollisionUtil = null;
    touchMotionGestureFactory = null;
    PRESSED = null;
    RELEASED = null;
    touchButtonsBuilderFactory = null;
    notYoursGameNotificationEvent = null;
    selectedRtsLayer = null;
    startPoint = null;
    endPoint = null;
    POSSIBLE = null;
    AT = null;
    METHOD = null;
    ADDING = null;
    SPACE = null;
    multiSelectPaintable = null;

    function initFields_HumanRTSPlayerGameInput() {
        this.isDragging = false;
        this.gameStateFactory = ::GameStateFactory.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.PRESSED = this.touchMotionGestureFactory.PRESSED;
        this.RELEASED = this.touchMotionGestureFactory.RELEASED;
        ;
        ;
        this.selectedRtsLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        this.startPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.endPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.POSSIBLE = "Possible: ";
        this.AT = "At: ";
        this.METHOD = "makeSelection";
        this.ADDING = "Adding: ";
        this.SPACE = ::CommonSeps.getInstance_0().SPACE;
        this.multiSelectPaintable = ::MultiSelectPaintable().jinit_MultiSelectPaintable_0();
    }
    

    function jinit_HumanRTSPlayerGameInput_8(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory) {
        ::RTSPlayerGameInput.jinit_RTSPlayerGameInput_7.call(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface);
        this.initFields_HumanRTSPlayerGameInput();
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory;
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.notYoursGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NOT_YOURS, ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        ::BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.notYoursGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function processDraggingMotionInput_1(layerManager) {
        local motionGestureEvent = this.getMotionGestureInputList_0().get_1(::jint(this.getMotionGestureInputList_0().size_0() - 1));
        local motionGestureInput = motionGestureEvent.getMotionGesture_0();
        local rtsFormInput = this.getSelectedRtsFormInput_0();
        if ((motionGestureInput == this.PRESSED)) {
            local point = motionGestureEvent.getCurrentPoint_0();
            if (this.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1(point)) {
                this.isDragging = rtsFormInput.processSticky_4(this.getSelectedRtsLayer_0(), this.getRtsPlayerLayerInterface_0(), layerManager, point);
            }
        } else if ((motionGestureInput == this.RELEASED)) {
            local point = motionGestureEvent.getCurrentPoint_0();
            if (this.getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1(point)) {
                rtsFormInput.processAtPoint_4(this.getSelectedRtsLayer_0(), this.getRtsPlayerLayerInterface_0(), layerManager, point);
            } else if (rtsFormInput.isStickyItemSelected_0()) {
                local previousRtsFormInput = rtsFormInput;
                this.select_1(motionGestureEvent);
                this.getSelectedBuildingPlayerGameInput_0().selectAllPreselected_0();
                previousRtsFormInput.processAtPoint_4(this.getSelectedRtsLayer_0(), this.getRtsPlayerLayerInterface_0(), layerManager, point);
                this.getSelectedBuildingPlayerGameInput_0().deselectAllPreselected_0();
            } else {
                this.select_1(motionGestureEvent);
            }
            rtsFormInput.setStickyItemSelected_1(false);
            rtsFormInput.setSelectedStickyItem_1(::ABCustomItem.getNullInstance_0());
            rtsFormInput.setSelectedStickyItemIndex_1(::jint(-1));
            return true;
        }
        return false;
    }
    

    function makeSelection_0() {
        local rtsLayerList = this.getRtsPlayerLayerInterface_0().getPlayerOwnedRTSLayers_0().rtsLayerList;
        local rectX1 = this.startPoint.getX_0();
        local rectY1 = this.startPoint.getY_0();
        local rectX2 = this.endPoint.getX_0();
        local rectY2 = this.endPoint.getY_0();
        if ((rectX1 > rectX2)) {
            rectX2 = rectX1;
            rectX1 = this.endPoint.getX_0();
        }
        if ((rectY1 > rectY2)) {
            rectY2 = rectY1;
            rectY1 = this.endPoint.getY_0();
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.AT);
        stringBuffer.appendint_1(rectX1);
        stringBuffer.append_1(this.SPACE);
        stringBuffer.appendint_1(rectY1);
        stringBuffer.append_1(this.SPACE);
        stringBuffer.appendint_1(rectX2);
        stringBuffer.append_1(this.SPACE);
        stringBuffer.appendint_1(rectY2);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD);
        local rtsLayer = null;
        for (local index = ::jint(rtsLayerList.size_0() - 1); (index >= 0); index--) {
            rtsLayer = rtsLayerList.get_1(index);
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            local viewPosition = rtsLayer.getViewPosition_0();
            stringBuffer.append_1(this.POSSIBLE);
            stringBuffer.append_1(::jcall(rtsLayer, "getName_0"));
            stringBuffer.append_1(this.SPACE);
            stringBuffer.append_1(this.AT);
            stringBuffer.appendint_1((::jint(viewPosition.getX_0() + rtsLayer.getHalfWidth_0())));
            stringBuffer.append_1(this.SPACE);
            stringBuffer.appendint_1((::jint(viewPosition.getY_0() + rtsLayer.getHalfHeight_0())));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD);
            if (this.rectangleCollisionUtil.isInside_6(rectX1, rectY1, rectX2, rectY2, ::jint(viewPosition.getX_0() + rtsLayer.getHalfWidth_0()), ::jint(viewPosition.getY_0() + rtsLayer.getHalfHeight_0()))) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.ADDING).append_1(::jcall(rtsLayer, "getName_0")), "toString_0"), this, this.METHOD);
                rtsLayer.select_0();
                this.getSelectedBuildingPlayerGameInput_0().addSelectedRTSLayer_1(rtsLayer);
            }
        }
        local gameLayer = this.getSelectedBuildingPlayerGameInput_0().getLastSelectedRtsLayer_0();
        if ((gameLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            local lastRTSLayer = gameLayer;
            if ((lastRTSLayer.getScrollSelectionForm_0() != ::ScrollSelectionForm.getNullScrollSelectionForm_0())) {
                this.updateForm_2(lastRTSLayer.getScrollSelectionForm_0(), lastRTSLayer.getRTSFormInput_0());
                this.setSelectedRtsLayer_1(lastRTSLayer);
            }
        }
        this.updatePaintable_0();
    }
    

    function processSelectionBoxMotionInput_1(layerManager) {
        for (local index = ::jint(this.getMotionGestureInputList_0().size_0() - 1); (index >= 0); index--) {
            local motionGestureEvent = this.getMotionGestureInputList_0().get_1(index);
            local motionGestureInput = motionGestureEvent.getMotionGesture_0();
            local point = motionGestureEvent.getCurrentPoint_0();
            if ((motionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                this.startPoint = point;
                this.endPoint = point;
            } else if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                this.endPoint = point;
                this.makeSelection_0();
                this.startPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
                this.endPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
            } else {
                this.endPoint = point;
            }
        }
    }
    

    function processMotionInput_1(layerManager) {
        if ((this.getMotionGestureInputList_0().size_0() > 0)) {
            local endDrag = this.processDraggingMotionInput_1(layerManager);
            if (!this.isDragging) {
                this.processSelectionBoxMotionInput_1(layerManager);
            }
            if (endDrag) {
                this.isDragging = false;
            }
        }
        this.getMotionGestureInputList_0().clear_0();
    }
    

    function setSelectedRtsFormInput_1(selectedRtsFormInput) {
        local logUtil = ::LogUtil.getInstance_0();
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", selectedRtsFormInput)), "toString_0"), this, "setSelectedRtsFormInput");
        ::RTSPlayerGameInput.setSelectedRtsFormInput_1.call(this, selectedRtsFormInput);
        this.setSelectedRtsLayer_1(::CollidableDestroyableDamageableLayer.getNullInstance_0());
    }
    

    function updateFormForLayer_1(rtsLayer) {
        local scrollSelectionForm = rtsLayer.getScrollSelectionForm_0();
        if (((scrollSelectionForm != ::ScrollSelectionForm.getNullScrollSelectionForm_0()) && (this.getRtsPlayerLayerInterface_0().getGroupInterface_0()[0] == rtsLayer.getGroupInterface_0()[0]))) {
            this.updateForm_2(scrollSelectionForm, rtsLayer.getRTSFormInput_0());
            this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(::CollidableDestroyableDamageableLayer.getNullInstance_0());
            this.setSelectedRtsLayer_1(rtsLayer);
        } else {
            this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(this.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0());
            this.setSelectedRtsFormInput_1(this.getRtsPlayerLayerInterface_0().getRTSFormInput_0());
            this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(::CollidableDestroyableDamageableLayer.getNullInstance_0());
        }
    }
    

    function updateForm_2(scrollSelectionForm, rtfFormInput) {
        this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(scrollSelectionForm);
        this.setSelectedRtsFormInput_1(rtfFormInput);
    }
    

    function setSelectedRTSLayer_2(rtSLayer, geographicMapCellPosition) {
        if (((rtSLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && (this.getRtsPlayerLayerInterface_0().getGroupInterface_0()[0] != rtSLayer.getGroupInterface_0()[0]))) {
            this.getRtsPlayerLayerInterface_0().add_1(::ErrorSound.getInstance_0());
            ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.notYoursGameNotificationEvent);
            return;
        }
        local gameCanvas = this.getGameCanvas_0();
        if ((rtSLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.getRtsPlayerLayerInterface_0().add_1(::SelectBuildingSound.getInstance_0());
            local rtsLayer = rtSLayer;
            rtsLayer.select_0();
            this.updateFormForLayer_1(rtsLayer);
            if ((gameCanvas.getGameState_0() == this.gameStateFactory.PLAYING_GAME_STATE)) {
                if (rtsLayer.isSelfUpgradeable_0()) {
                    gameCanvas.updateCurrentTouchInputFactory_1(::RTSTouchButtonsBuilder().jinit_RTSTouchButtonsBuilder_0());
                } else {
                    gameCanvas.updateCurrentTouchInputFactory_1(::NoBuildingSelectedTouchButtonsBuilder().jinit_NoBuildingSelectedTouchButtonsBuilder_0());
                }
            } else {
                local endLevelTouchButtonsBuilder = ::EndLevelTouchButtonsBuilder().jinit_EndLevelTouchButtonsBuilder_0();
                if ((this.touchButtonsBuilderFactory != null)) {
                    endLevelTouchButtonsBuilder.add_1(this.touchButtonsBuilderFactory.getInstance_0());
                }
                gameCanvas.updateCurrentTouchInputFactory_1(endLevelTouchButtonsBuilder);
            }
        } else {
            this.logUtil.putF_3("Set Player Default Form", this, "setSelectedRTSLayer");
            this.getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(this.getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0());
            this.setSelectedRtsFormInput_1(this.getRtsPlayerLayerInterface_0().getRTSFormInput_0());
            this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(::CollidableDestroyableDamageableLayer.getNullInstance_0());
            if ((gameCanvas.getGameState_0() == this.gameStateFactory.PLAYING_GAME_STATE)) {
                gameCanvas.updateCurrentTouchInputFactory_1(::NoBuildingSelectedTouchButtonsBuilder().jinit_NoBuildingSelectedTouchButtonsBuilder_0());
            } else {
                local endLevelNoBuildingSelectedTouchButtonsBuilder = ::EndLevelNoBuildingSelectedTouchButtonsBuilder().jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0();
                if ((this.touchButtonsBuilderFactory != null)) {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add_1(this.touchButtonsBuilderFactory.getInstance_0());
                }
                gameCanvas.updateCurrentTouchInputFactory_1(endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        this.getSelectedRtsFormInput_0().setSelectedGeographicCellPosition_1(geographicMapCellPosition);
        this.getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(rtSLayer);
        this.updatePaintable_0();
    }
    

    function updatePaintable_0() {
        local list = this.getSelectedBuildingPlayerGameInput_0().getSelectedBasicArrayList_0();
        if ((list.size_0() > 1)) {
            local geographicMapCompositeInterface = this.getGameCanvas_0();
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            this.multiSelectPaintable.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
            this.multiSelectPaintable.update_1(list);
            this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1(this.multiSelectPaintable);
        } else if ((list.size_0() == 1)) {
            local rtsLayer = list.get_1(0);
            this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1(rtsLayer.createHudPaintable_0());
        } else {
            this.getRTSLayerInfoPaintable_0().updateRTSLayerInfoInit_1(::NullInitUpdatePaintable.getInstance_0());
        }
    }
    

    function paint_1(graphics) {
        ::RTSPlayerGameInput.paint_1.call(this, graphics);
        if (((this.startPoint != ::PointFactory.getInstance_0().ZERO_ZERO) && (this.endPoint != ::PointFactory.getInstance_0().ZERO_ZERO))) {
            graphics.setColor_1(::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
            local rectX1 = this.startPoint.getX_0();
            local rectY1 = this.startPoint.getY_0();
            local rectX2 = this.endPoint.getX_0();
            local rectY2 = this.endPoint.getY_0();
            if ((rectX1 > rectX2)) {
                rectX2 = rectX1;
                rectX1 = this.endPoint.getX_0();
            }
            if ((rectY1 > rectY2)) {
                rectY2 = rectY1;
                rectY1 = this.endPoint.getY_0();
            }
            graphics.drawRect_4(rectX1, rectY1, ::jint(rectX2 - rectX1), ::jint(rectY2 - rectY1));
        }
    }
    

    function onMotionGestureEvent_1(motionGestureEvent) {
        this.getMotionGestureInputList_0().add_1(motionGestureEvent);
    }
    

    function onScrolledMotionGestureEvent_1(motionGestureEvent) {
    }
    

    function getSelectedRtsLayer_0() {
        return this.selectedRtsLayer;
    }
    

    function setSelectedRtsLayer_1(selectedRtsLayer) {
        this.selectedRtsLayer = selectedRtsLayer;
    }
}


