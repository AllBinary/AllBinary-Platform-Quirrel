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

::RTSLayerUtil <- class(::JObject) {
    static jclassname = "RTSLayerUtil";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RTSLayerUtil"];
    logUtil = null;
    groupCommonFactory = null;
    MAX_RELOAD_TIME = 0;

    function initFields_RTSLayerUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        this.MAX_RELOAD_TIME = (::Integer.staticGet_MAX_VALUE() / 100000);
    }

    function jinit_RTSLayerUtil_0() {
        if (::RTSLayerUtil.jclinitstate[0] != 3) ::jclinit(::RTSLayerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSLayerUtil();
        return this;
    }
    function staticGet_instance() {
        if (::RTSLayerUtil.jclinitstate[0] != 3) {
            ::jclinit(::RTSLayerUtil);
            if (!("RTSLayerUtil.instance" in ::jstatic)) {
                ::jstatic["RTSLayerUtil.instance"] <- null;
                ::jstatic["RTSLayerUtil.instance"] <- ::RTSLayerUtil().jinit_RTSLayerUtil_0();
            }
        }
        return ::jstatic["RTSLayerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::RTSLayerUtil.jclinitstate[0] != 3) ::jclinit(::RTSLayerUtil);
        ::jstatic["RTSLayerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSLayerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RTSLayerUtil.staticGet_instance();
    }
    

    function createWeaponProperties_3(weaponProperties, currentLevel, lastLevel) {
        local reloadTime = weaponProperties.getReloadTime_0();
        if ((lastLevel > currentLevel)) {
            reloadTime = (reloadTime + 50);
        } else if ((lastLevel < currentLevel)) {
            reloadTime = (reloadTime - 50);
        }
        local newWeaponProperties = ::WeaponProperties().jinit_WeaponProperties_5(reloadTime, weaponProperties.getTargetingTime_0(), weaponProperties.getSpeed_0().getUnscaled_0(), ::jint(::jint(weaponProperties.getDamage_0() / lastLevel) * currentLevel), weaponProperties.getDissipation_0());
        return newWeaponProperties;
    }
    

    function downgrade_1(rtsLayer) {
        rtsLayer.setLevel_1(::jint(rtsLayer.getLevel_0() - 1));
        local partInterfaceArray = rtsLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local partInterface = null;
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            partInterface = partInterfaceArray[index];
            partInterface.setWeaponProperties_1(this.createWeaponProperties_3(partInterface.getWeaponProperties_0(), rtsLayer.getLevel_0(), ::jint(rtsLayer.getLevel_0() + 1)));
        }
        rtsLayer.select_0();
    }
    

    function upgrade_1(rtsLayer) {
        rtsLayer.setLevel_1(::jint(rtsLayer.getLevel_0() + 1));
        local partInterfaceArray = rtsLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local partInterface = null;
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            partInterface = partInterfaceArray[index];
            partInterface.setWeaponProperties_1(this.createWeaponProperties_3(partInterface.getWeaponProperties_0(), rtsLayer.getLevel_0(), ::jint(rtsLayer.getLevel_0() - 1)));
        }
        rtsLayer.select_0();
    }
    

    function getCostExponential_1(cost) {
        return (::jldiv((((cost * cost) * cost)), ((cost * 1000))));
    }
    

    function getWeaponPropertiesCost_1(weaponProperties) {
        local cost = ((::jint(weaponProperties.getDamage_0() + weaponProperties.getRange_0()) + (((::jldiv(this.MAX_RELOAD_TIME, weaponProperties.getReloadTime_0())) >> (1 & 63)))));
        cost = this.getCostExponential_1(cost);
        return ::jint(cost);
    }
    

    function getCost_1(rtsLayer) {
        local total = 0;
        local partInterfaceArray = rtsLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local partInterface = null;
        local weaponProperties = null;
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            partInterface = partInterfaceArray[index];
            weaponProperties = partInterface.getWeaponProperties_0();
            total = ::jint(total + this.getWeaponPropertiesCost_1(weaponProperties));
        }
        return total;
    }
    

    function getDowngradeCost_1(rtsLayer) {
        local partInterfaceArray = rtsLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local downgradeCost = 0;
        local partInterface = null;
        local weaponProperties = null;
        local downgradeWeaponCost = 0;
        local currentWeaponCost = 0;
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            partInterface = partInterfaceArray[index];
            weaponProperties = partInterface.getWeaponProperties_0();
            downgradeWeaponCost = this.getWeaponPropertiesCost_1(this.createWeaponProperties_3(weaponProperties, ::jint(rtsLayer.getLevel_0() - 1), rtsLayer.getLevel_0()));
            currentWeaponCost = this.getWeaponPropertiesCost_1(weaponProperties);
            downgradeCost = ::jint(downgradeCost + (::jint(currentWeaponCost - downgradeWeaponCost)));
        }
        downgradeCost = (::jint(downgradeCost * 9) / 10);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Total Cost: ").appendint_1(downgradeCost), "toString_0"), this, "getDowngradeCost");
        return downgradeCost;
    }
    

    function getUpgradeCost_1(rtsLayer) {
        local upgradeCost = 0;
        local partInterfaceArray = rtsLayer.getPartInterfaceArray_0();
        local size = partInterfaceArray.len();
        local partInterface = null;
        local weaponProperties = null;
        local upgradedWeaponCost = 0;
        local currentWeaponCost = 0;
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            partInterface = partInterfaceArray[index];
            weaponProperties = partInterface.getWeaponProperties_0();
            upgradedWeaponCost = this.getWeaponPropertiesCost_1(this.createWeaponProperties_3(weaponProperties, ::jint(rtsLayer.getLevel_0() + 1), rtsLayer.getLevel_0()));
            currentWeaponCost = this.getWeaponPropertiesCost_1(weaponProperties);
            upgradeCost = ::jint(upgradeCost + (::jint(upgradedWeaponCost - currentWeaponCost)));
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Total Cost: ").appendint_1(upgradeCost), "toString_0"), this, "getUpgradeCost");
        return upgradeCost;
    }
    

    function destroyAndClear_1(list) {
        local rtsLayer = null;
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            rtsLayer = list.get_1(index);
            rtsLayer.setDestroyed_1(true);
        }
        list.clear_0();
    }
    

    function createFakeRTSLayerHashtable_1(baseRaceTrackGeographicMap) {
        local hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        local layerManager = ::FakeLayerManager().jinit_FakeLayerManager_1(::GameInfo.staticGet_NONE());
        layerManager.setGeographicMapInterface_1([baseRaceTrackGeographicMap]);
        hashtable.put_2(::AllBinaryGameLayerManager.staticGet_ID(), layerManager);
        hashtable.put_2(::DirectionFactory.getInstance_0().NAME, ::DirectionFactory.getInstance_0().LEFT);
        hashtable.put_2(this.groupCommonFactory.ID, ::BasicGroupFactory.getInstance_0().NONE_ARRAY);
        return hashtable;
    }
}


