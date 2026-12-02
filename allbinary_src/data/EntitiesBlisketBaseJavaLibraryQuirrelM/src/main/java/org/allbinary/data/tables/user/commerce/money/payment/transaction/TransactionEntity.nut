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

::TransactionEntity <- class(::AbSqlBean) {
    static jclassname = "TransactionEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment.transaction";
    static jinterfaces = " TransactionEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_TransactionEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "vtrans";
    }
    

    function jinit_TransactionEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_TransactionEntity();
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
    

    function add_3(userName, orderNumber, paymentTransactionInterface) {
        try {
            local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
            values.add_1(orderNumber);
            values.add_1(userName);
            values.addAllList_1(paymentTransactionInterface.toVector_0());
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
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
    

    function createTableStatement_0() {
        local paymentTransactionKeysFactory = ::PaymentTransactionKeysFactory.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(::OrderData.staticGet_ID()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::UserData.staticGet_USERNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.TRXTYPE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.TENDER, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ACCT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EXPDATE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.AMT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.AUTHCODE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.MICR, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.CHECKNUM, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.NAME, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.STREET, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.CITY, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.STATE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ZIP, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.DL, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.EMAIL, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.COMMENT1, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.COMMENT2, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ORIGID, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.PONUM, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.DESC, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.DESC1TO4, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.INVNUM, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPTOZIP, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SWIPE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.TAXAMT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.COMMCARD, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.DUTYAMT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.FREIGHTAMT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ORDERDATE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.TAXEXEMPT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.COUNTRYCODE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.CUSTCODE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.CVV2, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ABA, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.ACCTTYPE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.DISCOUNT, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.FIRSTNAME, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.LASTNAME, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPFROMZIP, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.PRENOTE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.CHKTYPE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.DOB, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.PHONENUM, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SS, "toString_0")).append_1(" VARCHAR(30) NOT NULL,").append_1(::jcall(paymentTransactionKeysFactory.COMPANYNAME, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.COUNTRY, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPTOCITY, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPTOFIRSTNAME, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPTOLASTNAME, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPTOSTATE, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SHIPTOSTREET, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SPECIAL1, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SPECIAL2, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::jcall(paymentTransactionKeysFactory.SPECIAL3, "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::EntryData.getInstance_0().LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::OrderData.staticGet_ID()).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


