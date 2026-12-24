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
// package org.allbinary.game.ag.layer.pickup.health

::HealthResources <- class(::JObject) {
    static jclassname = "HealthResources";
    static jpackage = "org.allbinary.game.ag.layer.pickup.health";
    static jinterfaces = " ";
    static jclinitstate = [0, "HealthResources"];
    RESOURCE = null;

    function initFields_HealthResources() {
        this.RESOURCE = "health_drop_20_by_20.png";
    }
    function staticGet_SINGLETON() {
        if (::HealthResources.jclinitstate[0] != 3) {
            ::jclinit(::HealthResources);
            if (!("HealthResources.SINGLETON" in ::jstatic)) {
                ::jstatic["HealthResources.SINGLETON"] <- null;
                ::jstatic["HealthResources.SINGLETON"] <- ::HealthResources().jinit_HealthResources_0();
            }
        }
        return ::jstatic["HealthResources.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::HealthResources.jclinitstate[0] != 3) ::jclinit(::HealthResources);
        ::jstatic["HealthResources.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HealthResources, ["SINGLETON"]);
    }
    

    function jinit_HealthResources_0() {
        if (::HealthResources.jclinitstate[0] != 3) ::jclinit(::HealthResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HealthResources();
        return this;
    }
    

    function getInstance_0() {
        return ::HealthResources.staticGet_SINGLETON();
    }
}


