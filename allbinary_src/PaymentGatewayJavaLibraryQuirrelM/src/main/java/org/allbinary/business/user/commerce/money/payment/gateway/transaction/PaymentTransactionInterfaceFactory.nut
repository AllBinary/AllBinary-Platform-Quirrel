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
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction

::PaymentTransactionInterfaceFactory <- class(::JObject) {
    static jclassname = "PaymentTransactionInterfaceFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.transaction";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentTransactionInterfaceFactory"];
    logUtil = null;

    function initFields_PaymentTransactionInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::PaymentTransactionInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::PaymentTransactionInterfaceFactory);
            if (!("PaymentTransactionInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["PaymentTransactionInterfaceFactory.instance"] <- null;
                ::jstatic["PaymentTransactionInterfaceFactory.instance"] <- ::PaymentTransactionInterfaceFactory().jinit_PaymentTransactionInterfaceFactory_0();
            }
        }
        return ::jstatic["PaymentTransactionInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PaymentTransactionInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::PaymentTransactionInterfaceFactory);
        ::jstatic["PaymentTransactionInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentTransactionInterfaceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PaymentTransactionInterfaceFactory.staticGet_instance();
    }
    

    function jinit_PaymentTransactionInterfaceFactory_0() {
        if (::PaymentTransactionInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::PaymentTransactionInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionInterfaceFactory();
        return this;
    }
    

    function getInstance_1(orderReview) {
        try {
            local gatewayName = orderReview.getPaymentMethod_0();
            if ((gatewayName != null)) {
                local paymentType = ::PaymentTypeUtil.getInstance_0().get_1(gatewayName);
                local paymentTransactionInterfaceFactoryInterface = paymentType.getPaymentTransactionInterfaceFactoryInterface_0();
                local paymentTransactionInterface = paymentTransactionInterfaceFactoryInterface.getInstance_1(orderReview);
                return paymentTransactionInterface;
            }
            throw ::Exception().jinit_Exception_1((("Failed to create PaymentTransactionInterface: " + "GatewayName is: ") + gatewayName));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4("Failed to generate test data", this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


