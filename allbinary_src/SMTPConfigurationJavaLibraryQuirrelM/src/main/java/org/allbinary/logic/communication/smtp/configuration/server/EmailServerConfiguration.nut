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

::EmailServerConfiguration <- class(::JObject) {
    static jclassname = "EmailServerConfiguration";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.server";
    static jinterfaces = " EmailServerConfigurationInterface ";
    logUtil = null;
    accountName = null;
    password = null;
    smtpServer = null;

    function initFields_EmailServerConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.accountName = null;
        this.password = null;
        this.smtpServer = null;
    }
    

    function jinit_EmailServerConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfiguration();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.setSmtpServer_1(::StringUtil.getInstance_0().EMPTY_STRING);
        return this;
    }
    

    function jinit_EmailServerConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfiguration();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, "EmailServerConfiguration(HashMap)");
        }
        this.setAccountName_1(hashMap.get_1(::EmailServerConfigurationData.staticGet_ACCOUNT()));
        this.setPassword_1(hashMap.get_1(::EmailServerConfigurationData.staticGet_PASSWORD()));
        this.setSmtpServer_1(hashMap.get_1(::EmailServerConfigurationData.staticGet_SERVER()));
        this.log_0();
        return this;
    }
    

    function jinit_EmailServerConfiguration_3(account, password, server) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfiguration();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, "EmailServerConfiguration(HashMap)");
        }
        this.setAccountName_1(account);
        this.setPassword_1(password);
        this.setSmtpServer_1(server);
        this.log_0();
        return this;
    }
    

    function setSmtpServer_1(value) {
        this.smtpServer = value;
    }
    

    function getSmtpServer_0() {
        return this.smtpServer;
    }
    

    function getAccountName_0() {
        return this.accountName;
    }
    

    function setAccountName_1(accountName) {
        this.accountName = accountName;
    }
    

    function getPassword_0() {
        return this.password;
    }
    

    function setPassword_1(password) {
        this.password = password;
    }
    

    function log_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.toString_0(), this, "EmailServerConfiguration");
        }
    }
    

    function toString_0() {
        return (((((("Email Server Configuration:\n" + "Smtp Server: \n") + ::jstr(this.getSmtpServer_0())) + "\nAccount Name: ") + ::jstr(this.getAccountName_0())) + "\nPassword: ") + ::jstr(this.getPassword_0()));
    }
}


