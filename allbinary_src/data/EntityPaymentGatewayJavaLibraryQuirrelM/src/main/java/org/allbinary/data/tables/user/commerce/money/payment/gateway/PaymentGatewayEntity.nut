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
// package org.allbinary.data.tables.user.commerce.money.payment.gateway

::PaymentGatewayEntity <- class(::AbSqlBean) {
    static jclassname = "PaymentGatewayEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment.gateway";
    static jinterfaces = " PaymentGatewayEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_PaymentGatewayEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "paymentgateways";
    }
    

    function jinit_PaymentGatewayEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_PaymentGatewayEntity();
        this.setTableName_1(this.tableName);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function add_1(paymentGatewayInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "add");
            }
            local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            vector.add_1(::PaymentGatewayIdGenerator().jinit_PaymentGatewayIdGenerator_0().getNext_0());
            vector.addAllList_1(::PaymentGatewayEncryptedMapping().jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface).toVector_0());
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            vector.add_1(time);
            vector.add_1(time);
            ::AbSqlBean.insert_1.call(this, vector);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.END, this, "add");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "add", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function update_1(paymentGatewayInterface) {
        try {
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            paymentGatewayInterface.setLastModified_1(time);
            local whereKeyValuePairs = ::StdUtil.getInstance_0().createHashMap_0();
            whereKeyValuePairs.put_2(::jcall(::StoreFrontData.getInstance_0().NAME, "toString_0"), paymentGatewayInterface.getStoreName_0());
            whereKeyValuePairs.put_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), ::jcall(paymentGatewayInterface, "getName_0"));
            if ((whereKeyValuePairs.get_1(::EntryData.getInstance_0().TIMECREATED) != null)) {
                throw ::Exception().jinit_Exception_1("Don't update TimeCreated for update");
            }
            local updateHashMap = ::PaymentGatewayEncryptedMapping().jinit_PaymentGatewayEncryptedMapping_1(paymentGatewayInterface).toHashMap_0();
            ::AbSqlBean.updateWhere_2.call(this, whereKeyValuePairs, updateHashMap);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "update");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "update", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getPaymentGatewayInterface_2(storeName, paymentType) {
        try {
            local paymentGatewayHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local whereKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            whereKeyAndValue.put_2(::jcall(::StoreFrontData.getInstance_0().NAME, "toString_0"), storeName);
            whereKeyAndValue.put_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), ::jcall(paymentType, "getName_0"));
            paymentGatewayHashMap = ::AbSqlBean.getRow_1.call(this, whereKeyAndValue);
            if ((paymentGatewayHashMap != null)) {
                local userName = paymentGatewayHashMap.get_1(::jcall(::UserData.staticGet_USERNAME(), "toString_0"));
                local password = paymentGatewayHashMap.get_1(::jcall(::UserData.staticGet_PASSWORD(), "toString_0"));
                local special1 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL1(), "toString_0"));
                local special2 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL2(), "toString_0"));
                local special3 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL3(), "toString_0"));
                local special4 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL4(), "toString_0"));
                local special5 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL5(), "toString_0"));
                local special6 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL6(), "toString_0"));
                local special7 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL7(), "toString_0"));
                local special8 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL8(), "toString_0"));
                local special9 = paymentGatewayHashMap.get_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL9(), "toString_0"));
                local superCrypt = ::SuperCrypt().jinit_SuperCrypt_1(::PaymentGatewayData.staticGet_CRYPTNUM());
                paymentGatewayHashMap.put_2(::jcall(::UserData.staticGet_USERNAME(), "toString_0"), superCrypt.decrypt_1(userName));
                paymentGatewayHashMap.put_2(::jcall(::UserData.staticGet_PASSWORD(), "toString_0"), superCrypt.decrypt_1(password));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL1(), "toString_0"), superCrypt.decrypt_1(special1));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL2(), "toString_0"), superCrypt.decrypt_1(special2));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL3(), "toString_0"), superCrypt.decrypt_1(special3));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL4(), "toString_0"), superCrypt.decrypt_1(special4));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL5(), "toString_0"), superCrypt.decrypt_1(special5));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL6(), "toString_0"), superCrypt.decrypt_1(special6));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL7(), "toString_0"), superCrypt.decrypt_1(special7));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL8(), "toString_0"), superCrypt.decrypt_1(special8));
                paymentGatewayHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_SPECIAL9(), "toString_0"), superCrypt.decrypt_1(special9));
                local paymentGatewayInterface = ::PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(paymentGatewayHashMap);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "getPaymentGatewayInterface()");
                }
                return paymentGatewayInterface;
            } else {
                return ::PaymentGatewayInterfaceFactory().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(paymentType);
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(("Command Failed for paymentType: " + ::jcall(paymentType, "getName_0")), this, "getPaymentGatewayInterface", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function findPaymentTypeVectorByStore_1(storeName) {
        try {
            local paymentGatewayNameVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            paymentGatewayNameVector = ::AbSqlBean.getColumnWhere_3.call(this, ::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), ::jcall(::StoreFrontData.getInstance_0().NAME, "toString_0"), storeName);
            if ((paymentGatewayNameVector != null)) {
                local paymentGatewayVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
                local size = paymentGatewayNameVector.size_0();
                for (local i = 0; (i < size); i++) {
                    local paymentTypeString = paymentGatewayNameVector.get_1(i);
                    local paymentType = ::BasicPaymentTypeUtil.getInstance_0().get_1(paymentTypeString);
                    paymentGatewayVector.add_1(paymentType);
                }
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "findPaymentTypeVectorByStore()");
                }
                return paymentGatewayVector;
            } else {
                return ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "findPaymentTypeVectorByStore", e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function remove_2(storeName, paymentType) {
        try {
            local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            whereHashMap.put_2(::jcall(::StoreFrontData.getInstance_0().NAME, "toString_0"), storeName);
            whereHashMap.put_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), ::jcall(paymentType, "getName_0"));
            ::AbSqlBean.deleteWhere_1.call(this, whereHashMap);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "remove");
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "remove", e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function createTableStatement_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_ID(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().ENABLE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::StoreFrontData.getInstance_0().NAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::PaymentData.staticGet_METHOD());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_MODE(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_TESTPROTOCOL(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_TESTSERVER(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_TESTPORT(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_TESTPATH(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SERVERPROTOCOL(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SERVER(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SERVERPORT(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SERVERPATH(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::UserData.staticGet_USERNAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::UserData.staticGet_PASSWORD());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_TIMEOUT(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYPROTOCOL(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYSERVER(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYPORT(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYPATH(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYUSERNAME(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYPASSWORD(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_PROXYTIMEOUT(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL1(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL2(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL3(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL4(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL5(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL6(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL7(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL8(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_SPECIAL9(), "toString_0"));
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().LASTMODIFIED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().TIMECREATED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(::jcall(::PaymentGatewayData.staticGet_ID(), "toString_0"));
        stringBuffer.append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


