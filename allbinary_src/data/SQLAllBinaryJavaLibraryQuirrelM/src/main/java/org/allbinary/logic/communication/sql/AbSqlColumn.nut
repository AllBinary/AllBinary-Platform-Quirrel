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

::AbSqlColumn <- class(::AbSqlTable) {
    static jclassname = "AbSqlColumn";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    logUtil = null;
    LARGEST_INT_VALUE_IN_COLUMN = null;
    METHOD_GET_LARGETS_INTEGER_IN_COLUMN = null;
    METHOD_GET_COLUMN = null;
    METHOD_GET_COLUMN_WHERE = null;
    INVALID_RESULT = null;

    function initFields_AbSqlColumn() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.LARGEST_INT_VALUE_IN_COLUMN = "\nLargest Int Value in column: ";
        this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN = "getLargestIntegerInColumn";
        this.METHOD_GET_COLUMN = "getColumn";
        this.METHOD_GET_COLUMN_WHERE = "getColumnWhere";
        this.INVALID_RESULT = "-1";
    }
    

    function jinit_AbSqlColumn_1(databaseConnectionInfoInterface) {
        ::AbSqlTable.jinit_AbSqlTable_1.call(this, databaseConnectionInfoInterface);
        this.initFields_AbSqlColumn();
        return this;
    }
    

    function getLargestIntegerInColumnWhere_3(columnName, key, value) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT);
        stringBuffer.append_1(columnName);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        stringBuffer.append_1(key);
        stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_1(value);
        stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
        local sqlStatement = ::jcall(stringBuffer, "toString_0");
        try {
            local largest = 0;
            local rset = this.executeSQLStatement_1(sqlStatement);
            while (rset.next_0()) {
                local intValue = rset.getInt_1(columnName);
                if ((intValue > largest)) {
                    largest = intValue;
                }
            }
            local largestAsString = ::jcall(largest, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append_1(sqlStatement);
                stringBuffer.append_1(this.LARGEST_INT_VALUE_IN_COLUMN);
                stringBuffer.append_1(largestAsString);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN);
            }
            return largestAsString;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e);
            }
            return this.INVALID_RESULT;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getColumn_1(columnName) {
        local column = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT);
        stringBuffer.append_1(columnName);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        local sqlStatement = ::jcall(stringBuffer, "toString_0");
        try {
            local rset = this.executeSQLStatement_1(sqlStatement);
            while (rset.next_0()) {
                local field = ::jcall(rset.getObject_1(columnName), "toString_0");
                column.add_1(field);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append_1(sqlStatement);
                stringBuffer.append_1(this.sqlStrings.COLUMN_VALUE);
                stringBuffer.append_1(::jcall(column, "toString_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET_COLUMN);
            }
            return column;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_GET_COLUMN, e);
            }
            return column;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getColumnWhere_3(columnName, key, value) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT);
        stringBuffer.append_1(columnName);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        stringBuffer.append_1(key);
        stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_1(value);
        stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
        local sqlStatement = ::jcall(stringBuffer, "toString_0");
        local column = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local rset = null;
        local field = null;
        try {
            rset = this.executeSQLStatement_1(sqlStatement);
            while (rset.next_0()) {
                field = ::jcall(rset.getObject_1(columnName), "toString_0");
                column.add_1(field);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.sqlStrings.SQL_STATEMENT_LABEL);
                stringBuffer.append_1(sqlStatement);
                stringBuffer.append_1(this.sqlStrings.COLUMN_VALUE);
                stringBuffer.append_1(::jcall(column, "toString_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET_COLUMN_WHERE);
            }
            return column;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_GET_COLUMN_WHERE, e);
            }
            return column;
            } else {
                throw jcaught2;
            }
        }
    }
}


