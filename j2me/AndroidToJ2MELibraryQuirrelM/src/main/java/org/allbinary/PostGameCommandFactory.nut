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
// package org.allbinary

::PostGameCommandFactory <- class(::JObject) {
    static jclassname = "PostGameCommandFactory";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "PostGameCommandFactory"];

    function initFields_PostGameCommandFactory() {
    }

    function jinit_PostGameCommandFactory_0() {
        if (::PostGameCommandFactory.jclinitstate[0] != 3) ::jclinit(::PostGameCommandFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PostGameCommandFactory();
        return this;
    }
    function staticGet_instance() {
        if (::PostGameCommandFactory.jclinitstate[0] != 3) {
            ::jclinit(::PostGameCommandFactory);
            if (!("PostGameCommandFactory.instance" in ::jstatic)) {
                ::jstatic["PostGameCommandFactory.instance"] <- null;
                ::jstatic["PostGameCommandFactory.instance"] <- ::PostGameCommandFactory().jinit_PostGameCommandFactory_0();
            }
        }
        return ::jstatic["PostGameCommandFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PostGameCommandFactory.jclinitstate[0] != 3) ::jclinit(::PostGameCommandFactory);
        ::jstatic["PostGameCommandFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PostGameCommandFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PostGameCommandFactory.staticGet_instance();
    }
    

    function addCommands_1(canvas) {
        local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        if (!operatingSystemInterface.isOverScan_0()) {
            canvas.addCommand_1(gameCommandsFactory.TOGGLE_KEYBOARD);
        }
        ::MultiPlayerGameFeatureFactory.getInstance_0().addCommands_1(canvas);
    }
}


