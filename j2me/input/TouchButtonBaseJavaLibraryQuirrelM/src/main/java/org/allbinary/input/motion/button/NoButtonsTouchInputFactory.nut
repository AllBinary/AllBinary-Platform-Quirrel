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
    static jclinitstate = [0, "NoButtonsTouchInputFactory"];

    function initFields_NoButtonsTouchInputFactory() {
    }

    function jinit_NoButtonsTouchInputFactory_0() {
        if (::NoButtonsTouchInputFactory.jclinitstate[0] != 3) ::jclinit(::NoButtonsTouchInputFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NoButtonsTouchInputFactory();
        return this;
    }
    function staticGet_instance() {
        if (::NoButtonsTouchInputFactory.jclinitstate[0] != 3) {
            ::jclinit(::NoButtonsTouchInputFactory);
            if (!("NoButtonsTouchInputFactory.instance" in ::jstatic)) {
                ::jstatic["NoButtonsTouchInputFactory.instance"] <- null;
                ::jstatic["NoButtonsTouchInputFactory.instance"] <- ::BaseTouchInput().jinit_BaseTouchInput_0();
            }
        }
        return ::jstatic["NoButtonsTouchInputFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NoButtonsTouchInputFactory.jclinitstate[0] != 3) ::jclinit(::NoButtonsTouchInputFactory);
        ::jstatic["NoButtonsTouchInputFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoButtonsTouchInputFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoButtonsTouchInputFactory.staticGet_instance();
    }
}


