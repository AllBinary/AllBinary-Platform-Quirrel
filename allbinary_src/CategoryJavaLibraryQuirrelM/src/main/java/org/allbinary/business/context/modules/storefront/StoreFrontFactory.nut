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
// package org.allbinary.business.context.modules.storefront

::StoreFrontFactory <- class(::JObject) {
    static jclassname = "StoreFrontFactory";
    static jpackage = "org.allbinary.business.context.modules.storefront";
    static jinterfaces = " ";

    function initFields_StoreFrontFactory() {
    }
    

    function jinit_StoreFrontFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontFactory();
        return this;
    }
    

    function getInstance_1(storeName) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local storeFronts = ::StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0();
            return storeFronts.getStoreFrontInterface_1(storeName);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                logUtil.put_4(commonStrings.EXCEPTION, "StoreFrontFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


