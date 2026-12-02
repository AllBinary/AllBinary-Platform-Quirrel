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
// package org.allbinary.logic.communication.sql

::AbSqlTable <- class(::AbSqlBasic) {
    static jclassname = "AbSqlTable";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    logUtil = null;
    tableName = null;
    METHOD_CREATED_TABLE = null;
    METHOD_DROP_TABLE = null;
    TABLE_CREATION_SUCCESS = null;
    DROPPED_SUCCESS = null;

    function initFields_AbSqlTable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = null;
        this.METHOD_CREATED_TABLE = "createTable()";
        this.METHOD_DROP_TABLE = "dropTable()";
        this.TABLE_CREATION_SUCCESS = "Table Creation Successful: ";
        this.DROPPED_SUCCESS = " Dropped Successfully";
    }
    

    function jinit_AbSqlTable_1(databaseConnectionInfoInterface) {
        ::AbSqlBasic.jinit_AbSqlBasic_1.call(this, databaseConnectionInfoInterface);
        this.initFields_AbSqlTable();
        return this;
    }
    

    function setTableName_1(tableName) {
        this.tableName = tableName;
    }
    

    function getTableName_0() {
        return this.tableName;
    }
    

    function createTable_1(data) {
        try {
            this.executeSQLStatement_1(data);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((((this.TABLE_CREATION_SUCCESS + this.tableName) + " with statement: ") + data), this, this.METHOD_CREATED_TABLE);
            }
            return (this.tableName + this.sqlStrings.CREATE_RETURN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4(((("Table Creation Failed: " + this.tableName) + " with statement: ") + data), this, this.METHOD_CREATED_TABLE, e);
            }
            return (("Failed to Create " + this.tableName) + " table.");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function dropTable_0() {
        local sqlStatement = (this.sqlStrings.DROP_TABLE + this.tableName);
        try {
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((::jstr(this.SUCCESS_SQL_STATEMENT) + sqlStatement), this, this.METHOD_DROP_TABLE);
            }
            return (this.tableName + this.DROPPED_SUCCESS);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_DROP_TABLE, e);
            }
            return (("Failed to Drop " + this.tableName) + " table.");
            } else {
                throw jcaught1;
            }
        }
    }
}


