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
// package org.allbinary.business.init

::InitInfoEntity <- class(::InitSql) {
    static jclassname = "InitInfoEntity";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    NAME = null;
    NOTHING = null;
    tableName = null;
    tableData = null;
    NOT_IN_DB = null;
    METHOD_GET = null;
    METHOD_IS = null;
    METHOD_ADD = null;
    CREATED_SUCCESS = null;
    FAILED_TO_CREATE = null;

    function initFields_InitInfoEntity() {
        this.NAME = "InitInfoEntity";
        this.NOTHING = "NOTHING";
        this.tableName = "initdata";
        ;
        this.NOT_IN_DB = "Not In DB";
        this.METHOD_GET = "get()";
        this.METHOD_IS = "is()";
        this.METHOD_ADD = "add()";
        this.CREATED_SUCCESS = " Created Successfully";
        this.FAILED_TO_CREATE = "Failed to create ";
    }
    

    function jinit_InitInfoEntity_0() {
        ::InitSql.jinit_InitSql_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_InitInfoEntity();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(this.NOTHING);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::InitInfo.getInstance_0().TESTING);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::InitInfo.getInstance_0().TESTHTMLPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::InitInfo.getInstance_0().MAINPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(this.NOTHING);
        stringBuffer.append_1(this.sqlStrings.END);
        this.tableData = ::jcall(stringBuffer, "toString_0");
        this.setTable_1(this.tableName);
        return this;
    }
    

    function get_0() {
        try {
            local keyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            keyAndValue.put_2(this.NOTHING, this.NOTHING);
            local hashMap = this.getRow_1(keyAndValue);
            if ((hashMap != null)) {
                ::InitInfo.getInstance_0().set_1(hashMap);
                return true;
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    ::PreLogUtil.put_3(this.NOT_IN_DB, this.NAME, this.METHOD_GET);
                }
                return false;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_GET, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function is_0() {
        try {
            local keyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            keyAndValue.put_2(this.NOTHING, this.NOTHING);
            local hashMap = this.getRow_1(keyAndValue);
            if ((hashMap != null)) {
                return true;
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    ::PreLogUtil.put_3(this.NOT_IN_DB, this.NAME, this.METHOD_IS);
                }
                return false;
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_IS, e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_0() {
        this.updateWhere_3(this.NOTHING, this.NOTHING, ::InitInfo.getInstance_0().toHashMap_0());
    }
    

    function add_0() {
        try {
            local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
            values.add_1(this.NOTHING);
            values.add_1(::InitInfo.getInstance_0().getTesting_0());
            values.add_1(::InitInfo.getInstance_0().getTestHtmlPath_0());
            values.add_1(::InitInfo.getInstance_0().getMainPath_0());
            this.insert_1(values);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_ADD, e);
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function createTable_0() {
        if (::InitSql.createTable_1.call(this, this.tableData)) {
            return (this.tableName + this.CREATED_SUCCESS);
        } else {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.FAILED_TO_CREATE);
            stringBuffer.append_1(this.tableData);
            stringBuffer.append_1(::AbPathData.getInstance_0().EXTENSION_SEP);
            return ::jcall(stringBuffer, "toString_0");
        }
    }
}


