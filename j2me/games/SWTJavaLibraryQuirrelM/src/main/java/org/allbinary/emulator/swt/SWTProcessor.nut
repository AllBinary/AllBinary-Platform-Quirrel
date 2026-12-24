/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.emulator.swt

::SWTProcessor <- class(::JObject) {
    static jclassname = "SWTProcessor";
    static jpackage = "org.allbinary.emulator.swt";
    static jinterfaces = " ";
    static jclinitstate = [0, "SWTProcessor"];
    runnable = null;

    function initFields_SWTProcessor() {
        this.runnable = ::NullRunnable.getInstance_0();
    }
    function staticGet_instance() {
        if (::SWTProcessor.jclinitstate[0] != 3) {
            ::jclinit(::SWTProcessor);
            if (!("SWTProcessor.instance" in ::jstatic)) {
                ::jstatic["SWTProcessor.instance"] <- null;
                ::jstatic["SWTProcessor.instance"] <- ::SWTProcessor().jinit_SWTProcessor_0();
            }
        }
        return ::jstatic["SWTProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::SWTProcessor.jclinitstate[0] != 3) ::jclinit(::SWTProcessor);
        ::jstatic["SWTProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SWTProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SWTProcessor.staticGet_instance();
    }
    

    function jinit_SWTProcessor_0() {
        if (::SWTProcessor.jclinitstate[0] != 3) ::jclinit(::SWTProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SWTProcessor();
        return this;
    }
    

    function process_1(display) {
        display.sleep_0();
    }
}


