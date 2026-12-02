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

//Warning you must have sql root access
::InitDb <- class(::JObject) {
    static jclassname = "InitDb";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";
    anyType = null;
    METHOD_CALL_GET_HOST_NAME = null;
    METHOD_CALL_ADD_USERS = null;
    METHOD_CALL_ADD_DATABASES = null;
    METHOD_CALL_ADD_TABLES = null;
    METHOD_CALL_TEMP_MAIN_PATH = null;
    METHOD_CALL_MAIN_PATH = null;

    function initFields_InitDb() {
        this.anyType = null;
        this.METHOD_CALL_GET_HOST_NAME = "getHostName";
        this.METHOD_CALL_ADD_USERS = "addUsers";
        this.METHOD_CALL_ADD_DATABASES = "addDatabases";
        this.METHOD_CALL_ADD_TABLES = "addTables";
        this.METHOD_CALL_TEMP_MAIN_PATH = "useTemporaryMainPath";
        this.METHOD_CALL_MAIN_PATH = "useNormalMainPath";
    }
    

    function jinit_InitDb_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitDb();
        return this;
    }
    

    function jinit_InitDb_1(dbConnectionInfo) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitDb();
        return this;
    }
    

    function setHelper_1(anyType) {
        this.anyType = anyType;
    }
    

    function getHelper_0() {
        return this.anyType;
    }
    

    function getHostName_0() {
        try {
            local dynamicClass = ::jgetclass(this.anyType);
            local method = dynamicClass.getMethod_2(this.METHOD_CALL_GET_HOST_NAME, null);
            local result = method.invoke_2(this.anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addUsers_0() {
        try {
            local dynamicClass = ::jgetclass(this.anyType);
            local method = dynamicClass.getMethod_2(this.METHOD_CALL_ADD_USERS, null);
            local result = method.invoke_2(this.anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function addDatabases_0() {
        try {
            local dynamicClass = ::jgetclass(this.anyType);
            local method = dynamicClass.getMethod_2(this.METHOD_CALL_ADD_DATABASES, null);
            local result = method.invoke_2(this.anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function addTables_0() {
        try {
            local dynamicClass = ::jgetclass(this.anyType);
            local method = dynamicClass.getMethod_2(this.METHOD_CALL_ADD_TABLES, null);
            local result = method.invoke_2(this.anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            return false;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function useTemporaryMainPath_0() {
        try {
            local dynamicClass = ::jgetclass(this.anyType);
            local method = dynamicClass.getMethod_2(this.METHOD_CALL_TEMP_MAIN_PATH, null);
            local result = method.invoke_2(this.anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            return false;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function useNormalMainPath_0() {
        try {
            local dynamicClass = ::jgetclass(this.anyType);
            local method = dynamicClass.getMethod_2(this.METHOD_CALL_MAIN_PATH, null);
            local result = method.invoke_2(this.anyType, null);
            return ::jcall(result, "booleanValue_0");
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            return false;
            } else {
                throw jcaught5;
            }
        }
    }
}


