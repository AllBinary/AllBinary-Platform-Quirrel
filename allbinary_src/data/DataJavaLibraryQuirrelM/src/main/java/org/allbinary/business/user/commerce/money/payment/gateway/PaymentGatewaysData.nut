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

::PaymentGatewaysData <- class(::JObject) {
    static jclassname = "PaymentGatewaysData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " ";

    function initFields_PaymentGatewaysData() {
    }
    function staticGet_NAME() {
        if (!("PaymentGatewaysData.NAME" in ::jstatic)) {
            ::jstatic["PaymentGatewaysData.NAME"] <- null;
            ::jstatic["PaymentGatewaysData.NAME"] <- "PAYMENTGATEWAYS_NAME";
        }
        return ::jstatic["PaymentGatewaysData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["PaymentGatewaysData.NAME"] <- value;
        return value;
    };
    

    function jinit_PaymentGatewaysData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewaysData();
        return this;
    }
}


