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
// package org.allbinary.data.tables.workflow

::WorkFlowEntity <- class(::AbSqlBean) {
    static jclassname = "WorkFlowEntity";
    static jpackage = "org.allbinary.data.tables.workflow";
    static jinterfaces = " WorkFlowEntityInterface ";
    logUtil = null;
    abeClientInformation = null;
    tableName = null;
    METHOD_GET = null;
    METHOD_UPDATE = null;

    function initFields_WorkFlowEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        this.tableName = "workflows";
        this.METHOD_GET = "get()";
        this.METHOD_UPDATE = "update";
    }
    

    function jinit_WorkFlowEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_WorkFlowEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function insert_1(values) {
        try {
            ::AbSqlBean.insert_1.call(this, values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_2(name, storeName) {
        try {
            local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
            keysAndValues.put_2(::WorkFlowData.getInstance_0().NAME, name);
            keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
            ::AbSqlBean.deleteWhere_1.call(this, keysAndValues);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function get_2(name, storeName) {
        try {
            local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
            keysAndValues.put_2(::WorkFlowData.getInstance_0().NAME, name);
            keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
            local hashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
            return ::DbWorkFlowFactory.getInstance_0().getInstance_2(this.abeClientInformation, hashMap);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function get_1(storeName) {
        try {
            local workFlowsVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
            keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
            local hashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
            local size = hashMapVector.size_0();
            for (local i = 0; (i < size); i++) {
                local workFlowHashMap = hashMapVector.get_1(i);
                if ((workFlowHashMap != null)) {
                    workFlowsVector.add_1(::DbWorkFlowFactory.getInstance_0().getInstance_2(this.abeClientInformation, workFlowHashMap));
                }
            }
            return workFlowsVector;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.METHOD_GET, e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function update_1(updatedValues) {
        try {
            local wherekeysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
            wherekeysAndValues.put_2(::WorkFlowData.getInstance_0().NAME, updatedValues.get_1(::WorkFlowData.getInstance_0().NAME));
            wherekeysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, updatedValues.get_1(::StoreFrontData.getInstance_0().NAME));
            ::AbSqlBean.updateWhere_2.call(this, wherekeysAndValues, updatedValues);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.METHOD_UPDATE, e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function createTableStatement_0() {
        local workFlowData = ::WorkFlowData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(workFlowData.NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::StoreFrontData.getInstance_0().NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DynamicObjectData.staticGet_NAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(workFlowData.DATA).append_1(this.sqlTypeStrings.BLOB_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(workFlowData.NAME).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


