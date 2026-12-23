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

::AbSqlBasic <- class(::JObject) {
    static jclassname = "AbSqlBasic";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    logUtil = null;
    sqlConnectionPool = null;
    databaseConnectionInfoInterface = null;
    connectAttemptCounter = 0;
    conn = null;
    stringUtil = null;
    commonStrings = null;
    commonSeps = null;
    stdUtil = null;
    sqlTypeStrings = null;
    sqlStrings = null;
    INSERT = null;
    UPDATE = null;
    FAILED_SQL_STATEMENT = null;
    SUCCESS_SQL_STATEMENT = null;
    METHOD_EXECUTED_SQL_STATEMENT = null;
    METHOD_CREATE = null;
    DATABASE_CREATED_LABEL = null;
    DATABASE_CREATION_FAILED_LABEL = null;
    SQL_CONNECTION_FAILED = null;
    SQL_CONNECTION_RETRYING = null;
    SQL_CONNECTION_RETRY = null;
    METHOD_CREATE_CONNECTION = null;
    METHOD_INITIALIZE = null;
    LOAD_JDBC_DRIVER_FAILED_LABEL = null;

    function initFields_AbSqlBasic() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.sqlConnectionPool = ::SqlConnectionPool.getInstance_0();
        ;
        ;
        ;
        this.stringUtil = ::StringUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.stdUtil = ::StdUtil.getInstance_0();
        this.sqlTypeStrings = ::SqlTypeStrings.getInstance_0();
        this.sqlStrings = ::SqlStrings.getInstance_0();
        this.INSERT = "insert";
        this.UPDATE = "update";
        this.FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
        this.SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
        this.METHOD_EXECUTED_SQL_STATEMENT = "executedSQLStatement";
        this.METHOD_CREATE = "create";
        this.DATABASE_CREATED_LABEL = "Database Created: ";
        this.DATABASE_CREATION_FAILED_LABEL = "Database Creation Failed: ";
        this.SQL_CONNECTION_FAILED = "SQL Connection Failed";
        this.SQL_CONNECTION_RETRYING = "SQL Connection Retrying";
        this.SQL_CONNECTION_RETRY = "SQL Connection Retry";
        this.METHOD_CREATE_CONNECTION = "createConnection()";
        this.METHOD_INITIALIZE = "initialize";
        this.LOAD_JDBC_DRIVER_FAILED_LABEL = "Load JDBC Driver Failed: ";
    }
    

    function jinit_AbSqlBasic_1(databaseConnectionInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbSqlBasic();
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
        this.connectAttemptCounter = 0;
        this.conn = null;
        return this;
    }
    

    function executeSQLStatement_1(statement) {
        try {
            this.initialize_0();
            local stmt = this.conn.createStatement_0();
            stmt.execute_1(statement);
            local rset = stmt.getResultSet_0();
            stmt.close_0();
            local tempConnection = this.conn;
            this.conn = null;
            this.sqlConnectionPool.add_2(this.getDatabaseConnectionInfoInterface_0().getUrl_0(), tempConnection);
            return rset;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "SQLException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + statement), this, this.METHOD_EXECUTED_SQL_STATEMENT, e);
            }
            this.conn.close_0();
            this.conn = null;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function create_1(databaseName) {
        try {
            this.executeSQLStatement_1((this.sqlStrings.CREATE_DATABASE + databaseName));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.DATABASE_CREATED_LABEL + databaseName), this, this.METHOD_CREATE);
            }
            return (databaseName + this.sqlStrings.CREATE_RETURN);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.DATABASE_CREATION_FAILED_LABEL + databaseName), this, this.METHOD_CREATE, e);
            }
            return (this.DATABASE_CREATION_FAILED_LABEL + databaseName);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function createConnection_0() {
        try {
            this.conn = this.sqlConnectionPool.get_1(this.getDatabaseConnectionInfoInterface_0().getUrl_0());
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "SQLException")) {
                local se = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4(this.SQL_CONNECTION_RETRYING, this, this.METHOD_CREATE_CONNECTION, se);
            }
            try {
                ::Thread.currentThread_0().sleep_1(2000);
                if ((this.connectAttemptCounter < 10)) {
                    this.connectAttemptCounter += (this.connectAttemptCounter != 2147483647 ? 1 : -4294967295);
                    this.initialize_0();
                }
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                    this.logUtil.put_4((this.SQL_CONNECTION_RETRY + se.getMessage_0()), this, this.METHOD_CREATE_CONNECTION, e);
                }
                } else {
                    throw jcaught3;
                }
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function initialize_0() {
        try {
            {
                try {
                    local loader = ::Thread.currentThread_0().getContextClassLoader_0();
                    local jdbcDriverClass = loader.loadClass_1(this.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0());
                    ::jcall(jdbcDriverClass, "newInstance_0");
                } catch (jcaught5v) {
                    local jcaught5 = ::jcatch(jcaught5v);
                    if (::jinstanceof(jcaught5, "Exception")) {
                        local e = jcaught5;
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                        this.logUtil.put_4((this.LOAD_JDBC_DRIVER_FAILED_LABEL + this.getDatabaseConnectionInfoInterface_0().getJdbcDriver_0()), this, this.METHOD_INITIALIZE, e);
                    }
                    } else {
                        throw jcaught5;
                    }
                }
            }
            this.createConnection_0();
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local se = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4(this.SQL_CONNECTION_FAILED, this, this.METHOD_INITIALIZE, se);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getDatabaseConnectionInfoInterface_0() {
        return this.databaseConnectionInfoInterface;
    }
    

    function setDatabaseConnectionInfoInterface_1(databaseConnectionInfoInterface) {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
    }
}


