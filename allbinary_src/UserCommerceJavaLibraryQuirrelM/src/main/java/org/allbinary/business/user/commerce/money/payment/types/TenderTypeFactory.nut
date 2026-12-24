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

::TenderTypeFactory <- class(::JObject) {
    static jclassname = "TenderTypeFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    static jclinitstate = [0, "TenderTypeFactory"];
    CREDITCARD = null;
    CHECK = null;
    ACH = null;

    function initFields_TenderTypeFactory() {
        this.CREDITCARD = ::TenderType().jinit_TenderType_1("Credit Card");
        this.CHECK = ::TenderType().jinit_TenderType_1("Check");
        this.ACH = ::TenderType().jinit_TenderType_1("Ach");
    }

    function jinit_TenderTypeFactory_0() {
        if (::TenderTypeFactory.jclinitstate[0] != 3) ::jclinit(::TenderTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TenderTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::TenderTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::TenderTypeFactory);
            if (!("TenderTypeFactory.instance" in ::jstatic)) {
                ::jstatic["TenderTypeFactory.instance"] <- null;
                ::jstatic["TenderTypeFactory.instance"] <- ::TenderTypeFactory().jinit_TenderTypeFactory_0();
            }
        }
        return ::jstatic["TenderTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TenderTypeFactory.jclinitstate[0] != 3) ::jclinit(::TenderTypeFactory);
        ::jstatic["TenderTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TenderTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TenderTypeFactory.staticGet_instance();
    }
}


