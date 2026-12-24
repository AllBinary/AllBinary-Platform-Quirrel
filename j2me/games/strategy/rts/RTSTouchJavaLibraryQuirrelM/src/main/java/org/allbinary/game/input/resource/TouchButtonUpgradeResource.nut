/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.game.input.resource

::TouchButtonUpgradeResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonUpgradeResource";
    static jpackage = "org.allbinary.game.input.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonUpgradeResource"];

    function initFields_TouchButtonUpgradeResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonUpgradeResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonUpgradeResource);
            if (!("TouchButtonUpgradeResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonUpgradeResource.instance"] <- null;
                ::jstatic["TouchButtonUpgradeResource.instance"] <- ::TouchButtonUpgradeResource().jinit_TouchButtonUpgradeResource_0();
            }
        }
        return ::jstatic["TouchButtonUpgradeResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonUpgradeResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonUpgradeResource);
        ::jstatic["TouchButtonUpgradeResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonUpgradeResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonUpgradeResource.staticGet_instance();
    }
    

    function jinit_TouchButtonUpgradeResource_0() {
        if (::TouchButtonUpgradeResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonUpgradeResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png");
        this.initFields_TouchButtonUpgradeResource();
        return this;
    }
}


