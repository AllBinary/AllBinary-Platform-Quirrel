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
// package org.allbinary.logic.communication.ftp.configuration

::FtpConfigurationData <- class(::JObject) {
    static jclassname = "FtpConfigurationData";
    static jpackage = "org.allbinary.logic.communication.ftp.configuration";
    static jinterfaces = " ";

    function initFields_FtpConfigurationData() {
    }
    function staticGet_NAME() {
        if (!("FtpConfigurationData.NAME" in ::jstatic)) {
            ::jstatic["FtpConfigurationData.NAME"] <- null;
            ::jstatic["FtpConfigurationData.NAME"] <- "FTP_NAME";
        }
        return ::jstatic["FtpConfigurationData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["FtpConfigurationData.NAME"] <- value;
        return value;
    };
    function staticGet_SERVER() {
        if (!("FtpConfigurationData.SERVER" in ::jstatic)) {
            ::jstatic["FtpConfigurationData.SERVER"] <- null;
            ::jstatic["FtpConfigurationData.SERVER"] <- "FTP_SERVER";
        }
        return ::jstatic["FtpConfigurationData.SERVER"];
    }
    function staticSet_SERVER(value) {
        ::jstatic["FtpConfigurationData.SERVER"] <- value;
        return value;
    };
    function staticGet_PATH() {
        if (!("FtpConfigurationData.PATH" in ::jstatic)) {
            ::jstatic["FtpConfigurationData.PATH"] <- null;
            ::jstatic["FtpConfigurationData.PATH"] <- "FTP_PATH";
        }
        return ::jstatic["FtpConfigurationData.PATH"];
    }
    function staticSet_PATH(value) {
        ::jstatic["FtpConfigurationData.PATH"] <- value;
        return value;
    };
    function staticGet_USERNAME() {
        if (!("FtpConfigurationData.USERNAME" in ::jstatic)) {
            ::jstatic["FtpConfigurationData.USERNAME"] <- null;
            ::jstatic["FtpConfigurationData.USERNAME"] <- "FTP_USERNAME";
        }
        return ::jstatic["FtpConfigurationData.USERNAME"];
    }
    function staticSet_USERNAME(value) {
        ::jstatic["FtpConfigurationData.USERNAME"] <- value;
        return value;
    };
    function staticGet_PASSWORD() {
        if (!("FtpConfigurationData.PASSWORD" in ::jstatic)) {
            ::jstatic["FtpConfigurationData.PASSWORD"] <- null;
            ::jstatic["FtpConfigurationData.PASSWORD"] <- "FTP_PASSWORD";
        }
        return ::jstatic["FtpConfigurationData.PASSWORD"];
    }
    function staticSet_PASSWORD(value) {
        ::jstatic["FtpConfigurationData.PASSWORD"] <- value;
        return value;
    };
    

    function jinit_FtpConfigurationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FtpConfigurationData();
        return this;
    }
}


