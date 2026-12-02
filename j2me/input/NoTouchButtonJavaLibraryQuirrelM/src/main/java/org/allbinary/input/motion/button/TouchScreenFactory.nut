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

::TouchScreenFactory <- class(::JObject) {
    static jclassname = "TouchScreenFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    multiTouch = false;
    touch = false;
    touchScreenType = null;

    function initFields_TouchScreenFactory() {
        this.multiTouch = false;
        this.touch = false;
        this.touchScreenType = ::TouchScreenTypesFactory.getInstance_0().NOTOUCH;
    }
    function staticGet_SINGLETON() {
        if (!("TouchScreenFactory.SINGLETON" in ::jstatic)) {
            ::jstatic["TouchScreenFactory.SINGLETON"] <- null;
            ::jstatic["TouchScreenFactory.SINGLETON"] <- ::TouchScreenFactory().jinit_TouchScreenFactory_0();
        }
        return ::jstatic["TouchScreenFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["TouchScreenFactory.SINGLETON"] <- value;
        return value;
    };
    

    function jinit_TouchScreenFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchScreenFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::TouchScreenFactory.staticGet_SINGLETON();
    }
    

    function isMultiTouch_0() {
        return this.multiTouch;
    }
    

    function setTouch_1(touch) {
    }
    

    function isTouch_0() {
        return this.touch;
    }
    

    function getTouchScreenType_0() {
        return this.touchScreenType;
    }
}


