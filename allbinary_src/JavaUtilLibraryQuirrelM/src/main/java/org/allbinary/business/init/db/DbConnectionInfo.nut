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
// package org.allbinary.business.init.db

::DbConnectionInfo <- class(::JObject) {
    static jclassname = "DbConnectionInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " DatabaseConnectionInfoInterface ";
    jdbcDriver = null;
    name = null;
    userName = null;
    password = null;
    schema = null;
    server = null;
    port = null;
    url = null;
    host = null;
    SCHEMA_SEP = null;
    USER_NAME_KEY = null;
    PASSWORD_KEY = null;

    function initFields_DbConnectionInfo() {
        this.jdbcDriver = null;
        this.name = null;
        this.userName = null;
        this.password = null;
        this.schema = null;
        this.server = null;
        this.port = null;
        this.url = null;
        this.host = null;
        this.SCHEMA_SEP = "://";
        this.USER_NAME_KEY = "?user=";
        this.PASSWORD_KEY = "&password=";
    }
    

    function jinit_DbConnectionInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DbConnectionInfo();
        return this;
    }
    

    function updateUrl_0() {
        this.updateHost_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.getHost_0());
        stringBuffer.append_1(this.getName_0());
        stringBuffer.append_1(this.getUserNameKey_0());
        stringBuffer.append_1(this.getUserName_0());
        stringBuffer.append_1(this.getPasswordKey_0());
        stringBuffer.append_1(this.getPassword_0());
        this.url = ::jcall(stringBuffer, "toString_0");
    }
    

    function getUrl_0() {
        return this.url;
    }
    

    function getJdbcDriver_0() {
        return this.jdbcDriver;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function getPassword_0() {
        return this.password;
    }
    

    function updateHost_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.getSchema_0());
        stringBuffer.append_1(this.SCHEMA_SEP);
        stringBuffer.append_1(this.getServer_0());
        if (((this.getPort_0() != null) && (::jcall(this.getPort_0(), "length_0") > 1))) {
            stringBuffer.append_1(::CommonSeps.getInstance_0().COLON);
            stringBuffer.append_1(this.getPort_0());
        }
        stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
        this.host = ::jcall(stringBuffer, "toString_0");
    }
    

    function getHost_0() {
        return this.host;
    }
    

    function getSchema_0() {
        return this.schema;
    }
    

    function getServer_0() {
        return this.server;
    }
    

    function getPort_0() {
        return this.port;
    }
    

    function setJdbcDriver_1(value) {
        this.jdbcDriver = value;
    }
    

    function setName_1(value) {
        this.name = value;
        this.updateUrl_0();
    }
    

    function setUserName_1(value) {
        this.userName = value;
        this.updateUrl_0();
    }
    

    function setPassword_1(value) {
        this.password = value;
        this.updateUrl_0();
    }
    

    function setSchema_1(value) {
        this.schema = value;
        this.updateUrl_0();
    }
    

    function setServer_1(value) {
        this.server = value;
        this.updateUrl_0();
    }
    

    function setPort_1(value) {
        this.port = value;
        this.updateUrl_0();
    }
    

    function getUserNameKey_0() {
        return this.USER_NAME_KEY;
    }
    

    function getPasswordKey_0() {
        return this.PASSWORD_KEY;
    }
}


