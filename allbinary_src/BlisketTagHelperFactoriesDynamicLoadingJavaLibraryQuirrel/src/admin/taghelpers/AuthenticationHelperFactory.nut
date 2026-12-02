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

::AuthenticationHelperFactory <- class(::JObject) {
    static jclassname = "AuthenticationHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_AuthenticationHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AuthenticationHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AuthenticationHelperFactory.CLASSNAME"] <- null;
            ::jstatic["AuthenticationHelperFactory.CLASSNAME"] <- "admin.taghelpers.AuthenticationHelper";
        }
        return ::jstatic["AuthenticationHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AuthenticationHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("AuthenticationHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["AuthenticationHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["AuthenticationHelperFactory.FACTORYNAME"] <- "AuthenticationHelperFactory";
        }
        return ::jstatic["AuthenticationHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["AuthenticationHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_AuthenticationHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthenticationHelperFactory();
        return this;
    }
    

    // jquirrel overload: HashMap PageContext
    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::AuthenticationHelperFactory.staticGet_FACTORYNAME(), ::AuthenticationHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
    

    // jquirrel overload: HashMap HttpServletRequest
    // Quirrel: getInstance_2 (hashMap, httpServletRequest) left out: Java overloads with the same arity and the same body as the getInstance_2 above (Quirrel rejects a duplicate class member)
}


