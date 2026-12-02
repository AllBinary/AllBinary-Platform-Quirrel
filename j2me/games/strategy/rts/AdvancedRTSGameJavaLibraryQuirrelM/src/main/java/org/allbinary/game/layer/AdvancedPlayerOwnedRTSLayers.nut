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
// package org.allbinary.game.layer

::AdvancedPlayerOwnedRTSLayers <- class(::PlayerOwnedRTSLayers) {
    static jclassname = "AdvancedPlayerOwnedRTSLayers";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    unitsList = null;
    waypointsList = null;
    buildingList = null;
    baseList = null;
    garrisonList = null;
    houseList = null;
    labList = null;
    factoryList = null;

    function initFields_AdvancedPlayerOwnedRTSLayers() {
        this.unitsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.waypointsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.buildingList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.baseList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.garrisonList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.houseList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.labList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.factoryList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_AdvancedPlayerOwnedRTSLayers_0() {
        ::PlayerOwnedRTSLayers.jinit_PlayerOwnedRTSLayers_0.call(this);
        this.initFields_AdvancedPlayerOwnedRTSLayers();
        return this;
    }
    

    function addUnit_1(rtsLayer) {
        this.unitsList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function addWaypoint_1(rtsLayer) {
        this.waypointsList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function addBase_1(rtsLayer) {
        this.baseList.add_1(rtsLayer);
        this.buildingList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function addGarrison_1(rtsLayer) {
        this.garrisonList.add_1(rtsLayer);
        this.buildingList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function addHouse_1(rtsLayer) {
        this.houseList.add_1(rtsLayer);
        this.buildingList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function addLab_1(rtsLayer) {
        this.labList.add_1(rtsLayer);
        this.buildingList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function addFactory_1(rtsLayer) {
        this.factoryList.add_1(rtsLayer);
        this.buildingList.add_1(rtsLayer);
        this.rtsLayerList.add_1(rtsLayer);
    }
    

    function removeUnit_1(gameLayer) {
        this.unitsList.remove_1(gameLayer);
        this.rtsLayerList.remove_1(gameLayer);
    }
    

    function removeWaypoint_1(gameLayer) {
        this.waypointsList.remove_1(gameLayer);
        this.rtsLayerList.remove_1(gameLayer);
    }
    

    function getUnitsList_0() {
        return this.unitsList;
    }
    

    function getWaypointsList_0() {
        return this.waypointsList;
    }
    

    function getBaseList_0() {
        return this.baseList;
    }
    

    function getGarrisonList_0() {
        return this.garrisonList;
    }
    

    function getHouseList_0() {
        return this.houseList;
    }
    

    function getLabList_0() {
        return this.labList;
    }
    

    function getFactoryList_0() {
        return this.factoryList;
    }
    

    function getTotalBuildings_0() {
        return ::jint(::jint(::jint(::jint(this.baseList.size_0() + this.garrisonList.size_0()) + this.houseList.size_0()) + this.labList.size_0()) + this.factoryList.size_0());
    }
    

    function removeBuilding_1(layerInterface) {
        this.buildingList.add_1(layerInterface);
        if (this.getBaseList_0().remove_1(layerInterface)) {
            this.rtsLayerList.remove_1(layerInterface);
        } else if (this.getFactoryList_0().remove_1(layerInterface)) {
            this.rtsLayerList.remove_1(layerInterface);
        } else if (this.getGarrisonList_0().remove_1(layerInterface)) {
            this.rtsLayerList.remove_1(layerInterface);
        } else if (this.getLabList_0().remove_1(layerInterface)) {
            this.rtsLayerList.remove_1(layerInterface);
        } else if (this.getHouseList_0().remove_1(layerInterface)) {
            this.rtsLayerList.remove_1(layerInterface);
        }
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::PlayerOwnedRTSLayers.toString_0.call(this));
        stringBuffer.append_1(" Bases: ");
        stringBuffer.appendint_1(this.getBaseList_0().size_0());
        stringBuffer.append_1(" Factory: ");
        stringBuffer.appendint_1(this.getFactoryList_0().size_0());
        stringBuffer.append_1(" Garrison: ");
        stringBuffer.appendint_1(this.getGarrisonList_0().size_0());
        stringBuffer.append_1(" Labs: ");
        stringBuffer.appendint_1(this.getLabList_0().size_0());
        stringBuffer.append_1(" Houses: ");
        stringBuffer.appendint_1(this.getHouseList_0().size_0());
        stringBuffer.append_1(" Waypoints: ");
        stringBuffer.appendint_1(this.getWaypointsList_0().size_0());
        stringBuffer.append_1(" Units: ");
        stringBuffer.appendint_1(this.getUnitsList_0().size_0());
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getBuildingList_0() {
        return this.buildingList;
    }
}


