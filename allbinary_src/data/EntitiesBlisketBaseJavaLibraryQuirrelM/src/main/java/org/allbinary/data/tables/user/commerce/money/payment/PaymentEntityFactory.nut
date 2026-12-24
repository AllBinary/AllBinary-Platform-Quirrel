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
// package org.allbinary.data.tables.user.commerce.money.payment

::PaymentEntityFactory <- class(::JObject) {
    static jclassname = "PaymentEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentEntityFactory"];
    logUtil = null;

    function initFields_PaymentEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::PaymentEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::PaymentEntityFactory);
            if (!("PaymentEntityFactory.instance" in ::jstatic)) {
                ::jstatic["PaymentEntityFactory.instance"] <- null;
                ::jstatic["PaymentEntityFactory.instance"] <- ::PaymentEntityFactory().jinit_PaymentEntityFactory_0();
            }
        }
        return ::jstatic["PaymentEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PaymentEntityFactory.jclinitstate[0] != 3) ::jclinit(::PaymentEntityFactory);
        ::jstatic["PaymentEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PaymentEntityFactory.staticGet_instance();
    }
    

    function jinit_PaymentEntityFactory_0() {
        if (::PaymentEntityFactory.jclinitstate[0] != 3) ::jclinit(::PaymentEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentEntityFactory();
        return this;
    }
    

    function getPaymentEntityInstance_0() {
        try {
            return ::PaymentEntity().jinit_PaymentEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


