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

::AbSqlRow <- class(::AbSqlColumn) {
    static jclassname = "AbSqlRow";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    logUtil = null;
    EQUAL_QUOTE = null;
    ESCAPE_QUOTES = null;
    GET_ROW = null;
    METHOD_GET_ROW = null;
    METHOD_GET_ROWS = null;
    METHOD_GET_ALL_ROWS = null;
    METHOD_UPDATE_WHERE = null;
    METHOD_GET_ROWS_WHERE_BETWEEN = null;
    METHOD_DELETE_WHERE = null;
    ROW_VALUE_LABEL = null;
    ROW_VALUES_LABEL = null;
    NO_RESULTS_IN_RESULT_SET = null;
    COLUMN_NAME_LABEL = null;
    INSERT_END = null;

    function initFields_AbSqlRow() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.EQUAL_QUOTE = "=\"";
        this.ESCAPE_QUOTES = "\\\"";
        this.GET_ROW = "Row Value: ";
        this.METHOD_GET_ROW = "getRow()";
        this.METHOD_GET_ROWS = "getRows()";
        this.METHOD_GET_ALL_ROWS = "getAllRows()";
        this.METHOD_UPDATE_WHERE = "updateWhere()";
        this.METHOD_GET_ROWS_WHERE_BETWEEN = "getRowsWhereBetween()";
        this.METHOD_DELETE_WHERE = "deleteWhere()";
        this.ROW_VALUE_LABEL = "Row Value: ";
        this.ROW_VALUES_LABEL = "Row Values: ";
        this.NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet";
        this.COLUMN_NAME_LABEL = "columnName: ";
        this.INSERT_END = "')";
    }
    

    function jinit_AbSqlRow_1(databaseConnectionInfoInterface) {
        ::AbSqlColumn.jinit_AbSqlColumn_1.call(this, databaseConnectionInfoInterface);
        this.initFields_AbSqlRow();
        return this;
    }
    

    function getValue_1(value) {
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", value)) {
            return this.stringUtil.EMPTY_STRING;
        } else {
            return value;
        }
    }
    

    function updateWhere_3(key, value, updatedKeyValuePairs) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.UPDATE);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.SET);
        try {
            local keyArray = updatedKeyValuePairs.keySet_0().toArray_0();
            local size = keyArray.len();
            for (local i = 0; (i < size); i++) {
                local columnName = ::jcall(keyArray[i], "toString_0");
                stringBuffer.append_1(this.commonSeps.SPACE);
                stringBuffer.append_1(columnName);
                stringBuffer.append_1(this.EQUAL_QUOTE);
                local columnValue = updatedKeyValuePairs.get_1(columnName);
                if ((columnValue == null)) {
                    columnValue = this.stringUtil.EMPTY_STRING;
                } else {
                    columnValue = ::Replace().jinit_Replace_2(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES).all_1(columnValue);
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
                this.logUtil.putF_3((::jstr(this.SUCCESS_SQL_STATEMENT) + sqlStatement), this, this.METHOD_UPDATE_WHERE);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_UPDATE_WHERE, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function updateWhere_2(whereKeyValuePairs, updatedKeyValuePairs) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.UPDATE);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.SET);
        try {
            local keyArray = updatedKeyValuePairs.keySet_0().toArray_0();
            local size = keyArray.len();
            for (local i = 0; (i < size); i++) {
                local columnName = ::jcall(keyArray[i], "toString_0");
                stringBuffer.append_1(this.commonSeps.SPACE);
                stringBuffer.append_1(columnName);
                stringBuffer.append_1(this.EQUAL_QUOTE);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.COLUMN_NAME_LABEL + columnName), this, this.METHOD_UPDATE_WHERE);
                }
                local columnValue = updatedKeyValuePairs.get_1(columnName);
                if ((columnValue == null)) {
                    columnValue = this.stringUtil.EMPTY_STRING;
                } else {
                    columnValue = ::Replace().jinit_Replace_2(this.sqlStrings.CLOSE_QUOTE, this.ESCAPE_QUOTES).all_1(columnValue);
                }
                stringBuffer.append_1(this.getValue_1(columnValue));
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                if ((i < ::jint(size - 1))) {
                    stringBuffer.append_1(this.commonSeps.COMMA);
                }
            }
            stringBuffer.append_1(this.sqlStrings.WHERE);
            local set = whereKeyValuePairs.keySet_0();
            local keyArray2 = set.toArray_0();
            local size2 = keyArray2.len();
            for (local i = 0; (i < size2); i++) {
                local key = keyArray2[i];
                local value = whereKeyValuePairs.get_1(key);
                {
                    stringBuffer.append_1(key);
                    stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
                    stringBuffer.append_1(this.getValue_1(value));
                    stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                    if ((i < ::jint(size2 - 1))) {
                        stringBuffer.append_1(this.sqlStrings.AND);
                    }
                }
            }
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((::jstr(this.SUCCESS_SQL_STATEMENT) + sqlStatement), this, this.METHOD_UPDATE_WHERE);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_UPDATE_WHERE, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function deleteWhere_2(key, value) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.DELETE);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        stringBuffer.append_1(key);
        stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_1(value);
        stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
        try {
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((::jstr(this.SUCCESS_SQL_STATEMENT) + sqlStatement), this, this.METHOD_DELETE_WHERE);
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + ::jcall(stringBuffer, "toString_0")), this, this.METHOD_DELETE_WHERE, e);
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function deleteWhere_1(keysAndValues) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.DELETE);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        try {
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
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((::jstr(this.SUCCESS_SQL_STATEMENT) + sqlStatement), this, this.METHOD_DELETE_WHERE);
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + ::jcall(stringBuffer, "toString_0")), this, this.METHOD_DELETE_WHERE, e);
            }
            } else {
                throw jcaught3;
            }
        }
    }
    

    function insert_1(values) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.INSERT_INTO);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.VALUES);
        try {
            for (local i = 0; (i < ::jint(values.size_0() - 1)); i++) {
                local value = this.getValue_1(values.get_1(i));
                value = ::Replace().jinit_Replace_2(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE).all_1(value);
                stringBuffer.append_1(value);
                stringBuffer.append_1(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
            }
            local value = this.getValue_1(values.get_1(::jint(values.size_0() - 1)));
            value = ::Replace().jinit_Replace_2(this.sqlStrings.ESCAPE, this.sqlStrings.DOUBLE_ESCAPE).all_1(value);
            stringBuffer.append_1(value);
            stringBuffer.append_1(this.INSERT_END);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            this.executeSQLStatement_1(sqlStatement);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((::jstr(this.SUCCESS_SQL_STATEMENT) + sqlStatement), this, this.INSERT);
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + ::jcall(stringBuffer, "toString_0")), this, this.INSERT, e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getRow_1(keysAndValues) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        try {
            local result = null;
            local set = keysAndValues.keySet_0();
            local keyArray = set.toArray_0();
            local size = keyArray.len();
            for (local index = 0; (index < size); index++) {
                local key = keyArray[index];
                local value = ::jnewstring(keysAndValues.get_1(key));
                stringBuffer.append_1(key);
                stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_1(this.getValue_1(value));
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                if ((index < ::jint(size - 1))) {
                    stringBuffer.append_1(this.sqlStrings.AND);
                }
            }
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.sqlStrings.SQL_STATEMENT_LABEL + sqlStatement), this, this.METHOD_GET_ROW);
            }
            local rset = this.executeSQLStatement_1(sqlStatement);
            local resultSetMetaData = rset.getMetaData_0();
            while (rset.next_0()) {
                result = this.stdUtil.createHashMap_0();
                local columnCount = resultSetMetaData.getColumnCount_0();
                for (local index = 1; (index <= columnCount); index += (index != 2147483647 ? 1 : -4294967295)) {
                    local columnName = resultSetMetaData.getColumnName_1(index);
                    local field = rset.getString_1(columnName);
                    result.put_2(columnName, field);
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.ROW_VALUE_LABEL + ::jcall(result, "toString_0")), this, this.METHOD_GET_ROW);
                }
                return result;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.putF_3(this.NO_RESULTS_IN_RESULT_SET, this, this.METHOD_GET_ROW);
            }
            return null;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_GET_ROW, e);
            }
            return null;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function getRows_1(keysAndValues) {
        return this.getRows_2(keysAndValues, ::StringUtil.getInstance_0().EMPTY_STRING);
    }
    

    function getRows_2(keysAndValues, more) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        try {
            local rows = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local set = keysAndValues.keySet_0();
            local keyArray = set.toArray_0();
            local size = keyArray.len();
            for (local index = 0; (index < size); index++) {
                local key = keyArray[index];
                local value = ::jnewstring(keysAndValues.get_1(key));
                stringBuffer.append_1(key);
                stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_1(this.getValue_1(value));
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                if ((index < ::jint(size - 1))) {
                    stringBuffer.append_1(this.sqlStrings.AND);
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.sqlStrings.SQL_STATEMENT_LABEL + ::jstr(stringBuffer)), this, this.METHOD_GET_ROWS);
            }
            stringBuffer.append_1(more);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            local rset = this.executeSQLStatement_1(sqlStatement);
            local resultSetMetaData = rset.getMetaData_0();
            while (rset.next_0()) {
                local result = this.stdUtil.createHashMap_0();
                local columnCount = resultSetMetaData.getColumnCount_0();
                for (local index = 1; (index <= columnCount); index += (index != 2147483647 ? 1 : -4294967295)) {
                    local columnName = resultSetMetaData.getColumnName_1(index);
                    local field = rset.getString_1(columnName);
                    result.put_2(columnName, field);
                }
                local resultAsString = ::jcall(result, "toString_0");
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.GET_ROW + resultAsString), this, this.METHOD_GET_ROWS);
                }
                rows.add_1(result);
            }
            return rows;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_GET_ROWS, e);
            }
            return null;
            } else {
                throw jcaught6;
            }
        }
    }
    

    function getAllRows_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_1(this.getTableName_0());
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.sqlStrings.SQL_STATEMENT_LABEL + ::jstr(stringBuffer)), this, this.METHOD_GET_ALL_ROWS);
            }
            local rows = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            local rset = this.executeSQLStatement_1(sqlStatement);
            local resultSetMetaData = rset.getMetaData_0();
            while (rset.next_0()) {
                local result = this.stdUtil.createHashMap_0();
                local columnCount = resultSetMetaData.getColumnCount_0();
                for (local index = 1; (index <= columnCount); index += (index != 2147483647 ? 1 : -4294967295)) {
                    local columnName = resultSetMetaData.getColumnName_1(index);
                    local field = rset.getString_1(columnName);
                    result.put_2(columnName, field);
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.ROW_VALUES_LABEL + ::jcall(result, "toString_0")), this, this.METHOD_GET_ALL_ROWS);
                }
                rows.add_1(result);
            }
            return rows;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_GET_ALL_ROWS, e);
            }
            return null;
            } else {
                throw jcaught7;
            }
        }
    }
    

    function getRowsWhereBetween_4(whereKeyValuePairs, betweenColumn, smallest, largest) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_1(this.getTableName_0());
        try {
            local rows = ::BasicArrayListD().jinit_BasicArrayListD_0();
            stringBuffer.append_1(this.sqlStrings.WHERE);
            local set = whereKeyValuePairs.keySet_0();
            local key = null;
            local value = null;
            local keyArray = set.toArray_0();
            local size = keyArray.len();
            for (local index = 0; (index < size); index++) {
                key = keyArray[index];
                value = whereKeyValuePairs.get_1(key);
                stringBuffer.append_1(key);
                stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_1(this.getValue_1(value));
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                stringBuffer.append_1(this.sqlStrings.AND);
            }
            stringBuffer.append_1(betweenColumn);
            stringBuffer.append_1(this.sqlStrings.MORE_THAN_QUOTE);
            stringBuffer.append_1(smallest);
            stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
            stringBuffer.append_1(this.sqlStrings.AND);
            stringBuffer.append_1(betweenColumn);
            stringBuffer.append_1(this.sqlStrings.LESS_THAN_QUOTE);
            stringBuffer.append_1(largest);
            stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.sqlStrings.SQL_STATEMENT_LABEL + sqlStatement), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            local rset = this.executeSQLStatement_1(sqlStatement);
            local resultSetMetaData = rset.getMetaData_0();
            local result = null;
            local columnNames = null;
            local columnCount = 0;
            local columnName = null;
            local field = null;
            while (rset.next_0()) {
                result = this.stdUtil.createHashMap_0();
                columnNames = ::BasicArrayListD().jinit_BasicArrayListD_0();
                columnCount = resultSetMetaData.getColumnCount_0();
                for (local index = 1; (index <= columnCount); index += (index != 2147483647 ? 1 : -4294967295)) {
                    columnName = resultSetMetaData.getColumnName_1(index);
                    field = rset.getString_1(columnName);
                    result.put_2(columnName, field);
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.ROW_VALUE_LABEL + ::jcall(result, "toString_0")), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                rows.add_1(result);
            }
            return rows;
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e);
            }
            return null;
            } else {
                throw jcaught8;
            }
        }
    }
    

    function getRowsWhereBetween_3(betweenColumn, smallest, largest) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT_ALL_FROM);
        stringBuffer.append_1(this.getTableName_0());
        try {
            local rows = ::BasicArrayListD().jinit_BasicArrayListD_0();
            stringBuffer.append_1(this.sqlStrings.WHERE);
            stringBuffer.append_1(betweenColumn);
            stringBuffer.append_1(this.sqlStrings.MORE_THAN_QUOTE);
            stringBuffer.append_1(smallest);
            stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
            stringBuffer.append_1(this.sqlStrings.AND);
            stringBuffer.append_1(betweenColumn);
            stringBuffer.append_1(this.sqlStrings.LESS_THAN_QUOTE);
            stringBuffer.append_1(largest);
            stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.sqlStrings.SQL_STATEMENT_LABEL + sqlStatement), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
            }
            local rset = this.executeSQLStatement_1(sqlStatement);
            local resultSetMetaData = rset.getMetaData_0();
            local columnName = null;
            local field = null;
            local result = null;
            local columnNames = null;
            local columnCount = 0;
            while (rset.next_0()) {
                result = this.stdUtil.createHashMap_0();
                columnNames = ::BasicArrayListD().jinit_BasicArrayListD_0();
                columnCount = resultSetMetaData.getColumnCount_0();
                for (local index = 1; (index <= columnCount); index += (index != 2147483647 ? 1 : -4294967295)) {
                    columnName = resultSetMetaData.getColumnName_1(index);
                    field = rset.getString_1(columnName);
                    result.put_2(columnName, field);
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.ROW_VALUE_LABEL + ::jcall(result, "toString_0")), this, this.METHOD_GET_ROWS_WHERE_BETWEEN);
                }
                rows.add_1(result);
            }
            return rows;
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((this.FAILED_SQL_STATEMENT + stringBuffer), this, this.METHOD_GET_ROWS_WHERE_BETWEEN, e);
            }
            return null;
            } else {
                throw jcaught9;
            }
        }
    }
}


