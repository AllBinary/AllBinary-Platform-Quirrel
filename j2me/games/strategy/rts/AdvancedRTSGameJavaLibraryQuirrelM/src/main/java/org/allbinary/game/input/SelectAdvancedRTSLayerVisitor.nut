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
// package org.allbinary.game.input

::SelectAdvancedRTSLayerVisitor <- class(::Visitor) {
    static jclassname = "SelectAdvancedRTSLayerVisitor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    selectedRTSLayersPlayerGameInput = null;

    function initFields_SelectAdvancedRTSLayerVisitor() {
        ;
    }
    

    function jinit_SelectAdvancedRTSLayerVisitor_1(selectedRTSLayersPlayerGameInput) {
        ::Visitor.jinit_Visitor_0.call(this);
        this.initFields_SelectAdvancedRTSLayerVisitor();
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
        return this;
    }
    

    function visit_1(anyType) {
        local selectedLayer = anyType;
        if (((selectedLayer != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && (selectedLayer.getType_0() == ::BuildingLayer.getStaticType_0()))) {
            local rtsGameLayer = selectedLayer;
            local assignWaypointsUtil = ::AssignWaypointsUtil.getInstance_0();
            local list = this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList_0();
            local currentRTSLayer = null;
            local unitLayer = null;
            for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
                currentRTSLayer = list.get_1(index);
                if ((currentRTSLayer.getType_0() == ::UnitLayer.getStaticType_0())) {
                    unitLayer = currentRTSLayer;
                    unitLayer.setParentLayer_1(rtsGameLayer);
                    assignWaypointsUtil.set_2(unitLayer, rtsGameLayer);
                }
            }
        }
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
}


