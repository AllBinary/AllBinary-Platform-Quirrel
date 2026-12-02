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
// package org.allbinary.logic.communication.smtp.configuration.user

::UserEmailConfigurationData <- class(::JObject) {
    static jclassname = "UserEmailConfigurationData";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user";
    static jinterfaces = " ";

    function initFields_UserEmailConfigurationData() {
    }
    function staticGet_NAME() {
        if (!("UserEmailConfigurationData.NAME" in ::jstatic)) {
            ::jstatic["UserEmailConfigurationData.NAME"] <- null;
            ::jstatic["UserEmailConfigurationData.NAME"] <- "USER_EMAIL_CONFIGURATION_NAME";
        }
        return ::jstatic["UserEmailConfigurationData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["UserEmailConfigurationData.NAME"] <- value;
        return value;
    };
    

    function jinit_UserEmailConfigurationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailConfigurationData();
        return this;
    }
}


