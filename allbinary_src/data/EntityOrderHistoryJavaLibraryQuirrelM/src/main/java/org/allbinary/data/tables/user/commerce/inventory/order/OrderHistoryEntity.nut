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
// package org.allbinary.data.tables.user.commerce.inventory.order

::OrderHistoryEntity <- class(::AbSqlBean) {
    static jclassname = "OrderHistoryEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.order";
    static jinterfaces = " OrderHistoryEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_OrderHistoryEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "orderhistory";
    }
    

    function jinit_OrderHistoryEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::HistoryDbInitInfo().jinit_HistoryDbInitInfo_0());
        this.initFields_OrderHistoryEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function insert_2(userName, order) {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        try {
            local paymentInterface = ::PaymentEntity().jinit_PaymentEntity_0().getDefault_1(userName);
            local billingAddress = ::BillingAddressesEntity().jinit_BillingAddressesEntity_1(userName).getDefault_0();
            local shippingAddress = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(userName).getDefault_0();
            local abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(order.getStoreName_0());
            local shippingInterface = ::ShippingMethods().jinit_ShippingMethods_2(abeClientInformation, storeFrontInterface).getShippingInterface_1(order.getShippingMethod_0());
            local shippingCost = shippingInterface.getCost_1(order);
            local basketInterface = order.getBasket_0();
            local subTotal = basketInterface.getSubTotal_0();
            local taxRate = ::TaxFactory.getInstance_0().getInstance_2(abeClientInformation, storeFrontInterface).getTaxRate_2(shippingAddress, storeFrontInterface);
            local tax = ::Money().jinit_Money_0();
            local total = ::Money().jinit_Money_0();
            total.add_1(::jcall(shippingCost, "toString_0"));
            total.add_1(::jcall(subTotal, "toString_0"));
            tax.add_1(::jcall(total, "toString_0"));
            tax.multiply_1(taxRate);
            total.add_1(::jcall(tax, "toString_0"));
            local empty = ::StringUtil.getInstance_0().EMPTY_STRING;
            vector.add_1(::OrderHistoryIdGenerator().jinit_OrderHistoryIdGenerator_0().getNext_0());
            local ZERO = ::TableDataFactory.getInstance_0().ZERO_STRING;
            vector.add_1(order.getId_0());
            vector.add_1(userName);
            vector.add_1(order.getStoreName_0());
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            vector.add_1(ZERO);
            vector.add_1(time);
            vector.add_1(ZERO);
            vector.add_1(ZERO);
            vector.add_1(::OrderHistoryData.staticGet_PREPROCESSING());
            vector.add_1(order.getPaymentMethod_0());
            if ((paymentInterface != null)) {
                vector.add_1(::jcall(paymentInterface, "getName_0"));
                vector.add_1(paymentInterface.getType_0());
                vector.add_1(paymentInterface.getExpiration_0());
                local random = ::Random().jinit_Random_0().nextInt_1(::SuperCrypt.staticGet_KEYMAX());
                vector.add_1(::SuperCrypt().jinit_SuperCrypt_1(random).encrypt_1(paymentInterface.getNumber_0()));
                vector.add_1(::jcall(random, "toString_0"));
            } else {
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(ZERO);
            }
            if ((billingAddress != null)) {
                vector.add_1(::jcall(billingAddress, "getName_0"));
                vector.add_1(billingAddress.getStreet_0());
                vector.add_1(billingAddress.getCity_0());
                vector.add_1(billingAddress.getState_0());
                vector.add_1(billingAddress.getCode_0());
                vector.add_1(billingAddress.getCountry_0());
            } else {
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
            }
            if ((shippingAddress != null)) {
                vector.add_1(::jcall(shippingAddress, "getName_0"));
                vector.add_1(shippingAddress.getStreet_0());
                vector.add_1(shippingAddress.getCity_0());
                vector.add_1(shippingAddress.getState_0());
                vector.add_1(shippingAddress.getCode_0());
                vector.add_1(shippingAddress.getCountry_0());
            } else {
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
                vector.add_1(empty);
            }
            vector.add_1(order.getShippingMethod_0());
            vector.add_1(::jcall(subTotal, "toString_0"));
            vector.add_1(::jcall(shippingCost, "toString_0"));
            vector.add_1(::jcall(tax, "toString_0"));
            vector.add_1(::jcall(total, "toString_0"));
            vector.add_1(order.getSpecial_0());
            vector.add_1(order.getUserComments_0());
            vector.add_1(order.getUserCancelComments_0());
            vector.add_1(order.getStoreComments_0());
            vector.add_1(order.getStoreCancelComments_0());
            this.insert_1(vector);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(("Command Failed: " + ::jstr(vector)), this, this.INSERT, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function insert_1(values) {
        try {
            ::AbSqlBean.insert_1.call(this, values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function setStatus_2(orderId, status) {
        try {
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            local updateHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            updateHashMap.put_2(::OrderHistoryData.staticGet_STATUS(), status);
            if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_CANCELLED()) == 0)) {
                updateHashMap.put_2(::OrderHistoryData.staticGet_CANCELDATE(), time);
            } else if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_SHIPPED()) == 0)) {
                updateHashMap.put_2(::OrderHistoryData.staticGet_SHIPPEDDATE(), time);
            }
            ::AbSqlBean.updateWhere_3.call(this, ::OrderData.staticGet_ID(), orderId, updateHashMap);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "setStatus", e);
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function setPaymentMethod_2(orderId, paymentMethod) {
        try {
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            local updateHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            updateHashMap.put_2(::PaymentData.staticGet_METHOD(), paymentMethod);
            updateHashMap.put_2(::OrderHistoryData.staticGet_TRANSDATE(), time);
            ::AbSqlBean.updateWhere_3.call(this, ::OrderData.staticGet_ID(), orderId, updateHashMap);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "setPaymentMethod", e);
            }
            } else {
                throw jcaught3;
            }
        }
    }
    

    function getStoreOrders_1(storeFrontInterface) {
        local orderReviewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        whereHashMap.put_2(::StoreFrontData.getInstance_0().NAME, ::jcall(storeFrontInterface, "getName_0"));
        local orderHashMapVector = ::AbSqlBean.getRows_1.call(this, whereHashMap);
        local size = orderHashMapVector.size_0();
        for (local i = 0; (i < size); i++) {
            local orderReviewHashMap = orderHashMapVector.get_1(i);
            local orderReview = ::OrderHistory().jinit_OrderHistory_2(::Basket().jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add_1(orderReview);
        }
        return orderReviewVector;
    }
    

    function getOrders_1(userName) {
        local orderReviewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        whereHashMap.put_2(::UserData.staticGet_USERNAME(), userName);
        local orderHashMapVector = ::AbSqlBean.getRows_1.call(this, whereHashMap);
        local size = orderHashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local orderReviewHashMap = orderHashMapVector.get_1(index);
            local orderReview = ::OrderHistory().jinit_OrderHistory_2(::Basket().jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add_1(orderReview);
        }
        return orderReviewVector;
    }
    

    function getOrders_3(status, fromDate, toDate) {
        local orderReviewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        whereHashMap.put_2(::OrderHistoryData.staticGet_STATUS(), status);
        local orderHashMapVector = ::AbSqlBean.getRowsWhereBetween_4.call(this, whereHashMap, ::OrderHistoryData.staticGet_ORDERDATE(), fromDate, toDate);
        local size = orderHashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local orderReviewHashMap = orderHashMapVector.get_1(index);
            local orderReview = ::OrderHistory().jinit_OrderHistory_2(::Basket().jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add_1(orderReview);
        }
        return orderReviewVector;
    }
    

    function getOrders_2(fromDate, toDate) {
        local orderReviewVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local orderHashMapVector = ::AbSqlBean.getRowsWhereBetween_3.call(this, ::OrderHistoryData.staticGet_ORDERDATE(), fromDate, toDate);
        local size = orderHashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local orderReviewHashMap = orderHashMapVector.get_1(index);
            local orderReview = ::OrderHistory().jinit_OrderHistory_2(::Basket().jinit_Basket_0(), orderReviewHashMap);
            orderReviewVector.add_1(orderReview);
        }
        return orderReviewVector;
    }
    

    function getOrder_1(id) {
        local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        whereHashMap.put_2(::OrderData.staticGet_ID(), id);
        local orderReviewHashMap = ::AbSqlBean.getRow_1.call(this, whereHashMap);
        if ((orderReviewHashMap != null)) {
            local orderHistory = ::OrderHistory().jinit_OrderHistory_2(::Basket().jinit_Basket_0(), orderReviewHashMap);
            return orderHistory;
        } else {
            return null;
        }
    }
    

    function createTableStatement_0() {
        local entryData = ::EntryData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("CREATE TABLE ");
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(" (");
        stringBuffer.append_1(entryData.ID);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::OrderData.staticGet_ID());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::UserData.staticGet_USERNAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::StoreFrontData.getInstance_0().NAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_SHIPPEDDATE());
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1(::OrderHistoryData.staticGet_ORDERDATE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_TRANSDATE());
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1(::OrderHistoryData.staticGet_CANCELDATE());
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1(::OrderHistoryData.staticGet_STATUS());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::PaymentData.staticGet_METHOD());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::PaymentData.staticGet_NAME());
        stringBuffer.append_1(" VARCHAR(255) ,");
        stringBuffer.append_1(::PaymentData.staticGet_TYPE());
        stringBuffer.append_1(" VARCHAR(255) ,");
        stringBuffer.append_1(::PaymentData.staticGet_EXPIRATION());
        stringBuffer.append_1(" VARCHAR(255) ,");
        stringBuffer.append_1(::PaymentData.staticGet_NUMBER());
        stringBuffer.append_1(" VARCHAR(255) ,");
        stringBuffer.append_1(entryData.ENCRYPTION);
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1(::BillingAddressData.staticGet_NAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::BillingAddressData.staticGet_STREET());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::BillingAddressData.staticGet_CITY());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::BillingAddressData.staticGet_STATE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::BillingAddressData.staticGet_CODE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::BillingAddressData.staticGet_COUNTRY());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_NAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_STREET());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_CITY());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_STATE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_CODE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_COUNTRY());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingMethodData.staticGet_NAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_SUBTOTAL());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_SHIPPINGCOST());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_TAX());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_TOTAL());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(entryData.SPECIAL);
        stringBuffer.append_1(" VARCHAR(255) ,");
        stringBuffer.append_1(::OrderData.staticGet_CUSTOMERCOMMENT());
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(::OrderData.staticGet_CUSTOMERCANCELCOMMENT());
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(::OrderData.staticGet_STORECOMMENT());
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(::OrderData.staticGet_STORECANCELCOMMENT());
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1("PRIMARY KEY(");
        stringBuffer.append_1(entryData.ID);
        stringBuffer.append_1(") )");
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function update_2(whereHashMap, orderHashMap) {
        try {
            this.updateWhere_2(whereHashMap, orderHashMap);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            throw e;
            } else {
                throw jcaught4;
            }
        }
    }
}


