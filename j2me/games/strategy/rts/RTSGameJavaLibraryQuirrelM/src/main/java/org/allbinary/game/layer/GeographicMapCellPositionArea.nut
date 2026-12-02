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
// package org.allbinary.game.layer

::GeographicMapCellPositionArea <- class(::GeographicMapCellPositionAreaBase) {
    static jclassname = "GeographicMapCellPositionArea";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    cellPositionsUtil = null;
    layerCoveringCellPositionsUtil = null;
    reusableOccupyingGeographicMapCellPositionList = null;
    reusableSurroundingGeographicMapCellPositionList = null;
    surroundingCircularIndexUtil = null;
    layerInterface = null;
    LIST = null;
    occupyingGeographicMapCellPositionList = null;
    surroundingGeographicMapCellPositionList = null;

    function initFields_GeographicMapCellPositionArea() {
        this.cellPositionsUtil = ::CellPositionsUtil.getInstance_0();
        this.layerCoveringCellPositionsUtil = ::LayerCoveringCellPositionsUtil.getInstance_0();
        this.reusableOccupyingGeographicMapCellPositionList = ::BasicArrayListS().jinit_BasicArrayListS_1(4);
        this.reusableSurroundingGeographicMapCellPositionList = ::BasicArrayListS().jinit_BasicArrayListS_1(12);
        this.surroundingCircularIndexUtil = ::CircularIndexUtil.createInstance_1(0);
        ;
        this.LIST = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        this.occupyingGeographicMapCellPositionList = this.LIST;
        this.surroundingGeographicMapCellPositionList = this.LIST;
    }
    

    function jinit_GeographicMapCellPositionArea_1(layerInterface) {
        ::GeographicMapCellPositionAreaBase.jinit_GeographicMapCellPositionAreaBase_0.call(this);
        this.initFields_GeographicMapCellPositionArea();
        this.layerInterface = layerInterface;
        return this;
    }
    

    function update_1(geographicMapInterface) {
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY_5(geographicMapInterface, this.layerInterface, this.layerInterface.getXP_0(), this.layerInterface.getYP_0(), this.reusableOccupyingGeographicMapCellPositionList);
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding_3(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList);
        this.surroundingCircularIndexUtil.setSize_1(this.surroundingGeographicMapCellPositionList.size_0());
    }
    

    function getOccupyingGeographicMapCellPositionList_0() {
        return this.occupyingGeographicMapCellPositionList;
    }
    

    function getSurroundingGeographicMapCellPositionList_0() {
        return this.surroundingGeographicMapCellPositionList;
    }
    

    function getNextSurroundingGeographicMapCellPosition_0() {
        local geographicMapCellPosition = this.surroundingGeographicMapCellPositionList.get_1(this.surroundingCircularIndexUtil.getIndex_0());
        this.surroundingCircularIndexUtil.next_0();
        return geographicMapCellPosition;
    }
}


