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
// package org.allbinary.logic.communication.smtp.configuration.server

::EmailServerConfigurationData <- class(::JObject) {
    static jclassname = "EmailServerConfigurationData";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.server";
    static jinterfaces = " ";

    function initFields_EmailServerConfigurationData() {
    }
    function staticGet_NAME() {
        if (!("EmailServerConfigurationData.NAME" in ::jstatic)) {
            ::jstatic["EmailServerConfigurationData.NAME"] <- null;
            ::jstatic["EmailServerConfigurationData.NAME"] <- "EMAIL_SERVER_CONFIGURATION_NAME";
        }
        return ::jstatic["EmailServerConfigurationData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["EmailServerConfigurationData.NAME"] <- value;
        return value;
    };
    function staticGet_SERVER() {
        if (!("EmailServerConfigurationData.SERVER" in ::jstatic)) {
            ::jstatic["EmailServerConfigurationData.SERVER"] <- null;
            ::jstatic["EmailServerConfigurationData.SERVER"] <- "EMAIL_SERVER_CONFIGURATION_SERVER";
        }
        return ::jstatic["EmailServerConfigurationData.SERVER"];
    }
    function staticSet_SERVER(value) {
        ::jstatic["EmailServerConfigurationData.SERVER"] <- value;
        return value;
    };
    function staticGet_ACCOUNT() {
        if (!("EmailServerConfigurationData.ACCOUNT" in ::jstatic)) {
            ::jstatic["EmailServerConfigurationData.ACCOUNT"] <- null;
            ::jstatic["EmailServerConfigurationData.ACCOUNT"] <- "EMAIL_SERVER_CONFIGURATION_ACCOUNT";
        }
        return ::jstatic["EmailServerConfigurationData.ACCOUNT"];
    }
    function staticSet_ACCOUNT(value) {
        ::jstatic["EmailServerConfigurationData.ACCOUNT"] <- value;
        return value;
    };
    function staticGet_PASSWORD() {
        if (!("EmailServerConfigurationData.PASSWORD" in ::jstatic)) {
            ::jstatic["EmailServerConfigurationData.PASSWORD"] <- null;
            ::jstatic["EmailServerConfigurationData.PASSWORD"] <- "EMAIL_SERVER_CONFIGURATION_PASSWORD";
        }
        return ::jstatic["EmailServerConfigurationData.PASSWORD"];
    }
    function staticSet_PASSWORD(value) {
        ::jstatic["EmailServerConfigurationData.PASSWORD"] <- value;
        return value;
    };
    

    function jinit_EmailServerConfigurationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfigurationData();
        return this;
    }
}


