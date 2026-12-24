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

::PaymentTransactionInterfaceRequestFactory <- class(::JObject) {
    static jclassname = "PaymentTransactionInterfaceRequestFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.transaction";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentTransactionInterfaceRequestFactory"];
    logUtil = null;
    commonStrings = null;

    function initFields_PaymentTransactionInterfaceRequestFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_instance() {
        if (::PaymentTransactionInterfaceRequestFactory.jclinitstate[0] != 3) {
            ::jclinit(::PaymentTransactionInterfaceRequestFactory);
            if (!("PaymentTransactionInterfaceRequestFactory.instance" in ::jstatic)) {
                ::jstatic["PaymentTransactionInterfaceRequestFactory.instance"] <- null;
                ::jstatic["PaymentTransactionInterfaceRequestFactory.instance"] <- ::PaymentTransactionInterfaceRequestFactory().jinit_PaymentTransactionInterfaceRequestFactory_0();
            }
        }
        return ::jstatic["PaymentTransactionInterfaceRequestFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PaymentTransactionInterfaceRequestFactory.jclinitstate[0] != 3) ::jclinit(::PaymentTransactionInterfaceRequestFactory);
        ::jstatic["PaymentTransactionInterfaceRequestFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentTransactionInterfaceRequestFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PaymentTransactionInterfaceRequestFactory.staticGet_instance();
    }
    

    function jinit_PaymentTransactionInterfaceRequestFactory_0() {
        if (::PaymentTransactionInterfaceRequestFactory.jclinitstate[0] != 3) ::jclinit(::PaymentTransactionInterfaceRequestFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionInterfaceRequestFactory();
        return this;
    }
    

    function getInstance_1(transformInfoInterface) {
        try {
            local httpTransformInfoInterface = transformInfoInterface;
            local pageContext = httpTransformInfoInterface.getPageContext_0();
            local httpServletRequest = pageContext.getRequest_0();
            local command = httpServletRequest.getParameter_1(::GLOBALS2.staticGet_ADMINCOMMAND());
            if (((command != null) && (::jcall(command, "compareTo_1", ::GLOBALS2.staticGet_AUTHORIZEFORMEVALBODYONERROR()) == 0))) {
                return this.generateFromTestData_1(transformInfoInterface);
            } else {
                local propertiesHashMap = httpTransformInfoInterface.getPropertiesHashMap_0();
                local weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(propertiesHashMap, pageContext);
                local storeFrontInterface = ::StoreFrontFactory.getInstance_1(weblisketSession.getStoreName_0());
                local order = weblisketSession.getOrder_0();
                local orderId = order.getId_0();
                local orderHistoryEntityInterface = ::OrderHistoryEntityFactory.getInstance_0();
                local orderReview = orderHistoryEntityInterface.getOrder_1(orderId);
                local orderPaymentInfo = orderReview.getPaymentInfo_0();
                orderPaymentInfo.setTransactionType_1(::jcall(::TransactionTypeFactory.getInstance_0().SALE, "toString_0"));
                orderPaymentInfo.setTenderType_1(::jcall(::TenderTypeFactory.getInstance_0().CREDITCARD, "toString_0"));
                orderReview.setPaymentInfo_1(orderPaymentInfo);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
                    this.logUtil.putF_3(orderReview.getId_0(), this, "getPaymentTransactionInterface()");
                }
                local paymentTransactionInterface = ::PaymentTransactionInterfaceFactory.getInstance_0().getInstance_1(orderReview);
                return paymentTransactionInterface;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getPaymentTransactionInterface()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function generateFromTestData_1(transformInfoInterface) {
        try {
            local httpTransformInfoInterface = transformInfoInterface;
            local propertiesHashMap = httpTransformInfoInterface.getPropertiesHashMap_0();
            local pageContext = httpTransformInfoInterface.getPageContext_0();
            local weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(propertiesHashMap, pageContext);
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(weblisketSession.getStoreName_0());
            local httpServletRequest = pageContext.getRequest_0();
            local gatewayName = weblisketSession.getPaymentMethod_0();
            if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", gatewayName)) {
                gatewayName = httpServletRequest.getParameter_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
            }
            local transactionType = httpServletRequest.getParameter_1(::PaymentData.staticGet_TRANSACTIONTYPE());
            local tenderType = httpServletRequest.getParameter_1(::PaymentData.staticGet_TENDERTYPE());
            local payment = ::Payment().jinit_Payment_0();
            payment.setTransactionType_1(transactionType);
            payment.setTenderType_1(tenderType);
            local orderReview = ::OrderHistory().jinit_OrderHistory_1(::Basket().jinit_Basket_0());
            orderReview.setStoreName_1(::jcall(storeFrontInterface, "getName_0"));
            orderReview.setPaymentMethod_1(gatewayName);
            orderReview.setUserName_1("testing");
            local orderId = httpServletRequest.getParameter_1("orderNumber");
            if (((orderId == null) || (::jcall(orderId, "compareTo_1", ::StringUtil.getInstance_0().EMPTY_STRING) == 0))) {
                orderId = ::OrderIdGenerator().jinit_OrderIdGenerator_0().getNext_0();
                orderReview.setId_1(orderId);
                local account = httpServletRequest.getParameter_1("account");
                local expirationDate = httpServletRequest.getParameter_1("expirationDate");
                local checkNumber = httpServletRequest.getParameter_1("checkNumber");
                local driversLicense = httpServletRequest.getParameter_1("driversLicense");
                local magneticInkCheckReader = httpServletRequest.getParameter_1("magneticInkCheckReader");
                local aba = httpServletRequest.getParameter_1("aba");
                local accountType = httpServletRequest.getParameter_1("accountType");
                local name = httpServletRequest.getParameter_1("name");
                payment.setName_1(name);
                payment.setNumber_1(account);
                payment.setExpiration_1(expirationDate);
                payment.setCheckNumber_1(checkNumber);
                payment.setDriversLicense_1(driversLicense);
                payment.setMagneticInkCheckReader_1(magneticInkCheckReader);
                payment.setAba_1(aba);
                payment.setAccountType_1(accountType);
                local street = httpServletRequest.getParameter_1("street");
                local city = httpServletRequest.getParameter_1("city");
                local state = httpServletRequest.getParameter_1("state");
                local zip = httpServletRequest.getParameter_1("zip");
                local streetAddress = ::StreetAddress().jinit_StreetAddress_0();
                streetAddress.setName_1(name);
                streetAddress.setStreet_1(street);
                streetAddress.setCity_1(city);
                streetAddress.setState_1(state);
                streetAddress.setCode_1(zip);
                local email = httpServletRequest.getParameter_1("email");
                local amount = httpServletRequest.getParameter_1("amount");
                orderReview.setTotal_1(::Money().jinit_Money_1(amount));
                orderReview.setBillingAddress_1(streetAddress);
            } else {
                orderReview.setId_1(orderId);
            }
            orderReview.setPaymentInfo_1(payment);
            local paymentTransactionInterface = ::PaymentTransactionInterfaceFactory.getInstance_0().getInstance_1(orderReview);
            return paymentTransactionInterface;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENTERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generatePaymentTransactionInterfaceFromTestData()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


