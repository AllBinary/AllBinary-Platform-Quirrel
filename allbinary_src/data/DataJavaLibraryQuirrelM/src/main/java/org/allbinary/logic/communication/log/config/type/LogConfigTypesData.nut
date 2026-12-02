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

::LogConfigTypesData <- class(::JObject) {
    static jclassname = "LogConfigTypesData";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    NAME = null;
    DESCRIPTION = null;

    function initFields_LogConfigTypesData() {
        this.NAME = "LOG_CONFIG_TYPES_NAME";
        this.DESCRIPTION = "LOG_CONFIG_TYPES_DESCRIPTION";
    }

    function jinit_LogConfigTypesData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigTypesData();
        return this;
    }
    function staticGet_instance() {
        if (!("LogConfigTypesData.instance" in ::jstatic)) {
            ::jstatic["LogConfigTypesData.instance"] <- null;
            ::jstatic["LogConfigTypesData.instance"] <- ::LogConfigTypesData().jinit_LogConfigTypesData_0();
        }
        return ::jstatic["LogConfigTypesData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LogConfigTypesData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LogConfigTypesData.staticGet_instance();
    }
}


