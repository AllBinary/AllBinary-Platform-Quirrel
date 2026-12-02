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

::TouchButtonDownResource <- class(::TouchButtonResource) {
    static jclassname = "TouchButtonDownResource";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchButtonDownResource() {
    }
    function staticGet_instance() {
        if (!("TouchButtonDownResource.instance" in ::jstatic)) {
            ::jstatic["TouchButtonDownResource.instance"] <- null;
            ::jstatic["TouchButtonDownResource.instance"] <- ::TouchButtonDownResource().jinit_TouchButtonDownResource_0();
        }
        return ::jstatic["TouchButtonDownResource.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TouchButtonDownResource.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TouchButtonDownResource.staticGet_instance();
    }
    

    function jinit_TouchButtonDownResource_0() {
        ::TouchButtonResource.jinit_TouchButtonResource_2.call(this, "/touch_button_down_arrow_64_by_64.png", "/touch_button_down_arrow_hint_64_by_64.png");
        this.initFields_TouchButtonDownResource();
        return this;
    }
}


