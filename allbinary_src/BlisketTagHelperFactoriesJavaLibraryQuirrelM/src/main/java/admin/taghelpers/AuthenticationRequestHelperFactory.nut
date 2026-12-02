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
// package admin.taghelpers

::AuthenticationRequestHelperFactory <- class(::TagHelperFactory) {
    static jclassname = "AuthenticationRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_AuthenticationRequestHelperFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_AuthenticationRequestHelperFactory_0() {
        ::TagHelperFactory.jinit_TagHelperFactory_0.call(this);
        this.initFields_AuthenticationRequestHelperFactory();
        return this;
    }
    

    // jquirrel overload: HashMap PageContext
    function getInstance_2_jo1(hashMap, pageContext) {
        try {
            return ::AuthenticationRequestHelper().jinit_AuthenticationRequestHelper_2(hashMap, pageContext);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: HashMap HttpServletRequest
    function getInstance_2_jo2(hashMap, httpServletRequest) {
        try {
            return ::AuthenticationRequestHelper().jinit_AuthenticationRequestHelper_2(hashMap, httpServletRequest);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "HashMap PageContext")) return this.getInstance_2_jo1(jarg0, jarg1);
        return this.getInstance_2_jo2(jarg0, jarg1);
    }
}


