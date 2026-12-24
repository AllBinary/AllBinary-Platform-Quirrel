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

::TouchButtonStrafeRightResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonStrafeRightResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonStrafeRightResource"];

    function initFields_TouchButtonStrafeRightResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonStrafeRightResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonStrafeRightResource);
            if (!("TouchButtonStrafeRightResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonStrafeRightResource.instance"] <- null;
                ::jstatic["TouchButtonStrafeRightResource.instance"] <- ::TouchButtonStrafeRightResource().jinit_TouchButtonStrafeRightResource_0();
            }
        }
        return ::jstatic["TouchButtonStrafeRightResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonStrafeRightResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonStrafeRightResource);
        ::jstatic["TouchButtonStrafeRightResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonStrafeRightResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonStrafeRightResource.staticGet_instance();
    }
    

    function jinit_TouchButtonStrafeRightResource_0() {
        if (::TouchButtonStrafeRightResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonStrafeRightResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_strafe_right_arrow_64_by_64.png", "/touch_button_strafe_right_arrow_hint_64_by_64.png");
        this.initFields_TouchButtonStrafeRightResource();
        return this;
    }
}


