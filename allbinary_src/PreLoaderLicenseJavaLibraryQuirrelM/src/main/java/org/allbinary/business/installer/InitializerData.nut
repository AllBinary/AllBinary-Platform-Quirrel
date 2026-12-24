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

::InitializerData <- class(::JObject) {
    static jclassname = "InitializerData";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    static jclinitstate = [0, "InitializerData"];
    DBUSER = null;
    DBPASSWORD = null;
    ADMINJDBCDRIVER = null;
    ADMINSCHEMA = null;
    ADMINSERVER = null;
    ADMINPORT = null;
    CUSTOMERJDBCDRIVER = null;
    CUSTOMERNAME = null;
    CUSTOMERUSERNAME = null;
    CUSTOMERPASSWORD = null;
    CUSTOMERSCHEMA = null;
    CUSTOMERSERVER = null;
    CUSTOMERPORT = null;
    HISTORYJDBCDRIVER = null;
    HISTORYNAME = null;
    HISTORYUSERNAME = null;
    HISTORYPASSWORD = null;
    HISTORYSCHEMA = null;
    HISTORYSERVER = null;
    HISTORYPORT = null;
    LOGJDBCDRIVER = null;
    LOGNAME = null;
    LOGUSERNAME = null;
    LOGPASSWORD = null;
    LOGSCHEMA = null;
    LOGSERVER = null;
    LOGPORT = null;
    INVENTORYJDBCDRIVER = null;
    INVENTORYNAME = null;
    INVENTORYUSERNAME = null;
    INVENTORYPASSWORD = null;
    INVENTORYSCHEMA = null;
    INVENTORYSERVER = null;
    INVENTORYPORT = null;
    STATICPAGESJDBCDRIVER = null;
    STATICPAGESNAME = null;
    STATICPAGESUSERNAME = null;
    STATICPAGESPASSWORD = null;
    STATICPAGESSCHEMA = null;
    STATICPAGESSERVER = null;
    STATICPAGESPORT = null;

    function initFields_InitializerData() {
        this.DBUSER = "DBUSER";
        this.DBPASSWORD = "DBPASSWORD";
        this.ADMINJDBCDRIVER = "ADMIN_JDBCDRIVER";
        this.ADMINSCHEMA = "ADMINSCHEMA";
        this.ADMINSERVER = "ADMINSERVER";
        this.ADMINPORT = "ADMINPORT";
        this.CUSTOMERJDBCDRIVER = "CUSTOMER_JDBCDRIVER";
        this.CUSTOMERNAME = "CUSTOMERNAME";
        this.CUSTOMERUSERNAME = "CUSTOMERUSERNAME";
        this.CUSTOMERPASSWORD = "CUSTOMERPASSWORD";
        this.CUSTOMERSCHEMA = "CUSTOMERSCHEMA";
        this.CUSTOMERSERVER = "CUSTOMERSERVER";
        this.CUSTOMERPORT = "CUSTOMERPORT";
        this.HISTORYJDBCDRIVER = "HISTORY_JDBCDRIVER";
        this.HISTORYNAME = "HISTORYNAME";
        this.HISTORYUSERNAME = "HISTORYUSERNAME";
        this.HISTORYPASSWORD = "HISTORYPASSWORD";
        this.HISTORYSCHEMA = "HISTORYSCHEMA";
        this.HISTORYSERVER = "HISTORYSERVER";
        this.HISTORYPORT = "HISTORYPORT";
        this.LOGJDBCDRIVER = "LOG_JDBCDRIVER";
        this.LOGNAME = "LOGNAME";
        this.LOGUSERNAME = "LOGUSERNAME";
        this.LOGPASSWORD = "LOGPASSWORD";
        this.LOGSCHEMA = "LOGSCHEMA";
        this.LOGSERVER = "LOGSERVER";
        this.LOGPORT = "LOGPORT";
        this.INVENTORYJDBCDRIVER = "INVENTORY_JDBCDRIVER";
        this.INVENTORYNAME = "INVENTORYNAME";
        this.INVENTORYUSERNAME = "INVENTORYUSERNAME";
        this.INVENTORYPASSWORD = "INVENTORYPASSWORD";
        this.INVENTORYSCHEMA = "INVENTORYSCHEMA";
        this.INVENTORYSERVER = "INVENTORYSERVER";
        this.INVENTORYPORT = "INVENTORYPORT";
        this.STATICPAGESJDBCDRIVER = "STATICPAGES_JDBCDRIVER";
        this.STATICPAGESNAME = "STATICPAGESNAME";
        this.STATICPAGESUSERNAME = "STATICPAGESUSERNAME";
        this.STATICPAGESPASSWORD = "STATICPAGESPASSWORD";
        this.STATICPAGESSCHEMA = "STATICPAGESSCHEMA";
        this.STATICPAGESSERVER = "STATICPAGESSERVER";
        this.STATICPAGESPORT = "STATICPAGESPORT";
    }

    function jinit_InitializerData_0() {
        if (::InitializerData.jclinitstate[0] != 3) ::jclinit(::InitializerData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitializerData();
        return this;
    }
    function staticGet_instance() {
        if (::InitializerData.jclinitstate[0] != 3) {
            ::jclinit(::InitializerData);
            if (!("InitializerData.instance" in ::jstatic)) {
                ::jstatic["InitializerData.instance"] <- null;
                ::jstatic["InitializerData.instance"] <- ::InitializerData().jinit_InitializerData_0();
            }
        }
        return ::jstatic["InitializerData.instance"];
    }
    function staticSet_instance(value) {
        if (::InitializerData.jclinitstate[0] != 3) ::jclinit(::InitializerData);
        ::jstatic["InitializerData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InitializerData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InitializerData.staticGet_instance();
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
}


