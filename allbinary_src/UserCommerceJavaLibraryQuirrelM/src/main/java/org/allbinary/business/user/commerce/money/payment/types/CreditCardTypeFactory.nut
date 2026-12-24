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

::CreditCardTypeFactory <- class(::JObject) {
    static jclassname = "CreditCardTypeFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    static jclinitstate = [0, "CreditCardTypeFactory"];
    VISA = null;
    MASTERCARD = null;
    DISCOVER = null;
    AMERICANEXPRESS = null;

    function initFields_CreditCardTypeFactory() {
        this.VISA = ::CreditCardType().jinit_CreditCardType_1("Visa");
        this.MASTERCARD = ::CreditCardType().jinit_CreditCardType_1("MasterCard");
        this.DISCOVER = ::CreditCardType().jinit_CreditCardType_1("Discover");
        this.AMERICANEXPRESS = ::CreditCardType().jinit_CreditCardType_1("AMX");
    }

    function jinit_CreditCardTypeFactory_0() {
        if (::CreditCardTypeFactory.jclinitstate[0] != 3) ::jclinit(::CreditCardTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CreditCardTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::CreditCardTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::CreditCardTypeFactory);
            if (!("CreditCardTypeFactory.instance" in ::jstatic)) {
                ::jstatic["CreditCardTypeFactory.instance"] <- null;
                ::jstatic["CreditCardTypeFactory.instance"] <- ::CreditCardTypeFactory().jinit_CreditCardTypeFactory_0();
            }
        }
        return ::jstatic["CreditCardTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CreditCardTypeFactory.jclinitstate[0] != 3) ::jclinit(::CreditCardTypeFactory);
        ::jstatic["CreditCardTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CreditCardTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CreditCardTypeFactory.staticGet_instance();
    }
}


