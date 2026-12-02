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
// package org.allbinary.business.user.commerce.money.payment.gateway

::PaymentGatewayInterfaceFactory <- class(::JObject) {
    static jclassname = "PaymentGatewayInterfaceFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " PaymentGatewayInterfaceFactoryInterface ";
    logUtil = null;

    function initFields_PaymentGatewayInterfaceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PaymentGatewayInterfaceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayInterfaceFactory();
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function getInstance_1_jo1(httpServletRequest) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
                this.logUtil.putF_3("Getting", this, commonStrings.GET_INSTANCE);
            }
            return this.getInstance_1(::RequestParams().jinit_RequestParams_1(httpServletRequest).toHashMap_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getInstance(HttpServletRequest)", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: BasicPaymentType
    function getInstance_1_jo2(paymentType) {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), ::jcall(paymentType, "getName_0"));
        return this.getInstance_1(hashMap);
    }
    

    // jquirrel overload: HashMap
    function getInstance_1_jo3(hashMap) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local gatewayName = hashMap.get_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
            local paymentType = ::BasicPaymentTypeUtil.getInstance_0().get_1(gatewayName);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
                this.logUtil.putF_3(((("Getting PaymentGatewayInterface for PaymentType: " + ::jcall(paymentType, "getName_0")) + " with: ") + ::jstr(hashMap)), this, commonStrings.GET_INSTANCE);
            }
            local paymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface_0();
            return paymentGatewayInterfaceFactoryInterface.getInstance_1(hashMap);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.getInstance_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "BasicPaymentType")) return this.getInstance_1_jo2(jarg0);
        return this.getInstance_1_jo3(jarg0);
    }
}


