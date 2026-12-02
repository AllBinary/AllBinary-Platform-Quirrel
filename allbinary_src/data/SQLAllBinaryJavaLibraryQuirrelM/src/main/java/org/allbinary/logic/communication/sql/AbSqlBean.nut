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

::AbSqlBean <- class(::AbSqlRow) {
    static jclassname = "AbSqlBean";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    logUtil = null;
    METHOD_GET_FIELD = null;
    METHOD_IS_SUBSET_OF_ENTRY = null;

    function initFields_AbSqlBean() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.METHOD_GET_FIELD = "getField";
        this.METHOD_IS_SUBSET_OF_ENTRY = "isSubsetOfEntry";
    }
    

    function jinit_AbSqlBean_1(databaseConnectionInfoInterface) {
        ::AbSqlRow.jinit_AbSqlRow_1.call(this, databaseConnectionInfoInterface);
        this.initFields_AbSqlBean();
        return this;
    }
    

    function getField_3(key, value, requestedField) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT);
        stringBuffer.append_1(requestedField);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        stringBuffer.append_1(key);
        stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
        stringBuffer.append_1(value);
        stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
        local sqlStatement = ::jcall(stringBuffer, "toString_0");
        try {
            local field = this.stringUtil.EMPTY_STRING;
            local rset = this.executeSQLStatement_1(sqlStatement);
            while (rset.next_0()) {
                field = rset.getString_1(requestedField);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append_1(sqlStatement);
                    stringBuffer.append_1(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append_1(field);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET_FIELD);
                }
                return field;
            }
            return null;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_GET_FIELD, e);
            }
            return (::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getField_2(keysAndValues, requestedField) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT);
        stringBuffer.append_1(requestedField);
        stringBuffer.append_1(this.sqlStrings.FROM);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.WHERE);
        try {
            local field = this.stringUtil.EMPTY_STRING;
            local set = keysAndValues.keySet_0();
            local keyArray = set.toArray_0();
            local size = keyArray.len();
            local key = null;
            local value = null;
            for (local i = 0; (i < size); i++) {
                key = keyArray[i];
                value = ::jnewstring(keysAndValues.get_1(key));
                stringBuffer.append_1(key);
                stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
                stringBuffer.append_1(value);
                stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
                if ((i < ::jint(size - 1))) {
                    stringBuffer.append_1(this.sqlStrings.AND);
                }
            }
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            local rset = this.executeSQLStatement_1(sqlStatement);
            while (rset.next_0()) {
                field = rset.getString_1(requestedField);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1(this.sqlStrings.SQL_STATEMENT_LABEL);
                    stringBuffer.append_1(sqlStatement);
                    stringBuffer.append_1(this.sqlStrings.FIELD_VALUE);
                    stringBuffer.append_1(field);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_GET_FIELD);
                }
                return field;
            }
            return null;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_GET_FIELD, e);
            }
            return (::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isSubsetOfEntry_3(key, value, columnsAndValues) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.SELECT);
        try {
            local keyArray = columnsAndValues.keySet_0().toArray_0();
            local size = keyArray.len();
            stringBuffer.append_1(this.commonSeps.SPACE);
            stringBuffer.append_1(key);
            for (local i = 0; (i < size); i++) {
                stringBuffer.append_1(this.commonSeps.SPACE);
                stringBuffer.append_1(::jcall(keyArray[i], "toString_0"));
            }
            stringBuffer.append_1(this.sqlStrings.FROM);
            stringBuffer.append_1(this.getTableName_0());
            stringBuffer.append_1(this.sqlStrings.WHERE);
            stringBuffer.append_1(key);
            stringBuffer.append_1(this.sqlStrings.EQUAL_QUOTE);
            stringBuffer.append_1(value);
            stringBuffer.append_1(this.sqlStrings.CLOSE_QUOTE);
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            local rset = this.executeSQLStatement_1(sqlStatement);
            local columnName = null;
            local field = null;
            while (rset.next_0()) {
                local keyArray2 = columnsAndValues.keySet_0().toArray_0();
                local size2 = keyArray2.len();
                for (local i = 0; (i < size2); i++) {
                    columnName = ::jcall(keyArray2[i], "toString_0");
                    field = ::jcall(rset.getObject_1(columnName), "toString_0");
                    if ((::jcall(field, "compareTo_1", columnsAndValues.get_1(columnName)) != 0)) {
                        return ::GLOBALS2.staticGet_NOTASUBSET();
                    }
                }
            }
            if ((rset.getRow_0() != 1)) {
                return ::GLOBALS2.staticGet_NOTASUBSET();
            } else {
                return ::GLOBALS2.staticGet_ISASUBSET();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local sqlStatement = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4((::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement), this, this.METHOD_IS_SUBSET_OF_ENTRY, e);
            }
            return (::jstr(this.FAILED_SQL_STATEMENT) + sqlStatement);
            } else {
                throw jcaught2;
            }
        }
    }
}


