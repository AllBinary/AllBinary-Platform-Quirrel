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
// package org.allbinary.logic.communication.log.config.type

::LogConfigTypeFactory <- class(::JObject) {
    static jclassname = "LogConfigTypeFactory";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogConfigTypeFactory"];
    NO_DESCRIPTION = null;
    OS = null;
    FACTORYERROR = null;

    function initFields_LogConfigTypeFactory() {
        this.NO_DESCRIPTION = "No Description";
        this.OS = ::LogConfigType().jinit_LogConfigType_2("Operating System", this.NO_DESCRIPTION);
        this.FACTORYERROR = ::LogConfigType().jinit_LogConfigType_2("Factory Error", this.NO_DESCRIPTION);
    }
    function staticGet_instance() {
        if (::LogConfigTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::LogConfigTypeFactory);
            if (!("LogConfigTypeFactory.instance" in ::jstatic)) {
                ::jstatic["LogConfigTypeFactory.instance"] <- null;
                ::jstatic["LogConfigTypeFactory.instance"] <- ::LogConfigTypeFactory().jinit_LogConfigTypeFactory_0();
            }
        }
        return ::jstatic["LogConfigTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LogConfigTypeFactory.jclinitstate[0] != 3) ::jclinit(::LogConfigTypeFactory);
        ::jstatic["LogConfigTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogConfigTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LogConfigTypeFactory.staticGet_instance();
    }
    

    function jinit_LogConfigTypeFactory_0() {
        if (::LogConfigTypeFactory.jclinitstate[0] != 3) ::jclinit(::LogConfigTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigTypeFactory();
        ::LogConfigTypes.staticGet_LOGGING().add_1(this.OS);
        ::LogConfigTypes.staticGet_LOGGING().add_1(this.FACTORYERROR);
        return this;
    }
}


