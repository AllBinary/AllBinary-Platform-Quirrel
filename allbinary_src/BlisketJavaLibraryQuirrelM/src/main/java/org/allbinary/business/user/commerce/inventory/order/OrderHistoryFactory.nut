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
// package org.allbinary.business.user.commerce.inventory.order

//Retrieves a single order for a user
::OrderHistoryFactory <- class(::JObject) {
    static jclassname = "OrderHistoryFactory";
    static jpackage = "org.allbinary.business.user.commerce.inventory.order";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_OrderHistoryFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_OrderHistoryFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderHistoryFactory();
        return this;
    }
    

    function getInstance_1(id) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local orderHistoryEntityInterface = ::OrderHistoryEntity().jinit_OrderHistoryEntity_0();
            return orderHistoryEntityInterface.getOrder_1(id);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                logUtil.put_4(commonStrings.EXCEPTION, "OrderHistoryFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


