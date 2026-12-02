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

::NoButtonsTouchInputFactory <- class(::JObject) {
    static jclassname = "NoButtonsTouchInputFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_NoButtonsTouchInputFactory() {
    }

    function jinit_NoButtonsTouchInputFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoButtonsTouchInputFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("NoButtonsTouchInputFactory.instance" in ::jstatic)) {
            ::jstatic["NoButtonsTouchInputFactory.instance"] <- null;
            ::jstatic["NoButtonsTouchInputFactory.instance"] <- ::BaseTouchInput().jinit_BaseTouchInput_0();
        }
        return ::jstatic["NoButtonsTouchInputFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NoButtonsTouchInputFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NoButtonsTouchInputFactory.staticGet_instance();
    }
}


