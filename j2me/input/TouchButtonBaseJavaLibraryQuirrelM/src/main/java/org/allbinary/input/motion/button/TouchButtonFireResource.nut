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
// package org.allbinary.input.motion.button

::TouchButtonFireResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonFireResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonFireResource"];

    function initFields_TouchButtonFireResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonFireResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonFireResource);
            if (!("TouchButtonFireResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonFireResource.instance"] <- null;
                ::jstatic["TouchButtonFireResource.instance"] <- ::TouchButtonFireResource().jinit_TouchButtonFireResource_0();
            }
        }
        return ::jstatic["TouchButtonFireResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonFireResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonFireResource);
        ::jstatic["TouchButtonFireResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonFireResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonFireResource.staticGet_instance();
    }
    

    function jinit_TouchButtonFireResource_0() {
        if (::TouchButtonFireResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonFireResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_fire_64_by_64.png", "/touch_button_fire_hint_64_by_64.png");
        this.initFields_TouchButtonFireResource();
        return this;
    }
}


