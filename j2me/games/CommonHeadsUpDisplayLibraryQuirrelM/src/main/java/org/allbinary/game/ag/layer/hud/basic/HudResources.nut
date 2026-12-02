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
// package org.allbinary.game.ag.layer.hud.basic

::HudResources <- class(::JObject) {
    static jclassname = "HudResources";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic";
    static jinterfaces = " ";
    RESOURCE_LIFE = null;
    RESOURCE_HEALTH = null;

    function initFields_HudResources() {
        this.RESOURCE_LIFE = "/hud_life_10_by_10.png";
        this.RESOURCE_HEALTH = "/hud_health_10_by_10.png";
    }
    function staticGet_instance() {
        if (!("HudResources.instance" in ::jstatic)) {
            ::jstatic["HudResources.instance"] <- null;
            ::jstatic["HudResources.instance"] <- ::HudResources().jinit_HudResources_0();
        }
        return ::jstatic["HudResources.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["HudResources.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::HudResources.staticGet_instance();
    }
    

    function jinit_HudResources_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HudResources();
        return this;
    }
}


