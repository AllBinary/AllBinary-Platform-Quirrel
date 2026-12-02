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

::UserEmailEventsConfigurationData <- class(::JObject) {
    static jclassname = "UserEmailEventsConfigurationData";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " ";

    function initFields_UserEmailEventsConfigurationData() {
    }
    function staticGet_NAME() {
        if (!("UserEmailEventsConfigurationData.NAME" in ::jstatic)) {
            ::jstatic["UserEmailEventsConfigurationData.NAME"] <- null;
            ::jstatic["UserEmailEventsConfigurationData.NAME"] <- "EMAIL_EVENTS_CONFIGURATION_NAME";
        }
        return ::jstatic["UserEmailEventsConfigurationData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["UserEmailEventsConfigurationData.NAME"] <- value;
        return value;
    };
    

    function jinit_UserEmailEventsConfigurationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventsConfigurationData();
        return this;
    }
}


