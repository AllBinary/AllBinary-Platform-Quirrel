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
// package org.allbinary.data.tables.user.commerce.money.payment.transaction

::TransactionResultEntity <- class(::AbSqlBean) {
    static jclassname = "TransactionResultEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment.transaction";
    static jinterfaces = " TransactionResultEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_TransactionResultEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "vresults";
    }
    

    function jinit_TransactionResultEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_TransactionResultEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function remove_2(userName, orderNumber) {
        try {
            local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            whereHashMap.put_2(::OrderData.staticGet_ID(), orderNumber);
            whereHashMap.put_2(::UserData.staticGet_USERNAME(), userName);
            ::AbSqlBean.deleteWhere_1.call(this, whereHashMap);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "remove");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "remove", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function add_3(userName, orderNumber, transactionResultInterface) {
        try {
            local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
            values.add_1(orderNumber);
            values.add_1(userName);
            values.addAllList_1(transactionResultInterface.getValues_0());
            local calendar = ::Calendar.getInstance_0();
            local time = ::jcall(calendar.getTimeInMillis_0(), "toString_0");
            values.add_1(time);
            values.add_1(time);
            ::AbSqlBean.insert_1.call(this, values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "add");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "add", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getTransactionResultInterface_1(orderNumber) {
        try {
            local resultHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local updateKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            updateKeyAndValue.put_2(::OrderData.staticGet_ID(), orderNumber);
            resultHashMap = ::AbSqlBean.getRow_1.call(this, updateKeyAndValue);
            if ((resultHashMap != null)) {
                local transactionResult = ::TransactionResult().jinit_TransactionResult_1(resultHashMap);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "getTransactionResultInterface");
                }
                return transactionResult;
            } else {
                return null;
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "getTransactionResultInterface", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function createTableStatement_0() {
        local paymentTransactionKeysFactory = ::PaymentTransactionKeysFactory.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(::OrderData.staticGet_ID()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::UserData.staticGet_USERNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.RESULT, "toString_0")).append_1(this.sqlTypeStrings.MAX_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.PNREF, "toString_0")).append_1(this.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.RESPMSG, "toString_0")).append_1(this.sqlTypeStrings.BLOB_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.AUTHCODE, "toString_0")).append_1(this.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.AVSADDR, "toString_0")).append_1(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.AVSZIP, "toString_0")).append_1(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ORIGRESULT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.STATUS, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.FRAUDCODE, "toString_0")).append_1(this.sqlTypeStrings.TWO_INT_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.FRAUDMSG, "toString_0")).append_1(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.ERRCODE, "toString_0")).append_1(this.sqlTypeStrings.MAX_INT_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.SCORE, "toString_0")).append_1(this.sqlTypeStrings.THREE_INT_NOT_NULL);
        stringBuffer.append_1(::jcall(paymentTransactionKeysFactory.REASON1, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.REASON2, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.REASON3, "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION1, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION2, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION3, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION4, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION5, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION6, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXCEPTION7, "toString_0")).append_1(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append_1(::EntryData.getInstance_0().LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::OrderData.staticGet_ID()).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


