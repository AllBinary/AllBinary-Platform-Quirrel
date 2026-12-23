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
// package org.allbinary.game.rts.technology

::DamageTechnology <- class(::JObject) {
    static jclassname = "DamageTechnology";
    static jpackage = "org.allbinary.game.rts.technology";
    static jinterfaces = " RTSInterface ";
    level = 0;
    maxLevel = 0;

    function initFields_DamageTechnology() {
        ;
        ;
    }
    

    function jinit_DamageTechnology_1(maxLevel) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DamageTechnology();
        this.maxLevel = maxLevel;
        return this;
    }
    

    function isCompleted_0() {
        return false;
    }
    

    function getPercentComplete_0() {
        return 0;
    }
    

    function getLevel_0() {
        return this.level;
    }
    

    function getMaxLevel_0() {
        return this.maxLevel;
    }
    

    function getCost_0() {
        return 0;
    }
    

    function downgrade_0() {
    }
    

    function getDowngradeCost_0() {
        return 0;
    }
    

    function isDowngradeable_0() {
        return false;
    }
    

    function getUpgradeCost_0() {
        return ::jint((::jint(this.getLevel_0() * this.getLevel_0())) * 1000);
    }
    

    function isUpgradeable_0() {
        if ((this.getLevel_0() < this.getMaxLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function upgrade_0() {
        this.level += (this.level != 2147483647 ? 1 : -4294967295);
        local unitTechnologySingletonFactory = ::UnitTechnologySingletonFactory.getInstance_0();
        unitTechnologySingletonFactory.setDamage_1(::jint(unitTechnologySingletonFactory.getDamage_0() + (::jint(this.getLevel_0() * 100))));
    }
    

    function isSelfUpgradeable_0() {
        return false;
    }
}


