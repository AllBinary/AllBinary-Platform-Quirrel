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
// package org.allbinary.globals

::UrlGlobalsViewFactory <- class(::JObject) {
    static jclassname = "UrlGlobalsViewFactory";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";

    function initFields_UrlGlobalsViewFactory() {
    }
    

    function jinit_UrlGlobalsViewFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UrlGlobalsViewFactory();
        return this;
    }
    

    function getInstance_0() {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            return ::UrlGlobalsView().jinit_UrlGlobalsView_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                logUtil.put_4(commonStrings.EXCEPTION, "GlobalsViewFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


