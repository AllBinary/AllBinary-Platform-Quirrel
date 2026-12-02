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
// package org.allbinary.game.input.form

::RTSFormInput <- class(::JObject) {
    static jclassname = "RTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    logUtil = null;
    groupCommonFactory = null;
    hashtable = null;
    newUnconstructedRTSLayerInterfaceArray = null;
    groupInterfaceArray = null;
    selectedGeographicCellPosition = null;
    stickyItemSelected = false;
    selectedStickyItemIndex = 0;
    selectedStickyItem = null;

    function initFields_RTSFormInput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        this.newUnconstructedRTSLayerInterfaceArray = ::jnewarray(7, null);
        ;
        this.selectedGeographicCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.stickyItemSelected = false;
        this.selectedStickyItemIndex = 0;
        this.selectedStickyItem = ::ABCustomItem.getNullInstance_0();
    }
    

    function jinit_RTSFormInput_1(groupInterfaceArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSFormInput();
        local size = this.newUnconstructedRTSLayerInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.newUnconstructedRTSLayerInterfaceArray[index] = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        }
        this.groupInterfaceArray = groupInterfaceArray;
        this.hashtable.put_2(::DirectionFactory.getInstance_0().NAME, ::DirectionFactory.getInstance_0().DOWN);
        if ((groupInterfaceArray != null)) {
            this.hashtable.put_2(this.groupCommonFactory.ID, groupInterfaceArray);
        }
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
    }
    

    function processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        local index = this.getIndexAt_2(rtsPlayerLayerInterface, point);
        if ((index < 0)) {
            return;
        }
        local scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        local item = scrollSelectionForm.get_1(index);
        if ((item == null)) {
            return;
        }
        this.processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    function process_1(layerManager) {
        this.setAllBinaryGameLayerManager_1(layerManager);
    }
    

    function processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
    }
    

    function processSticky_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        local index = this.getIndexAt_2(rtsPlayerLayerInterface, point);
        if ((index < 0)) {
            return false;
        }
        local scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        local item = scrollSelectionForm.get_1(index);
        if ((item == null)) {
            return false;
        }
        this.processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        return true;
    }
    

    function processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
    }
    

    function getItemAt_2(rtsPlayerLayerInterface, point) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Point: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", point)), "toString_0"), this, "getItemAt");
        local scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        return scrollSelectionForm.getSelectedItem_1(point);
    }
    

    function getIndexAt_2(rtsPlayerLayerInterface, point) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Point: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", point)), "toString_0"), this, "getItemAt");
        local scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        return scrollSelectionForm.getSelectedIndexForPoint_1(point);
    }
    

    function getInstance_3(layerManager, aItem, geographicMapCellPosition) {
        local item = aItem;
        local layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface_0();
        local cellPoint = geographicMapCellPosition.getPoint_0();
        if ((layerInterfaceFactoryInterface != null)) {
            this.hashtable.put_2(::AllBinaryGameLayerManager.staticGet_ID(), layerManager);
            return layerInterfaceFactoryInterface.getNextInstance_4(this.getHashtable_0(), cellPoint.getX_0(), cellPoint.getY_0(), cellPoint.getZ_0());
        }
        return ::CollidableDestroyableDamageableLayer.getNullInstance_0();
    }
    

    function getSelectedGeographicCellPosition_0() {
        return this.selectedGeographicCellPosition;
    }
    

    function setSelectedGeographicCellPosition_1(selectedGeographicCellPosition) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Selected GeographicMapCellPosition: ").append_1(::jcall(selectedGeographicCellPosition, "toString_0")), "toString_0"), this, "setSelectedGeographicCellPosition");
        this.selectedGeographicCellPosition = selectedGeographicCellPosition;
    }
    

    function isStickyItemSelected_0() {
        return this.stickyItemSelected;
    }
    

    function setStickyItemSelected_1(stickyItemSelected) {
        this.stickyItemSelected = stickyItemSelected;
    }
    

    function getSelectedStickyItem_0() {
        return this.selectedStickyItem;
    }
    

    function setSelectedStickyItem_1(selectedStickyItem) {
        this.selectedStickyItem = selectedStickyItem;
    }
    

    function getSelectedStickyItemIndex_0() {
        return this.selectedStickyItemIndex;
    }
    

    function setSelectedStickyItemIndex_1(selectedStickyItemIndex) {
        this.selectedStickyItemIndex = selectedStickyItemIndex;
    }
    

    function getHashtable_0() {
        return this.hashtable;
    }
}


