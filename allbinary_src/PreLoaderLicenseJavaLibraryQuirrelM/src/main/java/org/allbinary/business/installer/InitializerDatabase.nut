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
// package org.allbinary.business.installer

::InitializerDatabase <- class(::JObject) {
    static jclassname = "InitializerDatabase";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    logUtil = null;
    adminDbUserName = null;
    adminDbPassword = null;
    adminJdbcDriver = null;
    adminSchema = null;
    adminServer = null;
    adminPort = null;
    initDb = null;

    function initFields_InitializerDatabase() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.adminDbUserName = null;
        this.adminDbPassword = null;
        this.adminJdbcDriver = null;
        this.adminSchema = null;
        this.adminServer = null;
        this.adminPort = null;
        this.initDb = null;
    }
    function staticGet_MAXDB() {
        if (!("InitializerDatabase.MAXDB" in ::jstatic)) {
            ::jstatic["InitializerDatabase.MAXDB"] <- 0;
            ::jstatic["InitializerDatabase.MAXDB"] <- 30;
        }
        return ::jstatic["InitializerDatabase.MAXDB"];
    }
    function staticSet_MAXDB(value) {
        ::jstatic["InitializerDatabase.MAXDB"] <- value;
        return value;
    };
    function staticGet_MAX() {
        if (!("InitializerDatabase.MAX" in ::jstatic)) {
            ::jstatic["InitializerDatabase.MAX"] <- 0;
            ::jstatic["InitializerDatabase.MAX"] <- 16;
        }
        return ::jstatic["InitializerDatabase.MAX"];
    }
    function staticSet_MAX(value) {
        ::jstatic["InitializerDatabase.MAX"] <- value;
        return value;
    };
    function staticGet_MIN() {
        if (!("InitializerDatabase.MIN" in ::jstatic)) {
            ::jstatic["InitializerDatabase.MIN"] <- 0;
            ::jstatic["InitializerDatabase.MIN"] <- 4;
        }
        return ::jstatic["InitializerDatabase.MIN"];
    }
    function staticSet_MIN(value) {
        ::jstatic["InitializerDatabase.MIN"] <- value;
        return value;
    };
    function staticGet_MINPASSWORD() {
        if (!("InitializerDatabase.MINPASSWORD" in ::jstatic)) {
            ::jstatic["InitializerDatabase.MINPASSWORD"] <- 0;
            ::jstatic["InitializerDatabase.MINPASSWORD"] <- 0;
        }
        return ::jstatic["InitializerDatabase.MINPASSWORD"];
    }
    function staticSet_MINPASSWORD(value) {
        ::jstatic["InitializerDatabase.MINPASSWORD"] <- value;
        return value;
    };
    

    // jquirrel overload: AbeClientInformationInterface Map
    function jinit_InitializerDatabase_2_jo1(abeClientInformation, map) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitializerDatabase();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local keys = map.keySet_0();
        local keyArray = keys.toArray_0();
        local size = keyArray.len();
        for (local index = 0; (index < size); index++) {
            local key = keyArray[index];
            local values = map.get_1(key);
            hashMap.put_2(::jnewstring(key), ::jnewstring(values[0]));
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1("key: ");
            stringBuffer.append_1(key);
            stringBuffer.append_1(" Value: ");
            stringBuffer.append_1(values[0]);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "getFormData()");
        }
        this.getFormData_2(abeClientInformation, hashMap);
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface HashMap
    function jinit_InitializerDatabase_2_jo2(abeClientInformation, initHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitializerDatabase();
        this.getFormData_2(abeClientInformation, initHashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_InitializerDatabase_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_InitializerDatabase_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "AbeClientInformationInterface Map")) return this.jinit_InitializerDatabase_2_jo1(jarg0, jarg1);
        return this.jinit_InitializerDatabase_2_jo2(jarg0, jarg1);
    }
    

    function getFormData_2(abeClientInformation, hashMap) {
        try {
            local initializerData = ::InitializerData.getInstance_0();
            this.setAdminDbUserName_1(hashMap.get_1(initializerData.DBUSER));
            this.setAdminDbPassword_1(hashMap.get_1(initializerData.DBPASSWORD));
            this.setAdminJdbcDriver_1(hashMap.get_1(initializerData.ADMINJDBCDRIVER));
            this.setAdminSchema_1(hashMap.get_1(initializerData.ADMINSCHEMA));
            this.setAdminServer_1(hashMap.get_1(initializerData.ADMINSERVER));
            this.setAdminPort_1(hashMap.get_1(initializerData.ADMINPORT));
            local dbConnectionInfo = ::DbConnectionInfo().jinit_DbConnectionInfo_0();
            local adminDbName = ::StringUtil.getInstance_0().EMPTY_STRING;
            dbConnectionInfo.setJdbcDriver_1(this.getAdminJdbcDriver_0());
            dbConnectionInfo.setName_1(adminDbName);
            dbConnectionInfo.setUserName_1(this.getAdminDbUserName_0());
            dbConnectionInfo.setPassword_1(this.getAdminDbPassword_0());
            dbConnectionInfo.setSchema_1(this.getAdminSchema_0());
            dbConnectionInfo.setServer_1(this.getAdminServer_0());
            dbConnectionInfo.setPort_1(this.getAdminPort_0());
            this.initDb = ::DynamicInitDb().jinit_DynamicInitDb_2(abeClientInformation, dbConnectionInfo);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Unable to get form data", this, "getFormData()", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function isJdbcDriverValid_1(jdbcDriverClassPathString) {
        try {
            ::Class.forName_1(jdbcDriverClassPathString).newInstance_0();
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isValid_0() {
        local isValid = true;
        if (!this.isJdbcDriverValid_1(this.adminJdbcDriver)) {
            isValid = false;
        }
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.adminDbUserName, ::InitializerDatabase.staticGet_MIN(), ::InitializerDatabase.staticGet_MAX())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.adminDbPassword, ::InitializerDatabase.staticGet_MINPASSWORD(), ::InitializerDatabase.staticGet_MAX())) {
            isValid = false;
        }
        return isValid;
    }
    

    function getJdbcDriverValidationInfo_1(jdbcDriver) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("The JDBC driver (");
        stringBuffer.append_1(jdbcDriver);
        stringBuffer.append_1(") you have provided is not valid.<br/>");
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getInvalidInfo_0() {
        local isValid = true;
        local isJdbcDriversValid = true;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if (!this.isJdbcDriverValid_1(this.adminJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.getAdminJdbcDriver_0()));
        }
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.adminDbUserName, ::InitializerDatabase.staticGet_MIN(), ::InitializerDatabase.staticGet_MAX())) {
            stringBuffer.append_1((((("Admin username should be < " + ::jstr(::InitializerDatabase.staticGet_MAX())) + " and > ") + ::jstr(::InitializerDatabase.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.adminDbPassword, ::InitializerDatabase.staticGet_MINPASSWORD(), ::InitializerDatabase.staticGet_MAX())) {
            stringBuffer.append_1((((("Admin password should be < " + ::jstr(::InitializerDatabase.staticGet_MAX())) + " and > ") + ::jstr(::InitializerDatabase.staticGet_MINPASSWORD())) + " characters in length.<br />"));
        }
        if (!isJdbcDriversValid) {
            stringBuffer.append_1(::InitializerData.getInstance_0().getJdbcDriverSolutionInfo_0());
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createUsers_0() {
        try {
            this.initDb.addUsers_0();
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4("Unable to Create Users", this, "createUsers()", e);
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function createDatabases_0() {
        try {
            this.initDb.addDatabases_0();
            return true;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4("Unable to Create Databases", this, "createDatabases()", e);
            return false;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function createTables_0() {
        try {
            this.initDb.addTables_0();
            return true;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4("Unable to Create Tables", this, "createTables()", e);
            return false;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getAdminDbUserName_0() {
        return this.adminDbUserName;
    }
    

    function setAdminDbUserName_1(adminDbUserName) {
        this.adminDbUserName = adminDbUserName;
    }
    

    function getAdminDbPassword_0() {
        return this.adminDbPassword;
    }
    

    function setAdminDbPassword_1(adminDbPassword) {
        this.adminDbPassword = adminDbPassword;
    }
    

    function getAdminJdbcDriver_0() {
        return this.adminJdbcDriver;
    }
    

    function setAdminJdbcDriver_1(adminJdbcDriver) {
        this.adminJdbcDriver = adminJdbcDriver;
    }
    

    function getAdminSchema_0() {
        return this.adminSchema;
    }
    

    function setAdminSchema_1(adminSchema) {
        this.adminSchema = adminSchema;
    }
    

    function getAdminServer_0() {
        return this.adminServer;
    }
    

    function setAdminServer_1(adminServer) {
        this.adminServer = adminServer;
    }
    

    function getAdminPort_0() {
        return this.adminPort;
    }
    

    function setAdminPort_1(adminPort) {
        this.adminPort = adminPort;
    }
}


