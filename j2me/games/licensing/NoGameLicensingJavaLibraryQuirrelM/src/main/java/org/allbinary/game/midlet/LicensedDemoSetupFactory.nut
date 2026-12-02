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
// package org.allbinary.game.midlet

::LicensedDemoSetupFactory <- class(::JObject) {
    static jclassname = "LicensedDemoSetupFactory";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";

    function initFields_LicensedDemoSetupFactory() {
    }

    function jinit_LicensedDemoSetupFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicensedDemoSetupFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::DemoSetup().jinit_DemoSetup_0();
    }
}


