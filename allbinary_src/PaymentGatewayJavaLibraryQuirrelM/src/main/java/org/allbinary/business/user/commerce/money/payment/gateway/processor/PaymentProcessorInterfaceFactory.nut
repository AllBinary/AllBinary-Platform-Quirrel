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
// package org.allbinary.business.user.commerce.money.payment.gateway.processor

::PaymentProcessorInterfaceFactory <- class(::JObject) {
    static jclassname = "PaymentProcessorInterfaceFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.processor";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentProcessorInterfaceFactory"];
    logUtil = null;

    function initFields_PaymentProcessorInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::PaymentProcessorInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::PaymentProcessorInterfaceFactory);
            if (!("PaymentProcessorInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["PaymentProcessorInterfaceFactory.instance"] <- null;
                ::jstatic["PaymentProcessorInterfaceFactory.instance"] <- ::PaymentProcessorInterfaceFactory().jinit_PaymentProcessorInterfaceFactory_0();
            }
        }
        return ::jstatic["PaymentProcessorInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PaymentProcessorInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::PaymentProcessorInterfaceFactory);
        ::jstatic["PaymentProcessorInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentProcessorInterfaceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PaymentProcessorInterfaceFactory.staticGet_instance();
    }
    

    function jinit_PaymentProcessorInterfaceFactory_0() {
        if (::PaymentProcessorInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::PaymentProcessorInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentProcessorInterfaceFactory();
        return this;
    }
    

    function getInstance_1(transformInfoInterface) {
        try {
            local paymentTransactionInterface = ::PaymentTransactionInterfaceRequestFactory.getInstance_0().getInstance_1(transformInfoInterface);
            local gatewayName = paymentTransactionInterface.getOrderHistory_0().getPaymentMethod_0();
            if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", gatewayName)) {
                local paymentType = ::PaymentTypeUtil.getInstance_0().get_1(gatewayName);
                local paymentProcessorInterfaceFactoryInterface = paymentType.getPaymentProcessorInterfaceFactoryInterface_0();
                return paymentProcessorInterfaceFactoryInterface.getInstance_2(transformInfoInterface, paymentTransactionInterface);
            }
            throw ::Exception().jinit_Exception_1("Error Getting PaymentProcessorInterface");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


