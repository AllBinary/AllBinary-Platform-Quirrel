/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql

::AbDatabaseManagement <- class(::AbSqlBean) {
    static jclassname = "AbDatabaseManagement";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    sqlCommandLog = null;
    GRANT_ALL = null;
    DOT_STAR = null;
    TO = null;
    AT_LOCALHOST = null;
    IDENTIFIED_BY = null;
    WITH_GRANT_OPTION = null;
    FAILED = null;
    GET_HOST_NAME = null;
    METHOD_ADD_USER = null;
    METHOD_ADD_USERS = null;
    METHOD_ADD_DB = null;
    METHOD_ADD_DATABASES = null;
    METHOD_ADD_TABLES = null;
    UNABLE_TO_CREATE_USER = null;
    UNABLE_TO_CREATE_DATABASE = null;
    UNABLE_TO_CREATE_TABLES = null;
    ADD_TABLES_RESULTS_LABEL = null;

    function initFields_AbDatabaseManagement() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.sqlCommandLog = ::StringMaker().jinit_StringMaker_0();
        this.GRANT_ALL = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ";
        this.DOT_STAR = ".*";
        this.TO = " TO ";
        this.AT_LOCALHOST = "@localhost";
        this.IDENTIFIED_BY = " IDENTIFIED BY '";
        this.WITH_GRANT_OPTION = "' WITH GRANT OPTION";
        this.FAILED = "Failed";
        this.GET_HOST_NAME = "getHostName()";
        this.METHOD_ADD_USER = "addUser()";
        this.METHOD_ADD_USERS = "addUsers()";
        this.METHOD_ADD_DB = "addDb()";
        this.METHOD_ADD_DATABASES = "addDatabases()";
        this.METHOD_ADD_TABLES = "addTables()";
        this.UNABLE_TO_CREATE_USER = "Unable to Create User: ";
        this.UNABLE_TO_CREATE_DATABASE = "Unable to Create Database: ";
        this.UNABLE_TO_CREATE_TABLES = "Unable to Create Tables";
        this.ADD_TABLES_RESULTS_LABEL = "Add Table Results: ";
    }
    

    // jquirrel overload: DatabaseConnectionInfoInterface
    function jinit_AbDatabaseManagement_1(databaseConnectionInfoInterface) {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, databaseConnectionInfoInterface);
        this.initFields_AbDatabaseManagement();
        return this;
    }
    

    // jquirrel overload: DbConnectionInfo
    // Quirrel: jinit_AbDatabaseManagement_1 (connectionInfo) left out: Java overloads with the same arity and the same body as the jinit_AbDatabaseManagement_1 above (Quirrel rejects a duplicate class member)
    

    function getHostName_0() {
        try {
            local addr = ::InetAddress.getLocalHost_0();
            return addr.getHostName_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.FAILED, this, this.GET_HOST_NAME, e);
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addDbUser_4(hostName, db, userName, password) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.GRANT_ALL);
        stringBuffer.append_1(db);
        stringBuffer.append_1(this.DOT_STAR);
        stringBuffer.append_1(this.TO);
        stringBuffer.append_1(userName);
        stringBuffer.append_1(hostName);
        stringBuffer.append_1(this.IDENTIFIED_BY);
        stringBuffer.append_1(password);
        stringBuffer.append_1(this.WITH_GRANT_OPTION);
        local sqlStatement = ::jcall(stringBuffer, "toString_0");
        this.sqlCommandLog.append_1(sqlStatement);
        this.sqlCommandLog.append_1(this.commonSeps.NEW_LINE);
        ::AbSqlBean.executeSQLStatement_1.call(this, sqlStatement);
        return true;
    }
    

    function addDbUser_3(db, userName, password) {
        try {
            this.addDbUser_4(this.AT_LOCALHOST, db, userName, password);
            local hostName = this.getHostName_0();
            if ((hostName != null)) {
                this.addDbUser_4(hostName, db, userName, password);
            }
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4((this.UNABLE_TO_CREATE_USER + userName), this, this.METHOD_ADD_USER, e);
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function addDb_1(db) {
        try {
            local sqlStatement = (this.sqlStrings.CREATE_DATABASE + db);
            this.sqlCommandLog.append_1(sqlStatement);
            this.sqlCommandLog.append_1(this.commonSeps.NEW_LINE);
            ::AbSqlBean.executeSQLStatement_1.call(this, sqlStatement);
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4((this.UNABLE_TO_CREATE_DATABASE + db), this, this.METHOD_ADD_DB, e);
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
}


