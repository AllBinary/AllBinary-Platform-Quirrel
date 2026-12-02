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

::QuoteHelperFactory <- class(::JObject) {
    static jclassname = "QuoteHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_QuoteHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("QuoteHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["QuoteHelperFactory.CLASSNAME"] <- null;
            ::jstatic["QuoteHelperFactory.CLASSNAME"] <- "admin.taghelpers.QuoteHelper";
        }
        return ::jstatic["QuoteHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["QuoteHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("QuoteHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["QuoteHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["QuoteHelperFactory.FACTORYNAME"] <- "QuoteHelperFactory";
        }
        return ::jstatic["QuoteHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["QuoteHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_QuoteHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_QuoteHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::QuoteHelperFactory.staticGet_FACTORYNAME(), ::QuoteHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


