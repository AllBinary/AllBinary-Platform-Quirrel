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

::CreditCardType <- class(::JObject) {
    static jclassname = "CreditCardType";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    name = null;

    function initFields_CreditCardType() {
        ;
    }
    function staticGet_MAXLEN() {
        if (!("CreditCardType.MAXLEN" in ::jstatic)) {
            ::jstatic["CreditCardType.MAXLEN"] <- 0;
            ::jstatic["CreditCardType.MAXLEN"] <- 19;
        }
        return ::jstatic["CreditCardType.MAXLEN"];
    }
    function staticSet_MAXLEN(value) {
        ::jstatic["CreditCardType.MAXLEN"] <- value;
        return value;
    };
    

    function jinit_CreditCardType_1(cardType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CreditCardType();
        this.name = cardType;
        return this;
    }
    

    function toString_0() {
        return this.name;
    }
}


