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

::InitSql <- class(::JObject) {
    static jclassname = "InitSql";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    stringUtil = null;
    commonSeps = null;
    sqlTypeStrings = null;
    sqlStrings = null;
    stdUtil = null;
    INSERT = null;
    UPDATE = null;
    databaseConnectionInfoInterface = null;
    userid = null;
    password = null;
    tableName = null;
    conn = null;
    useridAndPassword = false;
    SUCCESS_SQL_STATEMENT = null;
    FAILED_SQL_STATEMENT = null;
    INIT_SQL = null;
    commonStrings = null;
    EQUAL_QUOTE = null;
    METHOD_GET_ROW = null;
    METHOD_UPDATE_WHERE = null;
    ROW_VALUE_LABEL = null;
    NO_RESULTS_IN_RESULT_SET = null;
    INSERT_END = null;

    function initFields_InitSql() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.sqlTypeStrings = ::SqlTypeStrings.getInstance_0();
        this.sqlStrings = ::SqlStrings.getInstance_0();
        this.stdUtil = ::StdUtil.getInstance_0();
        this.INSERT = "insert";
        this.UPDATE = "update";
        this.databaseConnectionInfoInterface = null;
        this.userid = null;
        this.password = null;
        this.tableName = null;
        this.conn = null;
        this.useridAndPassword = false;
        this.SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: ";
        this.FAILED_SQL_STATEMENT = "Failed\nSQL Statement: ";
        this.INIT_SQL = "InitSql";
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.EQUAL_QUOTE = "=\"";
        this.METHOD_GET_ROW = "getRow()";
        this.METHOD_UPDATE_WHERE = "updateWhere()";
        this.ROW_VALUE_LABEL = "Row Value: ";
        this.NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet";
        this.INSERT_END = "')";
    }
    

    function jinit_InitSql_1(databaseConnectionInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitSql();
        this.setDatabaseConnectionInfoInterface_1(databaseConnectionInfoInterface);
        return this;
    }
    

    function setTable_1(tableName) {
        this.tableName = tableName;
    }
    

    function setDatabaseConnectionInfoInterface_1(databaseConnectionInfoInterface) {
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface;
    }
    

    function createTable_1(tableData) {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Creating Table: ");
            stringBuffer.append_1(tableData);
            ::PreLogUtil.put_3(::jcall(stringBuffer, "toString_0"), this.INIT_SQL, "createTable()");
            this.executeSQLStatement_1(tableData);
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.INIT_SQL, "createTable()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function dropTable_0() {
        local sqlStatement = (this.sqlStrings.DROP_TABLE + this.tableName);
        try {
            this.executeSQLStatement_1(sqlStatement);
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.INIT_SQL, "dropTables()", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getRow_1(keysAndValues) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.WHERE);
        try {
            local result = null;
            local set = keysAndValues.keySet_0();
            local keyArray = set.toArray_0();
            local size = keyArray.len();
            for (local i = 0; (i < size); i++) {
                local key = keyArray[i];
                local value = ::jnewstring(keysAndValues.get_1(key));
                stringBuffer.append_1(key);
                stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_1(this.getValue_1(value));
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                if ((i < ::jint(size - 1))) {
                    stringBuffer.append_1(this.sqlStrings.AND);
                }
            }
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                ::PreLogUtil.put_3((this.sqlStrings.SQL_STATEMENT_LABEL + sqlStatement), this.INIT_SQL, this.METHOD_GET_ROW);
            }
            local rset = this.executeSQLStatement_1(sqlStatement);
            local resultSetMetaData = rset.getMetaData_0();
            while (rset.next_0()) {
                result = this.stdUtil.createHashMap_0();
                local columnCount = resultSetMetaData.getColumnCount_0();
                for (local index = 1; (index <= columnCount); index++) {
                    local columnName = resultSetMetaData.getColumnName_1(index);
                    local field = rset.getString_1(columnName);
                    result.put_2(columnName, field);
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    ::PreLogUtil.put_3((this.ROW_VALUE_LABEL + ::jcall(result, "toString_0")), this.INIT_SQL, this.METHOD_GET_ROW);
                }
                return result;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.put_3(this.NO_RESULTS_IN_RESULT_SET, this.INIT_SQL, this.METHOD_GET_ROW);
            }
            return null;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4((this.FAILED_SQL_STATEMENT + ::jstr(stringBuffer)), this.INIT_SQL, this.METHOD_GET_ROW, e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function updateWhere_3(key, value, updatedKeyValuePairs) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.UPDATE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.SET);
        try {
            local columnArray = updatedKeyValuePairs.keySet_0().toArray_0();
            local size = columnArray.len();
            for (local i = 0; (i < size); i++) {
                local columnName = ::jcall(columnArray[i], "toString_0");
                stringBuffer.append_1(this.commonSeps.SPACE);
                stringBuffer.append_1(columnName);
                stringBuffer.append_1(this.EQUAL_QUOTE);
                local columnValue = updatedKeyValuePairs.get_1(columnName);
                if ((columnValue == null)) {
                    columnValue = this.stringUtil.EMPTY_STRING;
                } else {
                }
                stringBuffer.append_1(this.getValue_1(columnValue));
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                if ((i < ::jint(size - 1))) {
                    stringBuffer.append_1(this.commonSeps.COMMA);
                }
            }
            stringBuffer.append_1(this.sqlStrings.WHERE);
            stringBuffer.append_1(key);
            stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append_1(this.getValue_1(value));
            stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                ::PreLogUtil.put_3((this.SUCCESS_SQL_STATEMENT + sqlStatement), this.INIT_SQL, this.METHOD_UPDATE_WHERE);
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4((this.FAILED_SQL_STATEMENT + ::jstr(stringBuffer)), this.INIT_SQL, this.METHOD_UPDATE_WHERE, e);
            }
            } else {
                throw jcaught3;
            }
        }
    }
    

    function insert_1(values) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.INSERT_INTO);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.VALUES);
        try {
            local size = values.size_0();
            for (local i = 0; (i < ::jint(size - 1)); i++) {
                local value = this.getValue_1(values.get_1(i));
                stringBuffer.append_1(value);
                stringBuffer.append_1(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
            }
            local value = this.getValue_1(values.get_1(::jint(values.size_0() - 1)));
            stringBuffer.append_1(value);
            stringBuffer.append_1(this.INSERT_END);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                ::PreLogUtil.put_3((this.SUCCESS_SQL_STATEMENT + sqlStatement), this.INIT_SQL, this.INSERT);
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4((this.FAILED_SQL_STATEMENT + ::jcall(stringBuffer, "toString_0")), this.INIT_SQL, this.INSERT, e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getValue_1(value) {
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", value)) {
            return this.stringUtil.EMPTY_STRING;
        } else {
            return value;
        }
    }
    

    function executeSQLStatement_1(statement) {
        try {
            if ((this.conn == null)) {
                this.initialize_0();
            }
            local stmt = this.conn.createStatement_0();
            stmt.execute_1(statement);
            local rset = stmt.getResultSet_0();
            stmt.close_0();
            return rset;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "SQLException")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.INIT_SQL, "executeSQLStatement()", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.INIT_SQL, "executeSQLStatement()", e);
            }
            throw e;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function createConnection_0() {
        try {
            if ((this.useridAndPassword == true)) {
                this.conn = ::DriverManager.getConnection_3(this.databaseConnectionInfoInterface.getUrl_0(), this.userid, this.password);
            } else {
                this.conn = ::DriverManager.getConnection_1(this.databaseConnectionInfoInterface.getUrl_0());
            }
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "SQLException")) {
                local se = jcaught6;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.INIT_SQL, "createConnection()", se);
            throw se;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function initialize_0() {
        try {
            try {
                local jdbcDriver = this.databaseConnectionInfoInterface.getJdbcDriver_0();
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Loading DbConnnectionInfo: ").append_1(::jcall(::jgetclass(this.databaseConnectionInfoInterface), "getName_0")).append_1(" Driver: ").append_1(jdbcDriver), "toString_0"), this.INIT_SQL, "initialize()");
                ::Class.forName_1(jdbcDriver).newInstance_0();
            } catch (jcaught8v) {
                local jcaught8 = ::jcatch(jcaught8v);
                if (::jinstanceof(jcaught8, "Exception")) {
                    local e = jcaught8;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                    ::PreLogUtil.putOE_4(("LoadDriver Failed: " + this.databaseConnectionInfoInterface.getJdbcDriver_0()), this.INIT_SQL, "initialize()", e);
                }
                throw e;
                } else {
                    throw jcaught8;
                }
            }
            if (((this.userid == null) && (this.password == null))) {
                this.useridAndPassword = true;
            }
            this.createConnection_0();
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local se = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this.INIT_SQL, "initialize()", se);
            }
            throw se;
            } else {
                throw jcaught7;
            }
        }
    }
    

    function getDatabaseConnectionInfoInterface_0() {
        return this.databaseConnectionInfoInterface;
    }
}


