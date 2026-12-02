/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.ag.layer.pickup.life

::LifeResources <- class(::JObject) {
    static jclassname = "LifeResources";
    static jpackage = "org.allbinary.game.ag.layer.pickup.life";
    static jinterfaces = " ";
    RESOURCE = null;

    function initFields_LifeResources() {
        this.RESOURCE = "life_drop_20_by_20.png";
    }
    function staticGet_SINGLETON() {
        if (!("LifeResources.SINGLETON" in ::jstatic)) {
            ::jstatic["LifeResources.SINGLETON"] <- null;
            ::jstatic["LifeResources.SINGLETON"] <- ::LifeResources().jinit_LifeResources_0();
        }
        return ::jstatic["LifeResources.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["LifeResources.SINGLETON"] <- value;
        return value;
    };
    

    function jinit_LifeResources_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LifeResources();
        return this;
    }
    

    function getInstance_0() {
        return ::LifeResources.staticGet_SINGLETON();
    }
}


