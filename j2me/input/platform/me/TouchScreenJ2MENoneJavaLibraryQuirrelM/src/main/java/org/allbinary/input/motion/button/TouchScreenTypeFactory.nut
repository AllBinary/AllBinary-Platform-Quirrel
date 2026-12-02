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

::TouchScreenTypeFactory <- class(::JObject) {
    static jclassname = "TouchScreenTypeFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchScreenTypeFactory() {
    }
    function staticGet_instance() {
        if (!("TouchScreenTypeFactory.instance" in ::jstatic)) {
            ::jstatic["TouchScreenTypeFactory.instance"] <- null;
            ::jstatic["TouchScreenTypeFactory.instance"] <- ::TouchScreenTypeFactory().jinit_TouchScreenTypeFactory_0();
        }
        return ::jstatic["TouchScreenTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TouchScreenTypeFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TouchScreenTypeFactory.staticGet_instance();
    }
    

    function jinit_TouchScreenTypeFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchScreenTypeFactory();
        local touchScreenFactory = ::TouchScreenFactory.getInstance_0();
        touchScreenFactory.setTouch_1(false);
        return this;
    }
}


