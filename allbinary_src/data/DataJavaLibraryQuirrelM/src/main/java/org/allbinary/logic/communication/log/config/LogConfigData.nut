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

::LogConfigData <- class(::JObject) {
    static jclassname = "LogConfigData";
    static jpackage = "org.allbinary.logic.communication.log.config";
    static jinterfaces = " ";
    NAME = null;
    DESCRIPTION = null;
    FILE = null;

    function initFields_LogConfigData() {
        this.NAME = "LOG_CONFIG_NAME";
        this.DESCRIPTION = "LOG_CONFIG_DESCRIPTION";
        this.FILE = "LOG_CONFIG_FILE";
    }
    function staticGet_instance() {
        if (!("LogConfigData.instance" in ::jstatic)) {
            ::jstatic["LogConfigData.instance"] <- null;
            ::jstatic["LogConfigData.instance"] <- ::LogConfigData().jinit_LogConfigData_0();
        }
        return ::jstatic["LogConfigData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LogConfigData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LogConfigData.staticGet_instance();
    }
    

    function jinit_LogConfigData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigData();
        return this;
    }
}


