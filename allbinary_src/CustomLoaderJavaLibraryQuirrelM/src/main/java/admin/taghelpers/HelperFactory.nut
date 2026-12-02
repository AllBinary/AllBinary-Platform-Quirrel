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

::HelperFactory <- class(::JObject) {
    static jclassname = "HelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_HelperFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_HelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HelperFactory();
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface String String HashMap HttpServletRequest
    function getInstance_5_jo1(abeClientInformation, factoryName, className, hashMap, httpServletRequest) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local params = ::jnewarray(2, null);
            local classes = ::jnewarray(2, null);
            local abeFactory = ::AbeFactory.getInstance_0();
            classes[0] = ::jgetclass(hashMap);
            classes[1] = abeFactory.getClass_2(abeClientInformation, "javax.servlet.http.HttpServletRequest");
            params[0] = hashMap;
            params[1] = httpServletRequest;
            local anyType = abeFactory.getInstance_4(abeClientInformation, className, classes, params);
            return anyType;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            local error_ = ((("Failed To Get Instance Args: HashMap=" + ::jcall(hashMap, "toString_0")) + " HttpServletRequest=") + ::jstr(httpServletRequest));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                logUtil.put_4(error_, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed To Get Instance";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                logUtil.put_4(error_, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: AbeClientInformationInterface String String HashMap PageContext
    function getInstance_5_jo2(abeClientInformation, factoryName, className, hashMap, pageContext) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local params = ::jnewarray(2, null);
            local classes = ::jnewarray(2, null);
            local abeFactory = ::AbeFactory.getInstance_0();
            classes[0] = ::jgetclass(hashMap);
            classes[1] = abeFactory.getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = hashMap;
            params[1] = pageContext;
            local anyType = abeFactory.getInstance_4(abeClientInformation, className, classes, params);
            return anyType;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local error_ = ((("Failed To Get Instance Args: HashMap=" + ::jcall(hashMap, "toString_0")) + " PageContext=") + ::jstr(pageContext));
                logUtil.put_4(error_, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_5 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_5(jarg0, jarg1, jarg2, jarg3, jarg4) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3, jarg4], "AbeClientInformationInterface String String HashMap HttpServletRequest")) return this.getInstance_5_jo1(jarg0, jarg1, jarg2, jarg3, jarg4);
        return this.getInstance_5_jo2(jarg0, jarg1, jarg2, jarg3, jarg4);
    }
    

    function getInstance_6(abeClientInformation, factoryName, className, hashMap, specialhashMap, pageContext) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local params = ::jnewarray(3, null);
            local classes = ::jnewarray(3, null);
            local abeFactory = ::AbeFactory.getInstance_0();
            classes[0] = ::jgetclass(hashMap);
            classes[1] = ::jgetclass(specialhashMap);
            classes[2] = abeFactory.getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = hashMap;
            params[1] = specialhashMap;
            params[2] = pageContext;
            local anyType = abeFactory.getInstance_4(abeClientInformation, className, classes, params);
            return anyType;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local error_ = ((("Failed To Get Instance Args: HashMap=" + ::jcall(hashMap, "toString_0")) + " PageContext=") + ::jstr(pageContext));
                logUtil.put_4(error_, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function getInstance_3(abeClientInformation, factoryName, className) {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            local anyType = ::AbeFactory.getInstance_0().getInstance_2(abeClientInformation, className);
            return anyType;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "LicensingException")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, (factoryName + "->HelperFactory"), "getInstance(String, String, HashMap, PageContext)", e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
}


