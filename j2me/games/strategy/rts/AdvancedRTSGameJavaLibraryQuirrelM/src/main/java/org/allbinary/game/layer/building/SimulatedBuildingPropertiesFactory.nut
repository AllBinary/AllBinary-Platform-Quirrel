/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer.building

::SimulatedBuildingPropertiesFactory <- class(::BuildingPropertiesFactory) {
    static jclassname = "SimulatedBuildingPropertiesFactory";
    static jpackage = "org.allbinary.game.layer.building";
    static jinterfaces = " ";
    static jclinitstate = [0, "SimulatedBuildingPropertiesFactory"];

    function initFields_SimulatedBuildingPropertiesFactory() {
    }

    function jinit_SimulatedBuildingPropertiesFactory_0() {
        if (::SimulatedBuildingPropertiesFactory.jclinitstate[0] != 3) ::jclinit(::SimulatedBuildingPropertiesFactory);
        ::BuildingPropertiesFactory.jinit_BuildingPropertiesFactory_0.call(this);
        this.initFields_SimulatedBuildingPropertiesFactory();
        return this;
    }
    function staticGet_instanceC() {
        if (::SimulatedBuildingPropertiesFactory.jclinitstate[0] != 3) {
            ::jclinit(::SimulatedBuildingPropertiesFactory);
            if (!("SimulatedBuildingPropertiesFactory.instanceC" in ::jstatic)) {
                ::jstatic["SimulatedBuildingPropertiesFactory.instanceC"] <- null;
                ::jstatic["SimulatedBuildingPropertiesFactory.instanceC"] <- ::SimulatedBuildingPropertiesFactory().jinit_SimulatedBuildingPropertiesFactory_0();
            }
        }
        return ::jstatic["SimulatedBuildingPropertiesFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::SimulatedBuildingPropertiesFactory.jclinitstate[0] != 3) ::jclinit(::SimulatedBuildingPropertiesFactory);
        ::jstatic["SimulatedBuildingPropertiesFactory.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SimulatedBuildingPropertiesFactory, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::SimulatedBuildingPropertiesFactory.staticGet_instanceC();
    }
    

    function getEfficiencyPerLevel_1(buildingLayer) {
        return 0;
    }
    

    function getDamageFloaters_1(buildingLayer) {
        local damageFloaters = ::DamageFloaters.getInstance_0();
        this.damageFloatersPaintableInterface = damageFloaters;
        return damageFloaters;
    }
    

    function getHealthBar_1(buildingLayer) {
        return ::NullPaintable.getInstance_0();
    }
    

    function getHashtable_0() {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
    

    function getTrackingEvent_1(buildingLayer) {
        return ::TrackingEvent().jinit_TrackingEvent_1(::TrackingEventHandler.getInstance_0());
    }
}


