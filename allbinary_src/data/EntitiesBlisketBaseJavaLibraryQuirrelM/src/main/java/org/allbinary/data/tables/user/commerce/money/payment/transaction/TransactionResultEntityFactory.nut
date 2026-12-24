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
// package org.allbinary.data.tables.user.commerce.money.payment.transaction

::TransactionResultEntityFactory <- class(::JObject) {
    static jclassname = "TransactionResultEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment.transaction";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransactionResultEntityFactory"];
    logUtil = null;

    function initFields_TransactionResultEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransactionResultEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransactionResultEntityFactory);
            if (!("TransactionResultEntityFactory.instance" in ::jstatic)) {
                ::jstatic["TransactionResultEntityFactory.instance"] <- null;
                ::jstatic["TransactionResultEntityFactory.instance"] <- ::TransactionResultEntityFactory().jinit_TransactionResultEntityFactory_0();
            }
        }
        return ::jstatic["TransactionResultEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransactionResultEntityFactory.jclinitstate[0] != 3) ::jclinit(::TransactionResultEntityFactory);
        ::jstatic["TransactionResultEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransactionResultEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransactionResultEntityFactory.staticGet_instance();
    }
    

    function jinit_TransactionResultEntityFactory_0() {
        if (::TransactionResultEntityFactory.jclinitstate[0] != 3) ::jclinit(::TransactionResultEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransactionResultEntityFactory();
        return this;
    }
    

    function getTransactionResultEntityInstance_0() {
        try {
            return ::TransactionResultEntity().jinit_TransactionResultEntity_0();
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


