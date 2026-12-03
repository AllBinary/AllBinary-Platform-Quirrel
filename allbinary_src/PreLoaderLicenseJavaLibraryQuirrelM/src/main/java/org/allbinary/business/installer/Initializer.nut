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

::Initializer <- class(::JObject) {
    static jclassname = "Initializer";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    logUtil = null;
    userJdbcDriver = null;
    userName = null;
    userUserName = null;
    userPassword = null;
    userSchema = null;
    userServer = null;
    userPort = null;
    historyJdbcDriver = null;
    historyName = null;
    historyUserName = null;
    historyPassword = null;
    historySchema = null;
    historyServer = null;
    historyPort = null;
    logJdbcDriver = null;
    logName = null;
    logUserName = null;
    logPassword = null;
    logSchema = null;
    logServer = null;
    logPort = null;
    inventoryJdbcDriver = null;
    inventoryName = null;
    inventoryUserName = null;
    inventoryPassword = null;
    inventorySchema = null;
    inventoryServer = null;
    inventoryPort = null;
    staticPagesJdbcDriver = null;
    staticPagesName = null;
    staticPagesUserName = null;
    staticPagesPassword = null;
    staticPagesSchema = null;
    staticPagesServer = null;
    staticPagesPort = null;

    function initFields_Initializer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.userJdbcDriver = null;
        this.userName = null;
        this.userUserName = null;
        this.userPassword = null;
        this.userSchema = null;
        this.userServer = null;
        this.userPort = null;
        this.historyJdbcDriver = null;
        this.historyName = null;
        this.historyUserName = null;
        this.historyPassword = null;
        this.historySchema = null;
        this.historyServer = null;
        this.historyPort = null;
        this.logJdbcDriver = null;
        this.logName = null;
        this.logUserName = null;
        this.logPassword = null;
        this.logSchema = null;
        this.logServer = null;
        this.logPort = null;
        this.inventoryJdbcDriver = null;
        this.inventoryName = null;
        this.inventoryUserName = null;
        this.inventoryPassword = null;
        this.inventorySchema = null;
        this.inventoryServer = null;
        this.inventoryPort = null;
        this.staticPagesJdbcDriver = null;
        this.staticPagesName = null;
        this.staticPagesUserName = null;
        this.staticPagesPassword = null;
        this.staticPagesSchema = null;
        this.staticPagesServer = null;
        this.staticPagesPort = null;
    }
    function staticGet_MAXDB() {
        if (!("Initializer.MAXDB" in ::jstatic)) {
            ::jstatic["Initializer.MAXDB"] <- 0;
            ::jstatic["Initializer.MAXDB"] <- 30;
        }
        return ::jstatic["Initializer.MAXDB"];
    }
    function staticSet_MAXDB(value) {
        ::jstatic["Initializer.MAXDB"] <- value;
        return value;
    };
    function staticGet_MAX() {
        if (!("Initializer.MAX" in ::jstatic)) {
            ::jstatic["Initializer.MAX"] <- 0;
            ::jstatic["Initializer.MAX"] <- 16;
        }
        return ::jstatic["Initializer.MAX"];
    }
    function staticSet_MAX(value) {
        ::jstatic["Initializer.MAX"] <- value;
        return value;
    };
    function staticGet_MIN() {
        if (!("Initializer.MIN" in ::jstatic)) {
            ::jstatic["Initializer.MIN"] <- 0;
            ::jstatic["Initializer.MIN"] <- 4;
        }
        return ::jstatic["Initializer.MIN"];
    }
    function staticSet_MIN(value) {
        ::jstatic["Initializer.MIN"] <- value;
        return value;
    };
    function staticGet_MINPASSWORD() {
        if (!("Initializer.MINPASSWORD" in ::jstatic)) {
            ::jstatic["Initializer.MINPASSWORD"] <- 0;
            ::jstatic["Initializer.MINPASSWORD"] <- 0;
        }
        return ::jstatic["Initializer.MINPASSWORD"];
    }
    function staticSet_MINPASSWORD(value) {
        ::jstatic["Initializer.MINPASSWORD"] <- value;
        return value;
    };
    

    // jquirrel overload: Map
    function jinit_Initializer_1_jo1(map) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Initializer();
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
        this.getFormData_1(hashMap);
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_Initializer_1_jo2(initHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Initializer();
        this.getFormData_1(initHashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_Initializer_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_Initializer_1(jarg0) {
        if (::jquirreloverload([jarg0], "Map")) return this.jinit_Initializer_1_jo1(jarg0);
        return this.jinit_Initializer_1_jo2(jarg0);
    }
    

    function getFormData_1(hashMap) {
        try {
            local initializerData = ::InitializerData.getInstance_0();
            this.userJdbcDriver = hashMap.get_1(initializerData.CUSTOMERJDBCDRIVER);
            this.userName = hashMap.get_1(initializerData.CUSTOMERNAME);
            this.userUserName = hashMap.get_1(initializerData.CUSTOMERUSERNAME);
            this.userPassword = hashMap.get_1(initializerData.CUSTOMERPASSWORD);
            this.userSchema = hashMap.get_1(initializerData.CUSTOMERSCHEMA);
            this.userServer = hashMap.get_1(initializerData.CUSTOMERSERVER);
            this.userPort = hashMap.get_1(initializerData.CUSTOMERPORT);
            this.historyJdbcDriver = hashMap.get_1(initializerData.HISTORYJDBCDRIVER);
            this.historyName = hashMap.get_1(initializerData.HISTORYNAME);
            this.historyUserName = hashMap.get_1(initializerData.HISTORYUSERNAME);
            this.historyPassword = hashMap.get_1(initializerData.HISTORYPASSWORD);
            this.historySchema = hashMap.get_1(initializerData.HISTORYSCHEMA);
            this.historyServer = hashMap.get_1(initializerData.HISTORYSERVER);
            this.historyPort = hashMap.get_1(initializerData.HISTORYPORT);
            this.logJdbcDriver = hashMap.get_1(initializerData.LOGJDBCDRIVER);
            this.logName = hashMap.get_1(initializerData.LOGNAME);
            this.logUserName = hashMap.get_1(initializerData.LOGUSERNAME);
            this.logPassword = hashMap.get_1(initializerData.LOGPASSWORD);
            this.logSchema = hashMap.get_1(initializerData.LOGSCHEMA);
            this.logServer = hashMap.get_1(initializerData.LOGSERVER);
            this.logPort = hashMap.get_1(initializerData.LOGPORT);
            this.inventoryJdbcDriver = hashMap.get_1(initializerData.INVENTORYJDBCDRIVER);
            this.inventoryName = hashMap.get_1(initializerData.INVENTORYNAME);
            this.inventoryUserName = hashMap.get_1(initializerData.INVENTORYUSERNAME);
            this.inventoryPassword = hashMap.get_1(initializerData.INVENTORYPASSWORD);
            this.inventorySchema = hashMap.get_1(initializerData.INVENTORYSCHEMA);
            this.inventoryServer = hashMap.get_1(initializerData.INVENTORYSERVER);
            this.inventoryPort = hashMap.get_1(initializerData.INVENTORYPORT);
            this.staticPagesJdbcDriver = hashMap.get_1(initializerData.STATICPAGESJDBCDRIVER);
            this.staticPagesName = hashMap.get_1(initializerData.STATICPAGESNAME);
            this.staticPagesUserName = hashMap.get_1(initializerData.STATICPAGESUSERNAME);
            this.staticPagesPassword = hashMap.get_1(initializerData.STATICPAGESPASSWORD);
            this.staticPagesSchema = hashMap.get_1(initializerData.STATICPAGESSCHEMA);
            this.staticPagesServer = hashMap.get_1(initializerData.STATICPAGESSERVER);
            this.staticPagesPort = hashMap.get_1(initializerData.STATICPAGESPORT);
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
        if (!this.isJdbcDriverValid_1(this.userJdbcDriver)) {
            isValid = false;
        }
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.userName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.userUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.userPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid_1(this.historyJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.historyName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.historyUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.historyPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid_1(this.logJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.logName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.logUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.logPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid_1(this.inventoryJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.inventoryName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.inventoryUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.inventoryPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!this.isJdbcDriverValid_1(this.staticPagesJdbcDriver)) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.staticPagesName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidRequired_3(this.staticPagesUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            isValid = false;
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.staticPagesPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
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
    

    function getJdbcDriverSolutionInfo_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>");
        stringBuffer.append_1("1. A JDBC driver you specified is not in your classpath.<br/>");
        stringBuffer.append_1("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>");
        stringBuffer.append_1("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>");
        stringBuffer.append_1("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>");
        stringBuffer.append_1("2. The JDBC driver you specified does not exit.<br/>");
        stringBuffer.append_1("Solution: Get a JDBC driver. <br/>");
        stringBuffer.append_1("3. The JDBC driver you specified is not valid.<br/>");
        stringBuffer.append_1("Solution: Use a valid JDBC driver.<p/>");
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getInvalidInfo_0() {
        local isJdbcDriversValid = true;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if (!this.isJdbcDriverValid_1(this.userJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.userJdbcDriver));
        }
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (!stringValidationUtil.isValidRequired_3(this.userName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            stringBuffer.append_1((((("User db name should be < " + ::jstr(::Initializer.staticGet_MAXDB())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidRequired_3(this.userUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("User db username should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.userPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("User DB password should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MINPASSWORD())) + " characters in length.<br />"));
        }
        if (!this.isJdbcDriverValid_1(this.historyJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.historyJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired_3(this.historyName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            stringBuffer.append_1((((("History db should be < " + ::jstr(::Initializer.staticGet_MAXDB())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidRequired_3(this.historyUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("History db username should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.historyPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("History db password should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MINPASSWORD())) + " characters in length.<br />"));
        }
        if (!this.isJdbcDriverValid_1(this.logJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.logJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired_3(this.logName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            stringBuffer.append_1((((("Log db should be < " + ::jstr(::Initializer.staticGet_MAXDB())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidRequired_3(this.logUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("Log db username should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.logPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("Log db password should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MINPASSWORD())) + " characters in length.<br />"));
        }
        if (!this.isJdbcDriverValid_1(this.inventoryJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.inventoryJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired_3(this.inventoryName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            stringBuffer.append_1((((("Inventory db should be < " + ::jstr(::Initializer.staticGet_MAXDB())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidRequired_3(this.inventoryUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("Inventory db username should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.inventoryPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("Inventory DB password should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MINPASSWORD())) + " characters in length.<br />"));
        }
        if (!this.isJdbcDriverValid_1(this.staticPagesJdbcDriver)) {
            isJdbcDriversValid = false;
            stringBuffer.append_1(this.getJdbcDriverValidationInfo_1(this.staticPagesJdbcDriver));
        }
        if (!stringValidationUtil.isValidRequired_3(this.staticPagesName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAXDB())) {
            stringBuffer.append_1((((("Static Pages db should be < " + ::jstr(::Initializer.staticGet_MAXDB())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidRequired_3(this.staticPagesUserName, ::Initializer.staticGet_MIN(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("Static Pages db username should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MIN())) + " characters in length.<br />"));
        }
        if (!stringValidationUtil.isValidNotRequired_3(this.staticPagesPassword, ::Initializer.staticGet_MINPASSWORD(), ::Initializer.staticGet_MAX())) {
            stringBuffer.append_1((((("Static Pages DB password should be < " + ::jstr(::Initializer.staticGet_MAX())) + " and > ") + ::jstr(::Initializer.staticGet_MINPASSWORD())) + " characters in length.<br />"));
        }
        if (!isJdbcDriversValid) {
            stringBuffer.append_1(this.getJdbcDriverSolutionInfo_0());
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function set_0() {
        this.logUtil.putF_3("Creating DB connection files", this, "set()");
        local userDbInitInfo = ::UserDbInitInfo().jinit_UserDbInitInfo_1(false);
        userDbInitInfo.setJdbcDriver_1(this.userJdbcDriver);
        userDbInitInfo.setName_1(this.userName);
        userDbInitInfo.setUserName_1(this.userUserName);
        userDbInitInfo.setPassword_1(this.userPassword);
        userDbInitInfo.setSchema_1(this.userSchema);
        userDbInitInfo.setServer_1(this.userServer);
        userDbInitInfo.setPort_1(this.userPort);
        userDbInitInfo.setHasRead_1(true);
        userDbInitInfo.write_0();
        local historyDbInitInfo = ::HistoryDbInitInfo().jinit_HistoryDbInitInfo_1(false);
        historyDbInitInfo.setJdbcDriver_1(this.historyJdbcDriver);
        historyDbInitInfo.setName_1(this.historyName);
        historyDbInitInfo.setUserName_1(this.historyUserName);
        historyDbInitInfo.setPassword_1(this.historyPassword);
        historyDbInitInfo.setSchema_1(this.historySchema);
        historyDbInitInfo.setServer_1(this.historyServer);
        historyDbInitInfo.setPort_1(this.historyPort);
        historyDbInitInfo.setHasRead_1(true);
        historyDbInitInfo.write_0();
        local logDbInitInfo = ::LogDbInitInfo().jinit_LogDbInitInfo_1(false);
        logDbInitInfo.setJdbcDriver_1(this.logJdbcDriver);
        logDbInitInfo.setName_1(this.logName);
        logDbInitInfo.setUserName_1(this.logUserName);
        logDbInitInfo.setPassword_1(this.logPassword);
        logDbInitInfo.setSchema_1(this.logSchema);
        logDbInitInfo.setServer_1(this.logServer);
        logDbInitInfo.setPort_1(this.logPort);
        logDbInitInfo.setHasRead_1(true);
        logDbInitInfo.write_0();
        local staticPagesDbInitInfo = ::StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_1(false);
        staticPagesDbInitInfo.setJdbcDriver_1(this.staticPagesJdbcDriver);
        staticPagesDbInitInfo.setName_1(this.staticPagesName);
        staticPagesDbInitInfo.setUserName_1(this.staticPagesUserName);
        staticPagesDbInitInfo.setPassword_1(this.staticPagesPassword);
        staticPagesDbInitInfo.setSchema_1(this.staticPagesSchema);
        staticPagesDbInitInfo.setServer_1(this.staticPagesServer);
        staticPagesDbInitInfo.setPort_1(this.staticPagesPort);
        staticPagesDbInitInfo.setHasRead_1(true);
        staticPagesDbInitInfo.write_0();
        local inventoryDbInitInfo = ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_1(false);
        inventoryDbInitInfo.setJdbcDriver_1(this.inventoryJdbcDriver);
        inventoryDbInitInfo.setName_1(this.inventoryName);
        inventoryDbInitInfo.setUserName_1(this.inventoryUserName);
        inventoryDbInitInfo.setPassword_1(this.inventoryPassword);
        inventoryDbInitInfo.setSchema_1(this.inventorySchema);
        inventoryDbInitInfo.setServer_1(this.inventoryServer);
        inventoryDbInitInfo.setPort_1(this.inventoryPort);
        inventoryDbInitInfo.setHasRead_1(true);
        inventoryDbInitInfo.write_0();
        this.logUtil.putF_3("Created DB connection files", this, "set()");
    }
}


