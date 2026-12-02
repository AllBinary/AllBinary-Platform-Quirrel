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

::TouchButtonUpResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonUpResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchButtonUpResource() {
    }
    function staticGet_instance() {
        if (!("TouchButtonUpResource.instance" in ::jstatic)) {
            ::jstatic["TouchButtonUpResource.instance"] <- null;
            ::jstatic["TouchButtonUpResource.instance"] <- ::TouchButtonUpResource().jinit_TouchButtonUpResource_0();
        }
        return ::jstatic["TouchButtonUpResource.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TouchButtonUpResource.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TouchButtonUpResource.staticGet_instance();
    }
    

    function jinit_TouchButtonUpResource_0() {
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_up_arrow_64_by_64.png", "/touch_button_up_arrow_hint_64_by_64.png");
        this.initFields_TouchButtonUpResource();
        return this;
    }
}


