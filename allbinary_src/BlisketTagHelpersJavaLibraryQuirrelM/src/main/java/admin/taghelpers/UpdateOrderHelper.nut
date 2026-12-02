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
// package admin.taghelpers

::UpdateOrderHelper <- class(::TagHelper) {
    static jclassname = "UpdateOrderHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    request = null;
    entryId = null;
    orderId = null;
    userName = null;
    storeName = null;
    shipDate = null;
    orderDate = null;
    transDate = null;
    cancelDate = null;
    status = null;
    paymentMethod = null;
    name = null;
    type_ = null;
    expiration = null;
    number = null;
    encryption = null;
    billingName = null;
    billingStreet = null;
    billingCity = null;
    billingState = null;
    billingCode = null;
    billingCountry = null;
    shippingName = null;
    shippingStreet = null;
    shippingCity = null;
    shippingState = null;
    shippingCode = null;
    shippingCountry = null;
    shippingMethodName = null;
    subTotal = null;
    shippingCost = null;
    tax = null;
    total = null;
    special = null;
    userComment = null;
    userCancelComment = null;
    storeComment = null;
    storeCancelComment = null;

    function initFields_UpdateOrderHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.entryId = null;
        this.orderId = null;
        this.userName = null;
        this.storeName = null;
        this.shipDate = null;
        this.orderDate = null;
        this.transDate = null;
        this.cancelDate = null;
        this.status = null;
        this.paymentMethod = null;
        this.name = null;
        this.type_ = null;
        this.expiration = null;
        this.number = null;
        this.encryption = null;
        this.billingName = null;
        this.billingStreet = null;
        this.billingCity = null;
        this.billingState = null;
        this.billingCode = null;
        this.billingCountry = null;
        this.shippingName = null;
        this.shippingStreet = null;
        this.shippingCity = null;
        this.shippingState = null;
        this.shippingCode = null;
        this.shippingCountry = null;
        this.shippingMethodName = null;
        this.subTotal = null;
        this.shippingCost = null;
        this.tax = null;
        this.total = null;
        this.special = null;
        this.userComment = null;
        this.userCancelComment = null;
        this.storeComment = null;
        this.storeCancelComment = null;
    }
    

    function jinit_UpdateOrderHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_UpdateOrderHelper();
        this.request = pageContext.getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.entryId = this.request.getParameter_1(::EntryData.getInstance_0().ID);
        this.orderId = this.request.getParameter_1(::OrderData.staticGet_ID());
        this.userName = this.request.getParameter_1(::UserData.staticGet_USERNAME());
        this.storeName = this.request.getParameter_1(::StoreFrontData.getInstance_0().NAME);
        this.shipDate = this.request.getParameter_1(::OrderHistoryData.staticGet_SHIPPEDDATE());
        this.orderDate = this.request.getParameter_1(::OrderHistoryData.staticGet_ORDERDATE());
        this.transDate = this.request.getParameter_1(::OrderHistoryData.staticGet_TRANSDATE());
        this.cancelDate = this.request.getParameter_1(::OrderHistoryData.staticGet_CANCELDATE());
        this.status = this.request.getParameter_1(::OrderHistoryData.staticGet_STATUS());
        this.paymentMethod = this.request.getParameter_1(::PaymentData.staticGet_METHOD());
        this.name = this.request.getParameter_1(::PaymentData.staticGet_NAME());
        this.type_ = this.request.getParameter_1(::PaymentData.staticGet_TYPE());
        this.expiration = this.request.getParameter_1(::PaymentData.staticGet_EXPIRATION());
        this.number = this.request.getParameter_1(::PaymentData.staticGet_NUMBER());
        this.encryption = this.request.getParameter_1(::EntryData.getInstance_0().ENCRYPTION);
        this.billingName = this.request.getParameter_1(::BillingAddressData.staticGet_NAME());
        this.billingStreet = this.request.getParameter_1(::BillingAddressData.staticGet_STREET());
        this.billingCity = this.request.getParameter_1(::BillingAddressData.staticGet_CITY());
        this.billingState = this.request.getParameter_1(::BillingAddressData.staticGet_STATE());
        this.billingCode = this.request.getParameter_1(::BillingAddressData.staticGet_CODE());
        this.billingCountry = this.request.getParameter_1(::BillingAddressData.staticGet_COUNTRY());
        this.shippingName = this.request.getParameter_1(::ShippingAddressData.staticGet_NAME());
        this.shippingStreet = this.request.getParameter_1(::ShippingAddressData.staticGet_STREET());
        this.shippingCity = this.request.getParameter_1(::ShippingAddressData.staticGet_CITY());
        this.shippingState = this.request.getParameter_1(::ShippingAddressData.staticGet_STATE());
        this.shippingCode = this.request.getParameter_1(::ShippingAddressData.staticGet_CODE());
        this.shippingCountry = this.request.getParameter_1(::ShippingAddressData.staticGet_COUNTRY());
        this.shippingMethodName = this.request.getParameter_1(::ShippingMethodData.staticGet_NAME());
        this.subTotal = this.request.getParameter_1(::OrderHistoryData.staticGet_SUBTOTAL());
        this.shippingCost = this.request.getParameter_1(::OrderHistoryData.staticGet_SHIPPINGCOST());
        this.tax = this.request.getParameter_1(::OrderHistoryData.staticGet_TAX());
        this.total = this.request.getParameter_1(::OrderHistoryData.staticGet_TOTAL());
        this.special = this.request.getParameter_1(::EntryData.getInstance_0().SPECIAL);
        this.userComment = this.request.getParameter_1(::OrderData.staticGet_CUSTOMERCOMMENT());
        this.userCancelComment = this.request.getParameter_1(::OrderData.staticGet_CUSTOMERCANCELCOMMENT());
        this.storeComment = this.request.getParameter_1(::OrderData.staticGet_STORECOMMENT());
        this.storeCancelComment = this.request.getParameter_1(::OrderData.staticGet_STORECANCELCOMMENT());
    }
    

    function update_0() {
        try {
            local success = "Successful update";
            local orderHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            orderHashMap.put_2(::EntryData.getInstance_0().ID, this.entryId);
            orderHashMap.put_2(::OrderData.staticGet_ID(), this.orderId);
            orderHashMap.put_2(::UserData.staticGet_USERNAME(), this.userName);
            orderHashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
            orderHashMap.put_2(::OrderHistoryData.staticGet_SHIPPEDDATE(), this.shipDate);
            orderHashMap.put_2(::OrderHistoryData.staticGet_ORDERDATE(), this.orderDate);
            orderHashMap.put_2(::OrderHistoryData.staticGet_TRANSDATE(), this.transDate);
            orderHashMap.put_2(::OrderHistoryData.staticGet_CANCELDATE(), this.cancelDate);
            orderHashMap.put_2(::OrderHistoryData.staticGet_STATUS(), this.status);
            orderHashMap.put_2(::PaymentData.staticGet_METHOD(), this.paymentMethod);
            orderHashMap.put_2(::PaymentData.staticGet_NAME(), this.name);
            orderHashMap.put_2(::PaymentData.staticGet_TYPE(), this.type_);
            orderHashMap.put_2(::PaymentData.staticGet_EXPIRATION(), this.expiration);
            orderHashMap.put_2(::BillingAddressData.staticGet_NAME(), this.billingName);
            orderHashMap.put_2(::BillingAddressData.staticGet_STREET(), this.billingStreet);
            orderHashMap.put_2(::BillingAddressData.staticGet_CITY(), this.billingCity);
            orderHashMap.put_2(::BillingAddressData.staticGet_STATE(), this.billingState);
            orderHashMap.put_2(::BillingAddressData.staticGet_CODE(), this.billingCode);
            orderHashMap.put_2(::BillingAddressData.staticGet_COUNTRY(), this.billingCountry);
            orderHashMap.put_2(::ShippingAddressData.staticGet_NAME(), this.shippingName);
            orderHashMap.put_2(::ShippingAddressData.staticGet_STREET(), this.shippingStreet);
            orderHashMap.put_2(::ShippingAddressData.staticGet_CITY(), this.shippingCity);
            orderHashMap.put_2(::ShippingAddressData.staticGet_STATE(), this.shippingState);
            orderHashMap.put_2(::ShippingAddressData.staticGet_CODE(), this.shippingCode);
            orderHashMap.put_2(::ShippingAddressData.staticGet_COUNTRY(), this.shippingCountry);
            orderHashMap.put_2(::ShippingMethodData.staticGet_NAME(), this.shippingMethodName);
            orderHashMap.put_2(::OrderHistoryData.staticGet_SUBTOTAL(), this.subTotal);
            orderHashMap.put_2(::OrderHistoryData.staticGet_SHIPPINGCOST(), this.shippingCost);
            orderHashMap.put_2(::OrderHistoryData.staticGet_TAX(), this.tax);
            orderHashMap.put_2(::OrderHistoryData.staticGet_TOTAL(), this.total);
            orderHashMap.put_2(::EntryData.getInstance_0().SPECIAL, this.special);
            orderHashMap.put_2(::OrderData.staticGet_CUSTOMERCOMMENT(), this.userComment);
            orderHashMap.put_2(::OrderData.staticGet_CUSTOMERCANCELCOMMENT(), this.userCancelComment);
            orderHashMap.put_2(::OrderData.staticGet_STORECOMMENT(), this.storeComment);
            orderHashMap.put_2(::OrderData.staticGet_STORECANCELCOMMENT(), this.storeCancelComment);
            whereHashMap.put_2(::OrderData.staticGet_ID(), this.orderId);
            ::OrderHistoryEntityFactory.getInstance_0().update_2(whereHashMap, orderHashMap);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to update order table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
}


