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

::UnitTechnologySingletonFactory <- class(::JObject) {
    static jclassname = "UnitTechnologySingletonFactory";
    static jpackage = "org.allbinary.game.rts.technology";
    static jinterfaces = " ";
    static jclinitstate = [0, "UnitTechnologySingletonFactory"];
    damage = 0;
    health = 0;
    reload = 0;
    repair = 0;
    speed = 0;

    function initFields_UnitTechnologySingletonFactory() {
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::UnitTechnologySingletonFactory.jclinitstate[0] != 3) {
            ::jclinit(::UnitTechnologySingletonFactory);
            if (!("UnitTechnologySingletonFactory.instance" in ::jstatic)) {
                ::jstatic["UnitTechnologySingletonFactory.instance"] <- null;
                ::jstatic["UnitTechnologySingletonFactory.instance"] <- ::UnitTechnologySingletonFactory().jinit_UnitTechnologySingletonFactory_0();
            }
        }
        return ::jstatic["UnitTechnologySingletonFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::UnitTechnologySingletonFactory.jclinitstate[0] != 3) ::jclinit(::UnitTechnologySingletonFactory);
        ::jstatic["UnitTechnologySingletonFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UnitTechnologySingletonFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::UnitTechnologySingletonFactory.staticGet_instance();
    }
    

    function jinit_UnitTechnologySingletonFactory_0() {
        if (::UnitTechnologySingletonFactory.jclinitstate[0] != 3) ::jclinit(::UnitTechnologySingletonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UnitTechnologySingletonFactory();
        return this;
    }
    

    function init_0() {
        this.setDamage_1(0);
        this.setHealth_1(0);
        this.setReload_1(0);
        this.setRepair_1(0);
        this.setSpeed_1(0);
    }
    

    function getDamage_0() {
        return this.damage;
    }
    

    function setDamage_1(damage) {
        this.damage = damage;
    }
    

    function getHealth_0() {
        return this.health;
    }
    

    function setHealth_1(health) {
        this.health = health;
    }
    

    function getReload_0() {
        return this.reload;
    }
    

    function setReload_1(reload) {
        this.reload = reload;
    }
    

    function getRepair_0() {
        return this.repair;
    }
    

    function setRepair_1(repair) {
        this.repair = repair;
    }
    

    function getSpeed_0() {
        return this.speed;
    }
    

    function setSpeed_1(speed) {
        this.speed = speed;
    }
}


