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

::TouchButtonStrafeLeftResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonStrafeLeftResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonStrafeLeftResource"];

    function initFields_TouchButtonStrafeLeftResource() {
    }
    function staticGet_instance() {
        if (::TouchButtonStrafeLeftResource.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonStrafeLeftResource);
            if (!("TouchButtonStrafeLeftResource.instance" in ::jstatic)) {
                ::jstatic["TouchButtonStrafeLeftResource.instance"] <- null;
                ::jstatic["TouchButtonStrafeLeftResource.instance"] <- ::TouchButtonStrafeLeftResource().jinit_TouchButtonStrafeLeftResource_0();
            }
        }
        return ::jstatic["TouchButtonStrafeLeftResource.instance"];
    }
    function staticSet_instance(value) {
        if (::TouchButtonStrafeLeftResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonStrafeLeftResource);
        ::jstatic["TouchButtonStrafeLeftResource.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonStrafeLeftResource, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonStrafeLeftResource.staticGet_instance();
    }
    

    function jinit_TouchButtonStrafeLeftResource_0() {
        if (::TouchButtonStrafeLeftResource.jclinitstate[0] != 3) ::jclinit(::TouchButtonStrafeLeftResource);
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_strafe_left_arrow_64_by_64.png", "/touch_button_strafe_left_arrow_hint_64_by_64.png");
        this.initFields_TouchButtonStrafeLeftResource();
        return this;
    }
}


