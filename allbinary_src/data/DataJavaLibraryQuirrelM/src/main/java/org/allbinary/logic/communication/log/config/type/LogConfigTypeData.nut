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
// package org.allbinary.logic.communication.log.config.type

::LogConfigTypeData <- class(::JObject) {
    static jclassname = "LogConfigTypeData";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    NAME = null;
    DESCRIPTION = null;

    function initFields_LogConfigTypeData() {
        this.NAME = "LOG_CONFIG_TYPE_NAME";
        this.DESCRIPTION = "LOG_CONFIG_TYPE_DESCRIPTION";
    }
    function staticGet_instance() {
        if (!("LogConfigTypeData.instance" in ::jstatic)) {
            ::jstatic["LogConfigTypeData.instance"] <- null;
            ::jstatic["LogConfigTypeData.instance"] <- ::LogConfigTypeData().jinit_LogConfigTypeData_0();
        }
        return ::jstatic["LogConfigTypeData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LogConfigTypeData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LogConfigTypeData.staticGet_instance();
    }
    

    function jinit_LogConfigTypeData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigTypeData();
        return this;
    }
}


