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

::TouchButtonTurnLeftResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonTurnLeftResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonTurnLeftResource"];

    function initFields_TouchButtonTurnLeftResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonTurnLeftResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonTurnLeftResource);
            if (!("TouchButtonTurnLeftResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonTurnLeftResource.instance"] <- null;
                ::jstatic["TouchButtonTurnLeftResource.instance"] <- ::TouchButtonTurnLeftResource().jinit_TouchButtonTurnLeftResource_0();
            }
        }
        return ::jstatic["TouchButtonTurnLeftResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonTurnLeftResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonTurnLeftResource);
        ::jstatic["TouchButtonTurnLeftResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonTurnLeftResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonTurnLeftResource.staticGet_instance();
    }
    

    function jinit_TouchButtonTurnLeftResource_0() {
        if (::TouchButtonTurnLeftResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonTurnLeftResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_turn_left_arrow_64_by_64.png", "/touch_button_turn_left_arrow_hint_64_by_64.png");
        this.initFields_TouchButtonTurnLeftResource();
        return this;
    }
}


