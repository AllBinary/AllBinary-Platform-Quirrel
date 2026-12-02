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
// package org.allbinary.emulator

::InitEmulatorFactory <- class(::JObject) {
    static jclassname = "InitEmulatorFactory";
    static jpackage = "org.allbinary.emulator";
    static jinterfaces = " ";
    initEmulator = false;

    function initFields_InitEmulatorFactory() {
        this.initEmulator = false;
    }

    function jinit_InitEmulatorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitEmulatorFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("InitEmulatorFactory.instance" in ::jstatic)) {
            ::jstatic["InitEmulatorFactory.instance"] <- null;
            ::jstatic["InitEmulatorFactory.instance"] <- ::InitEmulatorFactory().jinit_InitEmulatorFactory_0();
        }
        return ::jstatic["InitEmulatorFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["InitEmulatorFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::InitEmulatorFactory.staticGet_instance();
    }
    

    function setInitEmulator_1(initEmulator) {
        this.initEmulator = initEmulator;
    }
    

    function isInitEmulator_0() {
        return this.initEmulator;
    }
}


