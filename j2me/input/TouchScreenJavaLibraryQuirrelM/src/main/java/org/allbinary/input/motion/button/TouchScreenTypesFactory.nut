/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::TouchScreenTypesFactory <- class(::JObject) {
    static jclassname = "TouchScreenTypesFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    FINGER = null;
    NOTOUCH = null;
    STYLUS = null;
    UNDEFINED = null;

    function initFields_TouchScreenTypesFactory() {
        this.FINGER = ::TouchScreenType().jinit_TouchScreenType_1("Finger");
        this.NOTOUCH = ::TouchScreenType().jinit_TouchScreenType_1("No Touch");
        this.STYLUS = ::TouchScreenType().jinit_TouchScreenType_1("Stylus");
        this.UNDEFINED = ::TouchScreenType().jinit_TouchScreenType_1("Undefined");
    }

    function jinit_TouchScreenTypesFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchScreenTypesFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("TouchScreenTypesFactory.instance" in ::jstatic)) {
            ::jstatic["TouchScreenTypesFactory.instance"] <- null;
            ::jstatic["TouchScreenTypesFactory.instance"] <- ::TouchScreenTypesFactory().jinit_TouchScreenTypesFactory_0();
        }
        return ::jstatic["TouchScreenTypesFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TouchScreenTypesFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TouchScreenTypesFactory.staticGet_instance();
    }
}


