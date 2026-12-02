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

::AuthenticationRequestHelperFactory <- class(::JObject) {
    static jclassname = "AuthenticationRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_AuthenticationRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AuthenticationRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AuthenticationRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["AuthenticationRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.AuthenticationRequestHelper";
        }
        return ::jstatic["AuthenticationRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AuthenticationRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("AuthenticationRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["AuthenticationRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["AuthenticationRequestHelperFactory.FACTORYNAME"] <- "AuthenticationRequestHelperFactory";
        }
        return ::jstatic["AuthenticationRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["AuthenticationRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_AuthenticationRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AuthenticationRequestHelperFactory();
        return this;
    }
    

    // jquirrel overload: HashMap PageContext
    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::AuthenticationRequestHelperFactory.staticGet_FACTORYNAME(), ::AuthenticationRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
    

    // jquirrel overload: HashMap HttpServletRequest
    // Quirrel: getInstance_2 (hashMap, httpServletRequest) left out: Java overloads with the same arity and the same body as the getInstance_2 above (Quirrel rejects a duplicate class member)
}


