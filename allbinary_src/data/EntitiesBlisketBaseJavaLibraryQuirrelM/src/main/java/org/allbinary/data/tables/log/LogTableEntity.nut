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
// package org.allbinary.data.tables.log

::LogTableEntity <- class(::AbSqlBean) {
    static jclassname = "LogTableEntity";
    static jpackage = "org.allbinary.data.tables.log";
    static jinterfaces = " LogTableEntityInterface ";
    tableName = null;

    function initFields_LogTableEntity() {
        this.tableName = "log";
    }
    

    function jinit_LogTableEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::LogDbInitInfo().jinit_LogDbInitInfo_0());
        this.initFields_LogTableEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function createTableStatement_0() {
        local abeHttpRequestInfoData = ::AbeHttpRequestInfoData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(this.sqlStrings.ID).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.HTTP_USER_AGENT).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.REMOTE_HOST).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(abeHttpRequestInfoData.REMOTE_ADDRESS).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.REQUEST_FILE_PATH).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(abeHttpRequestInfoData.REMOTE_PORT).append_1(this.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(this.sqlStrings.ID).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function deleteWhere_2(key, value) {
        ::AbSqlBean.deleteWhere_2.call(this, key, value);
    }
    

    function insert_1(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


