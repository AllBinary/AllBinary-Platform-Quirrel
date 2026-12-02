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

::PaymentType <- class(::JObject) {
    static jclassname = "PaymentType";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    basicPaymentType = null;
    paymentTransactionInterfaceFactoryInterface = null;
    paymentProcessorInterfaceFactoryInterface = null;

    function initFields_PaymentType() {
        ;
        ;
        ;
    }
    

    function jinit_PaymentType_1(basicPaymentType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentType();
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = null;
        this.paymentProcessorInterfaceFactoryInterface = null;
        ::PaymentTypeUtil.getInstance_0().add_1(this);
        return this;
    }
    

    function jinit_PaymentType_3(basicPaymentType, paymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentType();
        this.basicPaymentType = basicPaymentType;
        this.paymentTransactionInterfaceFactoryInterface = paymentTransactionInterfaceFactoryInterface;
        this.paymentProcessorInterfaceFactoryInterface = paymentProcessorInterfaceFactoryInterface;
        ::PaymentTypeUtil.getInstance_0().add_1(this);
        return this;
    }
    

    function getPaymentTransactionInterfaceFactoryInterface_0() {
        if ((this.paymentTransactionInterfaceFactoryInterface == null)) {
            throw ::Exception().jinit_Exception_1("PaymentTransactionInterfaceFactoryInterface is Null");
        }
        return this.paymentTransactionInterfaceFactoryInterface;
    }
    

    function getPaymentProcessorInterfaceFactoryInterface_0() {
        if ((this.paymentProcessorInterfaceFactoryInterface == null)) {
            throw ::Exception().jinit_Exception_1("PaymentProcessorInterfaceFactoryInterface is Null");
        }
        return this.paymentProcessorInterfaceFactoryInterface;
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.addAllList_1(this.getBasicPaymentType_0().toVector_0());
        if ((this.paymentTransactionInterfaceFactoryInterface != null)) {
            vector.add_1(::jcall(::jgetclass(this.paymentTransactionInterfaceFactoryInterface), "getName_0"));
        }
        if ((this.paymentProcessorInterfaceFactoryInterface != null)) {
            vector.add_1(::jcall(::jgetclass(this.paymentProcessorInterfaceFactoryInterface), "getName_0"));
        }
        return vector;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.putAll_1(this.getBasicPaymentType_0().toHashMap_0());
        if ((this.paymentTransactionInterfaceFactoryInterface != null)) {
            hashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE(), "toString_0"), ::jcall(::jgetclass(this.paymentTransactionInterfaceFactoryInterface), "getName_0"));
        }
        if ((this.paymentProcessorInterfaceFactoryInterface != null)) {
            hashMap.put_2(::jcall(::PaymentGatewayData.staticGet_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE(), "toString_0"), ::jcall(::jgetclass(this.paymentProcessorInterfaceFactoryInterface), "getName_0"));
        }
        return hashMap;
    }
    

    function getBasicPaymentType_0() {
        return this.basicPaymentType;
    }
}


