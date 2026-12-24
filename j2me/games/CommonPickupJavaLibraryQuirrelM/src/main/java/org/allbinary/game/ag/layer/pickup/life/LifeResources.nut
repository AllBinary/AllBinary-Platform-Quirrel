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
    static jclinitstate = [0, "LifeResources"];
    RESOURCE = null;

    function initFields_LifeResources() {
        this.RESOURCE = "life_drop_20_by_20.png";
    }
    function staticGet_SINGLETON() {
        if (::LifeResources.jclinitstate[0] != 3) {
            ::jclinit(::LifeResources);
            if (!("LifeResources.SINGLETON" in ::jstatic)) {
                ::jstatic["LifeResources.SINGLETON"] <- null;
                ::jstatic["LifeResources.SINGLETON"] <- ::LifeResources().jinit_LifeResources_0();
            }
        }
        return ::jstatic["LifeResources.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::LifeResources.jclinitstate[0] != 3) ::jclinit(::LifeResources);
        ::jstatic["LifeResources.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LifeResources, ["SINGLETON"]);
    }
    

    function jinit_LifeResources_0() {
        if (::LifeResources.jclinitstate[0] != 3) ::jclinit(::LifeResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LifeResources();
        return this;
    }
    

    function getInstance_0() {
        return ::LifeResources.staticGet_SINGLETON();
    }
}


