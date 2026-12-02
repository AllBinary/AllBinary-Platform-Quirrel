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

::Order <- class(::JObject) {
    static jclassname = "Order";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order";
    static jinterfaces = " OrderInterface Serializable ";
    basket = null;
    paymentMethod = null;
    shippingType = null;
    storeName = null;
    special = null;
    id = null;
    userComment = null;
    userCancelComment = null;
    storeComment = null;
    storeCancelComment = null;

    function initFields_Order() {
        ;
        ;
        ;
        ;
        ;
        ;
        this.userComment = null;
        this.userCancelComment = null;
        this.storeComment = null;
        this.storeCancelComment = null;
    }
    

    function jinit_Order_1(basket) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Order();
        this.basket = basket;
        this.id = null;
        this.shippingType = ::StringUtil.getInstance_0().EMPTY_STRING;
        return this;
    }
    

    function jinit_Order_6(storeName, basket, id, shippingType, special, paymentMethod) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Order();
        this.storeName = storeName;
        this.basket = basket;
        this.id = id;
        this.shippingType = shippingType;
        this.special = special;
        this.paymentMethod = paymentMethod;
        return this;
    }
    

    function isIdValid_0() {
        if (((((this.getId_0() == null) || (::jcall(this.getId_0(), "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) == 0)) || (::jcall(this.getId_0(), "length_0") > ::OrderHistoryData.staticGet_MAXIDLEN())) || !::StringValidationUtil.getInstance_0().isNumber_1(this.getId_0()))) {
            return false;
        }
        return true;
    }
    

    function isValid_0() {
        return true;
    }
    

    function getIdValidationInfo_0() {
        local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        if (((((this.getId_0() == null) || (::jcall(this.getId_0(), "compareTo_1", EMPTY_STRING) == 0)) || (::jcall(this.getId_0(), "length_0") > ::OrderHistoryData.staticGet_MAXIDLEN())) || !::StringValidationUtil.getInstance_0().isNumber_1(this.getId_0()))) {
            return (("Please enter a valid order Id < " + ::jstr(::OrderHistoryData.staticGet_MAXIDLEN())) + " digits in length.<br>");
        }
        return EMPTY_STRING;
    }
    

    function setShippingMethod_1(shippingType) {
        this.shippingType = shippingType;
    }
    

    function setPaymentMethod_1(value) {
        this.paymentMethod = value;
    }
    

    function setSpecial_1(special) {
        this.special = special;
    }
    

    function setId_1(value) {
        this.id = value;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function setUserComments_1(value) {
        this.userComment = value;
    }
    

    function setUserCancelComments_1(value) {
        this.userCancelComment = value;
    }
    

    function setStoreComments_1(value) {
        this.storeComment = value;
    }
    

    function setStoreCancelComments_1(value) {
        this.storeCancelComment = value;
    }
    

    function getBasket_0() {
        return this.basket;
    }
    

    function getShippingMethod_0() {
        return this.shippingType;
    }
    

    function getPaymentMethod_0() {
        return this.paymentMethod;
    }
    

    function getSpecial_0() {
        return this.special;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function getStoreName_0() {
        return this.storeName;
    }
    

    function getUserComments_0() {
        return this.userComment;
    }
    

    function getUserCancelComments_0() {
        return this.userCancelComment;
    }
    

    function getStoreComments_0() {
        return this.storeComment;
    }
    

    function getStoreCancelComments_0() {
        return this.storeCancelComment;
    }
    

    function reviewOrder_1(paymentMethod) {
        return "Create your own Order.reviewOrder";
    }
    

    function viewOrder_1(paymentMethod) {
        return "Create your own Order.viewOrder";
    }
    

    function emailOrder_3(userName, paymentMethod, storeFrontInterface) {
        return "Create your own Order.emailOrder";
    }
    

    function toHashMapOrder_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::PaymentData.staticGet_METHOD(), this.paymentMethod);
        hashMap.put_2(::ShippingMethodData.staticGet_NAME(), this.shippingType);
        hashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
        hashMap.put_2(::EntryData.getInstance_0().SPECIAL, this.special);
        hashMap.put_2(::OrderData.staticGet_ID(), this.id);
        hashMap.put_2(::OrderData.staticGet_CUSTOMERCOMMENT(), this.userComment);
        hashMap.put_2(::OrderData.staticGet_CUSTOMERCANCELCOMMENT(), this.userCancelComment);
        hashMap.put_2(::OrderData.staticGet_STORECOMMENT(), this.storeComment);
        hashMap.put_2(::OrderData.staticGet_STORECANCELCOMMENT(), this.storeCancelComment);
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local hashMap = this.toHashMapOrder_0();
        local keySet = hashMap.keySet_0();
        local keyArray = keySet.toArray_0();
        local size = keyArray.len();
        local node = document.createElement_1(::OrderData.staticGet_ORDER());
        for (local i = 0; (i < size); i++) {
            local name = keyArray[i];
            local value = hashMap.get_1(name);
            value = ::StringUtil.getInstance_0().getNonNull_1(value);
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
        }
        return node;
    }
}


