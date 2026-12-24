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

::TouchButtonStartResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonStartResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonStartResource"];

    function initFields_TouchButtonStartResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonStartResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonStartResource);
            if (!("TouchButtonStartResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonStartResource.instance"] <- null;
                ::jstatic["TouchButtonStartResource.instance"] <- ::TouchButtonStartResource().jinit_TouchButtonStartResource_0();
            }
        }
        return ::jstatic["TouchButtonStartResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonStartResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonStartResource);
        ::jstatic["TouchButtonStartResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonStartResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonStartResource.staticGet_instance();
    }
    

    function jinit_TouchButtonStartResource_0() {
        if (::TouchButtonStartResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonStartResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_start_64_by_64.png", "/touch_button_start_hint_64_by_64.png");
        this.initFields_TouchButtonStartResource();
        return this;
    }
}


