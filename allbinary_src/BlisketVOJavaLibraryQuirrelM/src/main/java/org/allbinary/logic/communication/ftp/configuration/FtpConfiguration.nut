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

::FtpConfiguration <- class(::JObject) {
    static jclassname = "FtpConfiguration";
    static jpackage = "org.allbinary.logic.communication.ftp.configuration";
    static jinterfaces = " FtpConfigurationInterface ";
    ftpServer = null;
    ftpPath = null;
    ftpUserName = null;
    ftpPassword = null;

    function initFields_FtpConfiguration() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_FtpConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FtpConfiguration();
        return this;
    }
    

    function jinit_FtpConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FtpConfiguration();
        this.ftpServer = hashMap.get_1(::FtpConfigurationData.staticGet_SERVER());
        this.ftpPath = hashMap.get_1(::FtpConfigurationData.staticGet_PATH());
        this.ftpUserName = hashMap.get_1(::FtpConfigurationData.staticGet_USERNAME());
        this.ftpPassword = hashMap.get_1(::FtpConfigurationData.staticGet_PASSWORD());
        return this;
    }
    

    function getServer_0() {
        return this.ftpServer;
    }
    

    function getPath_0() {
        return this.ftpPath;
    }
    

    function getUserName_0() {
        return this.ftpUserName;
    }
    

    function getPassword_0() {
        return this.ftpPassword;
    }
    

    function setServer_1(value) {
        this.ftpServer = value;
    }
    

    function setPath_1(value) {
        this.ftpPath = value;
    }
    

    function setUserName_1(value) {
        this.ftpUserName = value;
    }
    

    function setPassword_1(value) {
        this.ftpPassword = value;
    }
}


