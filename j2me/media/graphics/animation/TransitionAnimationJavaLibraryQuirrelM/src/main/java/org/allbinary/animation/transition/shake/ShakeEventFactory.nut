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
// package org.allbinary.animation.transition.shake

::ShakeEventFactory <- class(::JObject) {
    static jclassname = "ShakeEventFactory";
    static jpackage = "org.allbinary.animation.transition.shake";
    static jinterfaces = " ";
    MICRO = null;
    SMALL = null;
    MEDIUM = null;
    LARGE = null;

    function initFields_ShakeEventFactory() {
        this.MICRO = ::ShakeEvent().jinit_ShakeEvent_0();
        this.SMALL = ::ShakeEvent().jinit_ShakeEvent_0();
        this.MEDIUM = ::ShakeEvent().jinit_ShakeEvent_0();
        this.LARGE = ::ShakeEvent().jinit_ShakeEvent_0();
    }

    function jinit_ShakeEventFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShakeEventFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("ShakeEventFactory.instance" in ::jstatic)) {
            ::jstatic["ShakeEventFactory.instance"] <- null;
            ::jstatic["ShakeEventFactory.instance"] <- ::ShakeEventFactory().jinit_ShakeEventFactory_0();
        }
        return ::jstatic["ShakeEventFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ShakeEventFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ShakeEventFactory.staticGet_instance();
    }
    

    function init_0() {
    }
}


