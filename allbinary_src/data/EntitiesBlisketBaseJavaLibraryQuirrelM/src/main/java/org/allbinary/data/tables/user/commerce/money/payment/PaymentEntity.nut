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
// package org.allbinary.data.tables.user.commerce.money.payment

::PaymentEntity <- class(::AbSqlBean) {
    static jclassname = "PaymentEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment";
    static jinterfaces = " PaymentEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_PaymentEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "payment";
    }
    

    function jinit_PaymentEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_PaymentEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function getLastId_1(userName) {
        return ::AbSqlBean.getLargestIntegerInColumnWhere_3.call(this, ::PaymentData.staticGet_ID(), ::UserData.staticGet_USERNAME(), userName);
    }
    

    function setDefault_2(userName, index) {
        try {
            local updateKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            local whereKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            whereKeyAndValue.put_2(::UserData.staticGet_USERNAME(), userName);
            local paymentInterface = this.getDefault_1(userName);
            if ((paymentInterface != null)) {
                updateKeyAndValue.put_2(::EntryData.getInstance_0().DEFAULT, ::StringUtil.getInstance_0().EMPTY_STRING);
                whereKeyAndValue.put_2(::PaymentData.staticGet_ID(), paymentInterface.getId_0());
                ::AbSqlBean.updateWhere_2.call(this, whereKeyAndValue, updateKeyAndValue);
            }
            updateKeyAndValue.put_2(::EntryData.getInstance_0().DEFAULT, ::EntryData.getInstance_0().DEFAULT);
            whereKeyAndValue.put_2(::PaymentData.staticGet_ID(), ::jcall(index, "toString_0"));
            ::AbSqlBean.updateWhere_2.call(this, whereKeyAndValue, updateKeyAndValue);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "setDefault");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "setDefault", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function get_1(userName) {
        try {
            local paymentVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local keyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            keyAndValue.put_2(::UserData.staticGet_USERNAME(), userName);
            local paymentList = ::AbSqlBean.getRows_1.call(this, keyAndValue);
            local size = paymentList.size_0();
            for (local index = 0; (index < size); index++) {
                local paymentHashMap = paymentList.get_1(index);
                local payment = ::Payment().jinit_Payment_1(paymentHashMap);
                if ((payment != null)) {
                    paymentVector.add_1(payment);
                }
            }
            return paymentVector;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getDefault_1(userName) {
        try {
            local paymentHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local updateKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            updateKeyAndValue.put_2(::EntryData.getInstance_0().DEFAULT, ::EntryData.getInstance_0().DEFAULT);
            updateKeyAndValue.put_2(::UserData.staticGet_USERNAME(), userName);
            paymentHashMap = ::AbSqlBean.getRow_1.call(this, updateKeyAndValue);
            if ((paymentHashMap != null)) {
                local payment = ::Payment().jinit_Payment_1(paymentHashMap);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "getDefault");
                }
                return payment;
            } else {
                return null;
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "getDefault", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function remove_2(userName, index) {
        try {
            local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            whereHashMap.put_2(::UserData.staticGet_USERNAME(), userName);
            whereHashMap.put_2(::PaymentData.staticGet_ID(), ::jcall(index, "toString_0"));
            ::AbSqlBean.deleteWhere_1.call(this, whereHashMap);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "remove");
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "remove", e);
            }
            } else {
                throw jcaught3;
            }
        }
    }
    

    function add_2(userName, paymentInterface) {
        try {
            local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            vector.add_1(::PaymentIdGenerator().jinit_PaymentIdGenerator_0().getNext_0());
            vector.add_1(userName);
            vector.add_1(::StringUtil.getInstance_0().EMPTY_STRING);
            vector.add_1(::jcall(paymentInterface, "getName_0"));
            vector.add_1(paymentInterface.getType_0());
            vector.add_1(paymentInterface.getExpiration_0());
            local random = ::Random().jinit_Random_0().nextInt_1(::SuperCrypt.staticGet_KEYMAX());
            vector.add_1(::SuperCrypt().jinit_SuperCrypt_1(random).encrypt_1(paymentInterface.getNumber_0()));
            vector.add_1(::jcall(random, "toString_0"));
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            vector.add_1(time);
            ::AbSqlBean.insert_1.call(this, vector);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "add");
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "add", e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function createTableStatement_0() {
        local entryData = ::EntryData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(::PaymentData.staticGet_ID()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(::UserData.staticGet_USERNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.DEFAULT).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::PaymentData.staticGet_NAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::PaymentData.staticGet_TYPE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::PaymentData.staticGet_EXPIRATION()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::PaymentData.staticGet_NUMBER()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.ENCRYPTION).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::PaymentData.staticGet_ID()).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function drop_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function insert_1(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


