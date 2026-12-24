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

::TransactionTypeFactory <- class(::JObject) {
    static jclassname = "TransactionTypeFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransactionTypeFactory"];
    SALE = null;
    CREDIT = null;
    AUTHORIZATION = null;
    DELAYEDCAPTURE = null;
    VOID = null;
    INQUIRY = null;

    function initFields_TransactionTypeFactory() {
        this.SALE = ::TransactionType().jinit_TransactionType_1("Sale");
        this.CREDIT = ::TransactionType().jinit_TransactionType_1("Credit");
        this.AUTHORIZATION = ::TransactionType().jinit_TransactionType_1("Authorization");
        this.DELAYEDCAPTURE = ::TransactionType().jinit_TransactionType_1("Delayed Capture");
        this.VOID = ::TransactionType().jinit_TransactionType_1("Void");
        this.INQUIRY = ::TransactionType().jinit_TransactionType_1("Inquiry");
    }

    function jinit_TransactionTypeFactory_0() {
        if (::TransactionTypeFactory.jclinitstate[0] != 3) ::jclinit(::TransactionTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransactionTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::TransactionTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransactionTypeFactory);
            if (!("TransactionTypeFactory.instance" in ::jstatic)) {
                ::jstatic["TransactionTypeFactory.instance"] <- null;
                ::jstatic["TransactionTypeFactory.instance"] <- ::TransactionTypeFactory().jinit_TransactionTypeFactory_0();
            }
        }
        return ::jstatic["TransactionTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransactionTypeFactory.jclinitstate[0] != 3) ::jclinit(::TransactionTypeFactory);
        ::jstatic["TransactionTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransactionTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransactionTypeFactory.staticGet_instance();
    }
}


