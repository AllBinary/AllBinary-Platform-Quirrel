/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::CompositeRTSFormInput <- class(::RTSFormInput) {
    static jclassname = "CompositeRTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    rtsFormInputArray = null;
    itemIndex = null;
    isPrimaryWaypointCreator = false;

    function initFields_CompositeRTSFormInput() {
        ;
        ;
        ;
    }
    

    function jinit_CompositeRTSFormInput_3(groupInterface, isPrimaryWaypointCreator, itemIndex) {
        ::RTSFormInput.jinit_RTSFormInput_1.call(this, groupInterface);
        this.initFields_CompositeRTSFormInput();
        this.itemIndex = itemIndex;
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        this.rtsFormInputArray = ::jnewarray(2, null);
        this.rtsFormInputArray[0] = ::WaypointRTSFormInput().jinit_WaypointRTSFormInput_2(this.groupInterfaceArray, isPrimaryWaypointCreator);
        this.rtsFormInputArray[1] = ::UnitRTSFormInput().jinit_UnitRTSFormInput_1(this.groupInterfaceArray);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::RTSFormInput.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local size = this.rtsFormInputArray.len();
        for (local index = 0; (index < size); index++) {
            this.rtsFormInputArray[index].setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
        }
    }
    

    function processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        local scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        local index = scrollSelectionForm.getSelectedIndexForPoint_1(point);
        if ((this.isStickyItemSelected_0() && (associatedRtsLayer == ::CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            if ((this.getSelectedStickyItemIndex_0() <= this.itemIndex[0])) {
                this.rtsFormInputArray[0].processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        } else if ((index > this.itemIndex[0])) {
            this.rtsFormInputArray[1].processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
    }
    

    function processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3((((::CommonLabels.getInstance_0().INDEX_LABEL + ::jstr(index)) + " > ") + ::jstr(this.itemIndex[0])), this, commonStrings.PROCESS);
        if ((this.isStickyItemSelected_0() && (associatedRtsLayer == ::CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            if ((this.getSelectedStickyItemIndex_0() <= this.itemIndex[0])) {
                this.rtsFormInputArray[0].processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        } else if ((index > this.itemIndex[0])) {
            this.rtsFormInputArray[1].processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
    }
    

    function processSticky_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        return this.rtsFormInputArray[0].processSticky_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
    }
    

    function processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        this.rtsFormInputArray[0].processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    function getSelectedStickyItemIndex_0() {
        return this.rtsFormInputArray[0].getSelectedStickyItemIndex_0();
    }
    

    function isStickyItemSelected_0() {
        return this.rtsFormInputArray[0].isStickyItemSelected_0();
    }
    

    function setStickyItemSelected_1(stickyItemSelected) {
        this.rtsFormInputArray[0].setStickyItemSelected_1(stickyItemSelected);
    }
    

    function getSelectedStickyItem_0() {
        return this.rtsFormInputArray[0].getSelectedStickyItem_0();
    }
    

    function setSelectedStickyItem_1(selectedStickyItem) {
        this.rtsFormInputArray[0].setSelectedStickyItem_1(selectedStickyItem);
    }
}


