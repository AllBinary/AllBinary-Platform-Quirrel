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

::TouchButtonTurnRightResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonTurnRightResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonTurnRightResource"];

    function initFields_TouchButtonTurnRightResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonTurnRightResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonTurnRightResource);
            if (!("TouchButtonTurnRightResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonTurnRightResource.instance"] <- null;
                ::jstatic["TouchButtonTurnRightResource.instance"] <- ::TouchButtonTurnRightResource().jinit_TouchButtonTurnRightResource_0();
            }
        }
        return ::jstatic["TouchButtonTurnRightResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonTurnRightResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonTurnRightResource);
        ::jstatic["TouchButtonTurnRightResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonTurnRightResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonTurnRightResource.staticGet_instance();
    }
    

    function jinit_TouchButtonTurnRightResource_0() {
        if (::TouchButtonTurnRightResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonTurnRightResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_turn_right_arrow_64_by_64.png", "/touch_button_turn_right_arrow_hint_64_by_64.png");
        this.initFields_TouchButtonTurnRightResource();
        return this;
    }
}


