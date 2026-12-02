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

::QuoteRequestHelperFactory <- class(::JObject) {
    static jclassname = "QuoteRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_QuoteRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("QuoteRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["QuoteRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["QuoteRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.QuoteRequestHelper";
        }
        return ::jstatic["QuoteRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["QuoteRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("QuoteRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["QuoteRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["QuoteRequestHelperFactory.FACTORYNAME"] <- "QuodeRequestHelperFactory";
        }
        return ::jstatic["QuoteRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["QuoteRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_QuoteRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_QuoteRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::QuoteRequestHelperFactory.staticGet_FACTORYNAME(), ::QuoteRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


