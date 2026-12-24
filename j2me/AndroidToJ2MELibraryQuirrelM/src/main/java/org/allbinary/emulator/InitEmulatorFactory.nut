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
    static jclinitstate = [0, "InitEmulatorFactory"];
    initEmulator = false;

    function initFields_InitEmulatorFactory() {
        this.initEmulator = false;
    }

    function jinit_InitEmulatorFactory_0() {
        if (::InitEmulatorFactory.jclinitstate[0] != 3) ::jclinit(::InitEmulatorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitEmulatorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::InitEmulatorFactory.jclinitstate[0] != 3) {
            ::jclinit(::InitEmulatorFactory);
            if (!("InitEmulatorFactory.instance" in ::jstatic)) {
                ::jstatic["InitEmulatorFactory.instance"] <- null;
                ::jstatic["InitEmulatorFactory.instance"] <- ::InitEmulatorFactory().jinit_InitEmulatorFactory_0();
            }
        }
        return ::jstatic["InitEmulatorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InitEmulatorFactory.jclinitstate[0] != 3) ::jclinit(::InitEmulatorFactory);
        ::jstatic["InitEmulatorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InitEmulatorFactory, ["instance"]);
    }
    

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


