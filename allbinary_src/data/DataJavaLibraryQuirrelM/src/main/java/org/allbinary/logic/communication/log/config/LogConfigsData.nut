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
// package org.allbinary.logic.communication.log.config

::LogConfigsData <- class(::JObject) {
    static jclassname = "LogConfigsData";
    static jpackage = "org.allbinary.logic.communication.log.config";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogConfigsData"];
    NAME = null;

    function initFields_LogConfigsData() {
        this.NAME = "LOG_CONFIGS_NAME";
    }

    function jinit_LogConfigsData_0() {
        if (::LogConfigsData.jclinitstate[0] != 3) ::jclinit(::LogConfigsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigsData();
        return this;
    }
    function staticGet_instance() {
        if (::LogConfigsData.jclinitstate[0] != 3) {
            ::jclinit(::LogConfigsData);
            if (!("LogConfigsData.instance" in ::jstatic)) {
                ::jstatic["LogConfigsData.instance"] <- null;
                ::jstatic["LogConfigsData.instance"] <- ::LogConfigsData().jinit_LogConfigsData_0();
            }
        }
        return ::jstatic["LogConfigsData.instance"];
    }
    function staticSet_instance(value) {
        if (::LogConfigsData.jclinitstate[0] != 3) ::jclinit(::LogConfigsData);
        ::jstatic["LogConfigsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogConfigsData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LogConfigsData.staticGet_instance();
    }
}


