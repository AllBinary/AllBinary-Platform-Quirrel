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

::TouchButtonReverseResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonReverseResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonReverseResource"];

    function initFields_TouchButtonReverseResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonReverseResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonReverseResource);
            if (!("TouchButtonReverseResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonReverseResource.instance"] <- null;
                ::jstatic["TouchButtonReverseResource.instance"] <- ::TouchButtonReverseResource().jinit_TouchButtonReverseResource_0();
            }
        }
        return ::jstatic["TouchButtonReverseResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonReverseResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonReverseResource);
        ::jstatic["TouchButtonReverseResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonReverseResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonReverseResource.staticGet_instance();
    }
    

    function jinit_TouchButtonReverseResource_0() {
        if (::TouchButtonReverseResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonReverseResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_reverse_64_by_64.png", "/touch_button_reverse_hint_64_by_64.png");
        this.initFields_TouchButtonReverseResource();
        return this;
    }
}


