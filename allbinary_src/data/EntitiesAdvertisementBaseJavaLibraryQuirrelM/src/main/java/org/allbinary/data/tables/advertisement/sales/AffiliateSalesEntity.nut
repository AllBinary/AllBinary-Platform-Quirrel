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
// package org.allbinary.data.tables.advertisement.sales

::AffiliateSalesEntity <- class(::AbSqlBean) {
    static jclassname = "AffiliateSalesEntity";
    static jpackage = "org.allbinary.data.tables.advertisement.sales";
    static jinterfaces = " AffiliateSalesEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_AffiliateSalesEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "affiliate";
    }
    

    function jinit_AffiliateSalesEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_AffiliateSalesEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function delete_1(value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, ::StoreFrontData.getInstance_0().NAME, value);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function createTableStatement_0() {
        local entryData = ::EntryData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(entryData.ID).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::StoreFrontData.getInstance_0().NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::GroupData.staticGet_NAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DynamicObjectData.staticGet_NAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(entryData.ID).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        local returnStr = ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
        return returnStr;
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::EntryData.getInstance_0().ID, updatedValues.get_1(::EntryData.getInstance_0().ID), updatedValues);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function insert_1(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }
}


