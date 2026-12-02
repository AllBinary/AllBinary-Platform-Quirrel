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
// package org.allbinary.logic.visual.transform.info

::TransformInfoHttpFactory <- class(::JObject) {
    static jclassname = "TransformInfoHttpFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";

    function initFields_TransformInfoHttpFactory() {
    }
    

    function jinit_TransformInfoHttpFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoHttpFactory();
        return this;
    }
    

    function getInstance_2(propertiesHashMap, pageContext) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(propertiesHashMap, pageContext);
            if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", weblisketSession.getStoreName_0())) {
                local storeFrontInterface = ::StoreFrontFactory.getInstance_1(weblisketSession.getStoreName_0());
                if ((storeFrontInterface != null)) {
                    return ::TransformInfoHttpStore().jinit_TransformInfoHttpStore_3(storeFrontInterface, propertiesHashMap, pageContext);
                } else {
                    throw ::Exception().jinit_Exception_1(("No StoreFront with: " + weblisketSession.getStoreName_0()));
                }
            } else {
                return ::TransformInfoHttpContext().jinit_TransformInfoHttpContext_2(propertiesHashMap, pageContext);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, "TransformInfoFactory", commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


