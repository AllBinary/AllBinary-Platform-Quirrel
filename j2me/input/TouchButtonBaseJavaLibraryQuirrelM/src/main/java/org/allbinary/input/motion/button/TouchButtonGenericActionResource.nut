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

::TouchButtonGenericActionResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonGenericActionResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonGenericActionResource"];

    function initFields_TouchButtonGenericActionResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonGenericActionResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonGenericActionResource);
            if (!("TouchButtonGenericActionResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonGenericActionResource.instance"] <- null;
                ::jstatic["TouchButtonGenericActionResource.instance"] <- ::TouchButtonGenericActionResource().jinit_TouchButtonGenericActionResource_0();
            }
        }
        return ::jstatic["TouchButtonGenericActionResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonGenericActionResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonGenericActionResource);
        ::jstatic["TouchButtonGenericActionResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonGenericActionResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonGenericActionResource.staticGet_instance();
    }
    

    function jinit_TouchButtonGenericActionResource_0() {
        if (::TouchButtonGenericActionResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonGenericActionResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_generic_action_64_by_64.png", "/touch_button_generic_action_hint_64_by_64.png");
        this.initFields_TouchButtonGenericActionResource();
        return this;
    }
}


