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

::PaymentTransactionKeys <- class(::JObject) {
    static jclassname = "PaymentTransactionKeys";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.transaction";
    static jinterfaces = " ";
    key = null;

    function initFields_PaymentTransactionKeys() {
        ;
    }
    

    function jinit_PaymentTransactionKeys_1(value) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionKeys();
        this.key = value;
        return this;
    }
    

    function toString_0() {
        return this.key;
    }
}


