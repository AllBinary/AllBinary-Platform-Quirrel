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
// package org.allbinary.data.tables.user.quoterequest

::QuoteRequestEntity <- class(::AbSqlBean) {
    static jclassname = "QuoteRequestEntity";
    static jpackage = "org.allbinary.data.tables.user.quoterequest";
    static jinterfaces = " QuoteRequestEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_QuoteRequestEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "quoterequest";
    }
    

    function jinit_QuoteRequestEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_QuoteRequestEntity();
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
    

    function get_2(userName, id) {
        local row = ::StdUtil.getInstance_0().createHashMap_0();
        row.put_2(::UserData.staticGet_USERNAME(), userName);
        row.put_2(::QuoteRequestData.getInstance_0().ID, ::Integer.toString_1(id));
        local quoteRequestHashMap = ::AbSqlBean.getRow_1.call(this, row);
        if ((quoteRequestHashMap != null)) {
            return ::QuoteRequest().jinit_QuoteRequest_1(quoteRequestHashMap);
        } else {
            return null;
        }
    }
    

    function getIds_1(userName) {
        return ::AbSqlBean.getColumnWhere_3.call(this, ::QuoteRequestData.getInstance_0().ID, ::UserData.staticGet_USERNAME(), userName);
    }
    

    function deleteWhere_2(key, value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, key, value);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "deleteWhere");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "deleteWhere", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function createTableStatement_0() {
        local quoteRequestData = ::QuoteRequestData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START);
        stringBuffer.append_1(quoteRequestData.ID).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::UserData.staticGet_USERNAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(quoteRequestData.PROJECT_INFO);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(quoteRequestData.CUSTOMER_COMMENTS);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(quoteRequestData.BUDGET);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(quoteRequestData.TIMEFRAME);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(quoteRequestData.COMMENTS);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().TIMECREATED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().LASTMODIFIED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(quoteRequestData.ID);
        stringBuffer.append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        local result = ::jnewstring(::AbSqlBean.dropTable_0.call(this));
        return result;
    }
    

    function update_2(userName, updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::UserData.staticGet_USERNAME(), userName, updatedValues);
    }
}


