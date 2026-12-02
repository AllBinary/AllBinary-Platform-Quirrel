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
// package org.allbinary.business.user.commerce.money.payment

::PaymentFactory <- class(::JObject) {
    static jclassname = "PaymentFactory";
    static jpackage = "org.allbinary.business.user.commerce.money.payment";
    static jinterfaces = " ";

    function initFields_PaymentFactory() {
    }
    

    function jinit_PaymentFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentFactory();
        return this;
    }
    

    function getInstance_1(request) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::Payment().jinit_Payment_1(request);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                logUtil.put_4(commonStrings.EXCEPTION, "PaymentFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


