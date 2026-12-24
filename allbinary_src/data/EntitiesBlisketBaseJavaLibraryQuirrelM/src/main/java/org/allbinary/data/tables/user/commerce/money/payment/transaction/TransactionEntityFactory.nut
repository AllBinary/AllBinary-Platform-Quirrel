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

::TransactionEntityFactory <- class(::JObject) {
    static jclassname = "TransactionEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.commerce.money.payment.transaction";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransactionEntityFactory"];
    logUtil = null;

    function initFields_TransactionEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransactionEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransactionEntityFactory);
            if (!("TransactionEntityFactory.instance" in ::jstatic)) {
                ::jstatic["TransactionEntityFactory.instance"] <- null;
                ::jstatic["TransactionEntityFactory.instance"] <- ::TransactionEntityFactory().jinit_TransactionEntityFactory_0();
            }
        }
        return ::jstatic["TransactionEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransactionEntityFactory.jclinitstate[0] != 3) ::jclinit(::TransactionEntityFactory);
        ::jstatic["TransactionEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransactionEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransactionEntityFactory.staticGet_instance();
    }
    

    function jinit_TransactionEntityFactory_0() {
        if (::TransactionEntityFactory.jclinitstate[0] != 3) ::jclinit(::TransactionEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransactionEntityFactory();
        return this;
    }
    

    function getTransactionEntityInstance_0() {
        try {
            return ::TransactionEntity().jinit_TransactionEntity_0();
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


