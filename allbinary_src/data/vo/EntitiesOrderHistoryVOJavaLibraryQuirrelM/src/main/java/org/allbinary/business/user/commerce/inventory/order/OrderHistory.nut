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
// package org.allbinary.business.user.commerce.inventory.order

::OrderHistory <- class(::Order) {
    static jclassname = "OrderHistory";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order";
    static jinterfaces = " OrderHistoryInterface ";
    userName = null;
    shippingAddress = null;
    billingAddress = null;
    payment = null;
    shipDate = null;
    orderDate = null;
    transDate = null;
    cancelDate = null;
    status = null;
    subTotal = null;
    shippingCost = null;
    taxes = null;
    total = null;

    function initFields_OrderHistory() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_OrderHistory_1(basketInterface) {
        ::Order.jinit_Order_1.call(this, basketInterface);
        this.initFields_OrderHistory();
        return this;
    }
    

    // jquirrel overload: BasketInterface OrderHistory
    function jinit_OrderHistory_2_jo1(basketInterface, orderHistory) {
        ::Order.jinit_Order_6.call(this, orderHistory.getStoreName_0(), basketInterface, orderHistory.getId_0(), orderHistory.getShippingMethod_0(), orderHistory.getSpecial_0(), orderHistory.getPaymentMethod_0());
        this.initFields_OrderHistory();
        this.userName = orderHistory.getUserName_0();
        this.shippingAddress = orderHistory.getShippingAddress_0();
        this.billingAddress = orderHistory.getBillingAddress_0();
        this.payment = orderHistory.getPaymentInfo_0();
        this.shipDate = orderHistory.getShipDate_0();
        this.orderDate = orderHistory.getOrderDate_0();
        this.transDate = orderHistory.getTransDate_0();
        this.cancelDate = orderHistory.getCancelDate_0();
        this.status = orderHistory.getStatus_0();
        this.subTotal = orderHistory.getSubTotal_0();
        this.shippingCost = orderHistory.getShippingCost_0();
        this.taxes = orderHistory.getTaxes_0();
        this.total = orderHistory.getTotal_0();
        ::Order.setUserComments_1.call(this, orderHistory.getUserComments_0());
        ::Order.setUserCancelComments_1.call(this, orderHistory.getUserCancelComments_0());
        ::Order.setStoreComments_1.call(this, orderHistory.getStoreComments_0());
        ::Order.setStoreCancelComments_1.call(this, orderHistory.getStoreCancelComments_0());
        return this;
    }
    

    // jquirrel overload: BasketInterface HashMap
    function jinit_OrderHistory_2_jo2(basketInterface, orderHistoryHashMap) {
        ::Order.jinit_Order_6.call(this, orderHistoryHashMap.get_1(::StoreFrontData.getInstance_0().NAME), basketInterface, orderHistoryHashMap.get_1(::OrderData.staticGet_ID()), orderHistoryHashMap.get_1(::ShippingMethodData.staticGet_NAME()), orderHistoryHashMap.get_1(::EntryData.getInstance_0().SPECIAL), orderHistoryHashMap.get_1(::PaymentData.staticGet_METHOD()));
        this.initFields_OrderHistory();
        this.shippingAddress = ::StreetAddress().jinit_StreetAddress_6(orderHistoryHashMap.get_1(::ShippingAddressData.staticGet_NAME()), orderHistoryHashMap.get_1(::ShippingAddressData.staticGet_STREET()), orderHistoryHashMap.get_1(::ShippingAddressData.staticGet_CITY()), orderHistoryHashMap.get_1(::ShippingAddressData.staticGet_STATE()), orderHistoryHashMap.get_1(::ShippingAddressData.staticGet_CODE()), orderHistoryHashMap.get_1(::ShippingAddressData.staticGet_COUNTRY()));
        this.billingAddress = ::StreetAddress().jinit_StreetAddress_6(orderHistoryHashMap.get_1(::BillingAddressData.staticGet_NAME()), orderHistoryHashMap.get_1(::BillingAddressData.staticGet_STREET()), orderHistoryHashMap.get_1(::BillingAddressData.staticGet_CITY()), orderHistoryHashMap.get_1(::BillingAddressData.staticGet_STATE()), orderHistoryHashMap.get_1(::BillingAddressData.staticGet_CODE()), orderHistoryHashMap.get_1(::BillingAddressData.staticGet_COUNTRY()));
        this.payment = ::Payment().jinit_Payment_1(orderHistoryHashMap);
        this.userName = orderHistoryHashMap.get_1(::UserData.staticGet_USERNAME());
        this.orderDate = orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_ORDERDATE());
        this.shipDate = orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_SHIPPEDDATE());
        this.transDate = orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_TRANSDATE());
        this.cancelDate = orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_CANCELDATE());
        this.status = orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_STATUS());
        this.subTotal = ::Money().jinit_Money_1(orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_SUBTOTAL()));
        this.total = ::Money().jinit_Money_1(orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_TOTAL()));
        this.shippingCost = ::Money().jinit_Money_1(orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_SHIPPINGCOST()));
        this.taxes = ::Money().jinit_Money_1(orderHistoryHashMap.get_1(::OrderHistoryData.staticGet_TAX()));
        ::Order.setUserComments_1.call(this, orderHistoryHashMap.get_1(::OrderData.staticGet_CUSTOMERCOMMENT()));
        ::Order.setUserCancelComments_1.call(this, orderHistoryHashMap.get_1(::OrderData.staticGet_CUSTOMERCANCELCOMMENT()));
        ::Order.setStoreComments_1.call(this, orderHistoryHashMap.get_1(::OrderData.staticGet_STORECOMMENT()));
        ::Order.setStoreCancelComments_1.call(this, orderHistoryHashMap.get_1(::OrderData.staticGet_STORECANCELCOMMENT()));
        return this;
    }

    // Quirrel: Java overloads of jinit_OrderHistory_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_OrderHistory_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "BasketInterface OrderHistory")) return this.jinit_OrderHistory_2_jo1(jarg0, jarg1);
        return this.jinit_OrderHistory_2_jo2(jarg0, jarg1);
    }
    

    function setUserName_1(value) {
        this.userName = value;
    }
    

    function setDefaultShippingAddress_1(shippingAddress) {
        this.shippingAddress = shippingAddress;
    }
    

    function setBillingAddress_1(billingAddress) {
        this.billingAddress = billingAddress;
    }
    

    function setPaymentInfo_1(payment) {
        this.payment = payment;
    }
    

    function setShipDate_1(value) {
        this.shipDate = value;
    }
    

    function setOrderDate_1(value) {
        this.orderDate = value;
    }
    

    function setTransDate_1(value) {
        this.transDate = value;
    }
    

    function setCancelDate_1(value) {
        this.cancelDate = value;
    }
    

    function setStatus_1(value) {
        this.status = value;
    }
    

    function setSubTotal_1(value) {
        this.subTotal = value;
    }
    

    function setShippingCost_1(value) {
        this.shippingCost = value;
    }
    

    function setTaxes_1(value) {
        this.taxes = value;
    }
    

    function setTotal_1(value) {
        this.total = value;
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function getShippingAddress_0() {
        return this.shippingAddress;
    }
    

    function getBillingAddress_0() {
        return this.billingAddress;
    }
    

    function getPaymentInfo_0() {
        return this.payment;
    }
    

    function getShipDate_0() {
        return this.shipDate;
    }
    

    function getOrderDate_0() {
        return this.orderDate;
    }
    

    function getTransDate_0() {
        return this.transDate;
    }
    

    function getCancelDate_0() {
        return this.cancelDate;
    }
    

    function getStatus_0() {
        return this.status;
    }
    

    function getSubTotal_0() {
        return this.subTotal;
    }
    

    function getShippingCost_0() {
        return this.shippingCost;
    }
    

    function getTaxes_0() {
        return this.taxes;
    }
    

    function getTotal_0() {
        return this.total;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::UserData.staticGet_USERNAME(), this.userName);
        hashMap.put_2(::OrderHistoryData.staticGet_ORDERDATE(), this.orderDate);
        hashMap.put_2(::OrderHistoryData.staticGet_SHIPPEDDATE(), this.shipDate);
        hashMap.put_2(::OrderHistoryData.staticGet_TRANSDATE(), this.transDate);
        hashMap.put_2(::OrderHistoryData.staticGet_CANCELDATE(), this.cancelDate);
        hashMap.put_2(::OrderHistoryData.staticGet_ORDERDATEFORMATTED(), ::jcall(::Date().jinit_Date_1(::jcall(this.orderDate, "longValue_0")), "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_SHIPPEDDATEFORMATTED(), ::jcall(::Date().jinit_Date_1(::jcall(this.shipDate, "longValue_0")), "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_TRANSDATEFORMATTED(), ::jcall(::Date().jinit_Date_1(::jcall(this.transDate, "longValue_0")), "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_CANCELDATEFORMATTED(), ::jcall(::Date().jinit_Date_1(::jcall(this.cancelDate, "longValue_0")), "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_STATUS(), this.status);
        hashMap.put_2(::OrderHistoryData.staticGet_SUBTOTAL(), ::jcall(this.subTotal, "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_TOTAL(), ::jcall(this.total, "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_SHIPPINGCOST(), ::jcall(this.shippingCost, "toString_0"));
        hashMap.put_2(::OrderHistoryData.staticGet_TAX(), ::jcall(this.taxes, "toString_0"));
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMap_0();
        local keySet = hashMap.keySet_0();
        local keyArray = keySet.toArray_0();
        local size = keyArray.len();
        local node = document.createElement_1(::OrderHistoryData.staticGet_ORDERHISTORY());
        node.appendChild_1(::Order.toXmlNode_1.call(this, document));
        local billingAddressNode = document.createElement_1(::BillingAddressData.staticGet_BILLINGADDRESS());
        billingAddressNode.appendChild_1(this.billingAddress.toXmlNode_1(document));
        local shippingAddressNode = document.createElement_1(::ShippingAddressData.staticGet_SHIPPINGADDRESS());
        shippingAddressNode.appendChild_1(this.shippingAddress.toXmlNode_1(document));
        node.appendChild_1(billingAddressNode);
        node.appendChild_1(shippingAddressNode);
        node.appendChild_1(this.payment.toXmlNode_1(document));
        for (local i = 0; (i < size); i++) {
            local name = keyArray[i];
            local value = hashMap.get_1(name);
            value = ::StringUtil.getInstance_0().getNonNull_1(value);
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
        }
        return node;
    }
    

    function getPaymentMethod_0() {
        return ::Order.getPaymentMethod_0.call(this);
    }
}


