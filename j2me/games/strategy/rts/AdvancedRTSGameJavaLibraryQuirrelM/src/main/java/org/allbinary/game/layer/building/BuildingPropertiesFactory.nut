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

::BuildingPropertiesFactory <- class(::JObject) {
    static jclassname = "BuildingPropertiesFactory";
    static jpackage = "org.allbinary.game.layer.building";
    static jinterfaces = " ";
    static jclinitstate = [0, "BuildingPropertiesFactory"];
    damageFloatersPaintableInterface = null;

    function initFields_BuildingPropertiesFactory() {
        this.damageFloatersPaintableInterface = ::NullPaintable.getInstance_0();
    }

    function jinit_BuildingPropertiesFactory_0() {
        if (::BuildingPropertiesFactory.jclinitstate[0] != 3) ::jclinit(::BuildingPropertiesFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BuildingPropertiesFactory();
        return this;
    }
    function staticGet_instance() {
        if (::BuildingPropertiesFactory.jclinitstate[0] != 3) {
            ::jclinit(::BuildingPropertiesFactory);
            if (!("BuildingPropertiesFactory.instance" in ::jstatic)) {
                ::jstatic["BuildingPropertiesFactory.instance"] <- null;
                ::jstatic["BuildingPropertiesFactory.instance"] <- ::BuildingPropertiesFactory().jinit_BuildingPropertiesFactory_0();
            }
        }
        return ::jstatic["BuildingPropertiesFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BuildingPropertiesFactory.jclinitstate[0] != 3) ::jclinit(::BuildingPropertiesFactory);
        ::jstatic["BuildingPropertiesFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BuildingPropertiesFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BuildingPropertiesFactory.staticGet_instance();
    }
    

    function getEfficiencyPerLevel_1(buildingLayer) {
        return ::jint(::jint(10000 / buildingLayer.getMaxLevel_0()) + (10000 % buildingLayer.getMaxLevel_0()));
    }
    

    function getDamageFloaters_1(buildingLayer) {
        local damageFloaters = ::DamageFloaters.getInstance_0();
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().DAMAGE_FLOATERS)) {
            damageFloaters = ::PtsDamageFloaters().jinit_PtsDamageFloaters_1(buildingLayer);
            this.damageFloatersPaintableInterface = damageFloaters;
        } else {
            damageFloaters = ::DamageFloaters().jinit_DamageFloaters_0();
        }
        return damageFloaters;
    }
    

    function getHealthBar_1(buildingLayer) {
        local healthBar = ::NullPaintable.getInstance_0();
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().HEALTH_BARS)) {
            healthBar = ::HealthBar().jinit_HealthBar_4(buildingLayer, buildingLayer.getHealthInterface_0(), ::HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(buildingLayer, ::BasicHudFactory.getInstance_0().BOTTOMLEFT), ::jint(-1));
        }
        return healthBar;
    }
    

    function getHashtable_0() {
        return ::StdUtil.getInstance_0().createHashtable_0();
    }
    

    function getTrackingEvent_1(buildingLayer) {
        return ::TrackingEvent().jinit_TrackingEvent_1(buildingLayer);
    }
}


