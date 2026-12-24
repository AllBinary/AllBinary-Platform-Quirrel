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

::TouchButtonDowngradeResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonDowngradeResource";
    static jpackage = "org.allbinary.game.input.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonDowngradeResource"];

    function initFields_TouchButtonDowngradeResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonDowngradeResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonDowngradeResource);
            if (!("TouchButtonDowngradeResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonDowngradeResource.instance"] <- null;
                ::jstatic["TouchButtonDowngradeResource.instance"] <- ::TouchButtonDowngradeResource().jinit_TouchButtonDowngradeResource_0();
            }
        }
        return ::jstatic["TouchButtonDowngradeResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonDowngradeResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonDowngradeResource);
        ::jstatic["TouchButtonDowngradeResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonDowngradeResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonDowngradeResource.staticGet_instance();
    }
    

    function jinit_TouchButtonDowngradeResource_0() {
        if (::TouchButtonDowngradeResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonDowngradeResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png");
        this.initFields_TouchButtonDowngradeResource();
        return this;
    }
}


