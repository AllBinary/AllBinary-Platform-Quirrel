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
// package org.allbinary.business.user.commerce.money.payment.transaction

::PaymentTransactionData <- class(::JObject) {
    static jclassname = "PaymentTransactionData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.transaction";
    static jinterfaces = " ";

    function initFields_PaymentTransactionData() {
    }
    function staticGet_NAME() {
        if (!("PaymentTransactionData.NAME" in ::jstatic)) {
            ::jstatic["PaymentTransactionData.NAME"] <- null;
            ::jstatic["PaymentTransactionData.NAME"] <- "PAYMENTTRANSACTION_NAME";
        }
        return ::jstatic["PaymentTransactionData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["PaymentTransactionData.NAME"] <- value;
        return value;
    };
    

    function jinit_PaymentTransactionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionData();
        return this;
    }
}


