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

::TouchButtonBlankResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonBlankResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonBlankResource"];

    function initFields_TouchButtonBlankResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonBlankResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonBlankResource);
            if (!("TouchButtonBlankResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonBlankResource.instance"] <- null;
                ::jstatic["TouchButtonBlankResource.instance"] <- ::TouchButtonBlankResource().jinit_TouchButtonBlankResource_0();
            }
        }
        return ::jstatic["TouchButtonBlankResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonBlankResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonBlankResource);
        ::jstatic["TouchButtonBlankResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonBlankResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonBlankResource.staticGet_instance();
    }
    

    function jinit_TouchButtonBlankResource_0() {
        if (::TouchButtonBlankResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonBlankResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_64_by_64.png", "/touch_button_hint_64_by_64.png");
        this.initFields_TouchButtonBlankResource();
        return this;
    }
}


