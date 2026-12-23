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

::SelectedRTSLayersPlayerGameInput <- class(::PlayerGameInput) {
    static jclassname = "SelectedRTSLayersPlayerGameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    inputProcessorArray = null;
    list = null;
    isSingleKeyProcessing = false;
    selectedRTSLayersList = null;
    preSelectedRTSLayersList = null;
    paintSelectedRTSLayersList = null;
    rtsPlayerLayerInterface = null;
    selectRTSLayerVisitorInterface = null;
    upgradeGameNotificationEvent = null;
    noMoneyGameNotificationEvent = null;
    downgradeGameNotificationEvent = null;

    function initFields_SelectedRTSLayersPlayerGameInput() {
        this.inputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        ;
        this.isSingleKeyProcessing = (::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) || ::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS));
        this.selectedRTSLayersList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.preSelectedRTSLayersList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.paintSelectedRTSLayersList = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_SelectedRTSLayersPlayerGameInput_5(towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface) {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, list, ::BasicArrayListD().jinit_BasicArrayListD_0(), playerInputId);
        this.initFields_SelectedRTSLayersPlayerGameInput();
        this.initInputProcessors_0();
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.list = list;
        this.selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface.create_1(this);
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.upgradeGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().UPGRADE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.noMoneyGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.downgradeGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().DOWNGRADE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.upgradeGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.downgradeGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function isSelected_1(rtsLayer) {
        if (::jcall(this.selectedRTSLayersList, "contains_1", rtsLayer)) {
            return true;
        } else {
            return false;
        }
    }
    

    function upgrade_0() {
        local anyChanged = false;
        for (local index = ::jint(this.selectedRTSLayersList.size_0() - 1); (index >= 0); index--) {
            local rtsLayer = this.selectedRTSLayersList.get_1(index);
            if (rtsLayer.isUpgradeable_0()) {
                local capital = this.rtsPlayerLayerInterface.getCapital_0();
                local upgradeCost = rtsLayer.getUpgradeCost_0();
                if ((upgradeCost <= capital.getTotalMoney_0())) {
                    anyChanged = true;
                    this.rtsPlayerLayerInterface.add_1(::UpgradeSound.getInstance_0());
                    rtsLayer.upgrade_0();
                    capital.removeMoney_1(upgradeCost);
                    if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                        ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.upgradeGameNotificationEvent);
                    }
                } else {
                    this.rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
                    if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                        ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.noMoneyGameNotificationEvent);
                    }
                }
            }
        }
        if (anyChanged) {
            local rtsPlayerGameInput = (this.rtsPlayerLayerInterface.getPlayerGameInput_0());
            rtsPlayerGameInput.updatePaintable_0();
        }
    }
    

    function downgrade_0() {
        local anyChanged = false;
        for (local index = this.selectedRTSLayersList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local rtsLayer = this.selectedRTSLayersList.get_1(index);
            if (rtsLayer.isDowngradeable_0()) {
                anyChanged = true;
                this.rtsPlayerLayerInterface.add_1(::DowngradeSound.getInstance_0());
                local downgradeCost = rtsLayer.getDowngradeCost_0();
                rtsLayer.downgrade_0();
                local capital = this.rtsPlayerLayerInterface.getCapital_0();
                capital.addMoney_1(downgradeCost);
                if (!this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                    ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.downgradeGameNotificationEvent);
                }
            }
        }
        if (anyChanged) {
            local rtsPlayerGameInput = (this.rtsPlayerLayerInterface.getPlayerGameInput_0());
            rtsPlayerGameInput.updatePaintable_0();
        }
    }
    

    function initInputProcessors_0() {
        { let jix1 = ::Canvas.staticGet_KEY_NUM1(); this.inputProcessorArray[jix1] = ::SelectedRTSLayersPlayerUpgradeGameInputProcessor().jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM3(); this.inputProcessorArray[jix1] = ::SelectedRTSLayersPlayerDowngradeGameInputProcessor().jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(this) };
        ::GameInputProcessorUtil.init_1(this.inputProcessorArray);
    }
    

    function processInputKey_1(key) {
        if ((this.selectedRTSLayersList != null)) {
            this.inputProcessorArray[key].processEvent_2(::AllBinaryGameLayerManager.getNullInstance_0(), ::GameKeyEvent.staticGet_NONE());
        }
    }
    

    function processInput_1(layerManager) {
        try {
            local size = this.list.size_0();
            local key = 0;
            for (local index = 0; (index < size); index++) {
                local gameKeyEvent = this.list.get_1(index);
                key = gameKeyEvent.getKey_0();
                this.processInputKey_1(key);
            }
            if (this.isSingleKeyProcessing) {
                this.clear_0();
            } else {
                this.update_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getSelectedBasicArrayList_0() {
        return this.selectedRTSLayersList;
    }
    

    function addSelectedRTSLayer_1(selectedLayer) {
        this.paintSelectedRTSLayersList = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        if ((selectedLayer == ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.deselectAll_0();
            this.selectedRTSLayersList.clear_0();
        } else {
            if (!::jcall(this.selectedRTSLayersList, "contains_1", selectedLayer)) {
                this.selectedRTSLayersList.add_1(selectedLayer);
            }
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
    }
    

    function setSelectedRTSLayer_1(selectedLayer) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Selected Layer: ");
        if ((selectedLayer != null)) {
            stringBuffer.append_1(::jcall(selectedLayer, "getName_0"));
        }
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "setSelectedRTSLayer");
        this.paintSelectedRTSLayersList = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        this.selectRTSLayerVisitorInterface.visit_1(selectedLayer);
        this.deselectAll_0();
        if ((this.selectedRTSLayersList.size_0() > 0)) {
            this.getPreSelectedRTSLayersList_0().clear_0();
            local tempList = this.getPreSelectedRTSLayersList_0();
            this.preSelectedRTSLayersList = this.selectedRTSLayersList;
            this.selectedRTSLayersList = tempList;
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Preselected: ").append_1(::jcall(this.preSelectedRTSLayersList, "toString_0")), "toString_0"), this, "setSelectedRTSLayer");
        }
        if ((selectedLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.selectedRTSLayersList.add_1(selectedLayer);
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
    }
    

    function getLastSelectedRtsLayer_0() {
        if (this.isAnyRTSLayerSelected_0()) {
            return this.selectedRTSLayersList.get_1(::jint(this.selectedRTSLayersList.size_0() - 1));
        } else {
            return ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        }
    }
    

    function selectAllPreselected_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Select all Preselected: ");
        stringBuffer.append_1(::jcall(this.preSelectedRTSLayersList, "toString_0"));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selectAllPreselected");
        for (local index = ::jint(this.preSelectedRTSLayersList.size_0() - 1); (index >= 0); index--) {
            local rtsLayer = this.preSelectedRTSLayersList.get_1(index);
            rtsLayer.select_0();
        }
    }
    

    function deselectAllPreselected_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Deselect all Preselected: ");
        stringBuffer.append_1(::jcall(this.preSelectedRTSLayersList, "toString_0"));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "deselectAllPreselected");
        for (local index = ::jint(this.preSelectedRTSLayersList.size_0() - 1); (index >= 0); index--) {
            local rtsLayer = this.preSelectedRTSLayersList.get_1(index);
            rtsLayer.deselect_0();
        }
        this.preSelectedRTSLayersList.clear_0();
    }
    

    function deselectAll_0() {
        for (local index = ::jint(this.selectedRTSLayersList.size_0() - 1); (index >= 0); index--) {
            local rtsLayer = this.selectedRTSLayersList.get_1(index);
            rtsLayer.deselect_0();
        }
    }
    

    function isAnyRTSLayerSelected_0() {
        if ((this.selectedRTSLayersList.size_0() == 0)) {
            return false;
        }
        return true;
    }
    

    function getPaintSelectedRTSLayersList_0() {
        return this.paintSelectedRTSLayersList;
    }
    

    function getPreSelectedRTSLayersList_0() {
        return this.preSelectedRTSLayersList;
    }
}


