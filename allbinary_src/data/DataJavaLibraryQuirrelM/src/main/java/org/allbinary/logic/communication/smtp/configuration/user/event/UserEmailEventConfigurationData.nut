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
// package org.allbinary.logic.communication.smtp.configuration.user.event

::UserEmailEventConfigurationData <- class(::JObject) {
    static jclassname = "UserEmailEventConfigurationData";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " ";

    function initFields_UserEmailEventConfigurationData() {
    }
    function staticGet_NAME() {
        if (!("UserEmailEventConfigurationData.NAME" in ::jstatic)) {
            ::jstatic["UserEmailEventConfigurationData.NAME"] <- null;
            ::jstatic["UserEmailEventConfigurationData.NAME"] <- "EMAIL_EVENT_CONFIGURATION_NAME";
        }
        return ::jstatic["UserEmailEventConfigurationData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["UserEmailEventConfigurationData.NAME"] <- value;
        return value;
    };
    function staticGet_LISTENER_CLASSPATH() {
        if (!("UserEmailEventConfigurationData.LISTENER_CLASSPATH" in ::jstatic)) {
            ::jstatic["UserEmailEventConfigurationData.LISTENER_CLASSPATH"] <- null;
            ::jstatic["UserEmailEventConfigurationData.LISTENER_CLASSPATH"] <- "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH";
        }
        return ::jstatic["UserEmailEventConfigurationData.LISTENER_CLASSPATH"];
    }
    function staticSet_LISTENER_CLASSPATH(value) {
        ::jstatic["UserEmailEventConfigurationData.LISTENER_CLASSPATH"] <- value;
        return value;
    };
    

    function jinit_UserEmailEventConfigurationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventConfigurationData();
        return this;
    }
}


