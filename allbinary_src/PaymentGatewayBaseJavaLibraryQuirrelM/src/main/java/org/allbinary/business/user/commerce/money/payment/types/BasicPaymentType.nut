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
// package org.allbinary.business.user.commerce.money.payment.types

::BasicPaymentType <- class(::JObject) {
    static jclassname = "BasicPaymentType";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    name = null;
    value = null;
    paymentGatewayInterfaceFactoryInterface = null;
    paymentGatewayDomNodeFactoryInterface = null;

    function initFields_BasicPaymentType() {
        this.name = null;
        this.value = null;
        ;
        ;
    }
    

    function jinit_BasicPaymentType_1(paymentMethod) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicPaymentType();
        this.init_1(paymentMethod);
        return this;
    }
    

    function jinit_BasicPaymentType_3(paymentMethod, paymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicPaymentType();
        this.init_1(paymentMethod);
        this.paymentGatewayInterfaceFactoryInterface = paymentGatewayInterfaceFactoryInterface;
        this.paymentGatewayDomNodeFactoryInterface = paymentGatewayDomNodeFactoryInterface;
        return this;
    }
    

    function init_1(paymentMethod) {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local UNDERSCORE = "_";
        hashMap.put_2(::CommonSeps.getInstance_0().SPACE, UNDERSCORE);
        hashMap.put_2(::AbPathData.getInstance_0().EXTENSION_SEP, UNDERSCORE);
        hashMap.put_2("-", UNDERSCORE);
        local replace = ::Replace().jinit_Replace_1(hashMap);
        this.name = replace.all_1(paymentMethod);
        this.value = paymentMethod;
        ::BasicPaymentTypeUtil.getInstance_0().add_1(this);
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function getPaymentGatewayInterfaceFactoryInterface_0() {
        if ((this.paymentGatewayInterfaceFactoryInterface == null)) {
            throw ::Exception().jinit_Exception_1("PaymentGatewayInterfaceFactoryInterface is Null");
        }
        return this.paymentGatewayInterfaceFactoryInterface;
    }
    

    function getPaymentGatewayDomNodeFactoryInterface_0() {
        if ((this.paymentGatewayDomNodeFactoryInterface == null)) {
            throw ::Exception().jinit_Exception_1("PaymentGatewayDomNodeFactoryInterface is Null");
        }
        return this.paymentGatewayDomNodeFactoryInterface;
    }
    

    function getKey_0() {
        return this.getName_0();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.name);
        vector.add_1(this.value);
        return vector;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), this.name);
        hashMap.put_2(::jcall(::PaymentGatewayData.staticGet_VALUE(), "toString_0"), this.value);
        return hashMap;
    }
    

    function toString_0() {
        return this.name;
    }
}


