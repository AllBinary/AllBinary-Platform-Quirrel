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

::StoreFrontsRequestHelperFactory <- class(::JObject) {
    static jclassname = "StoreFrontsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_StoreFrontsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("StoreFrontsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["StoreFrontsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["StoreFrontsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.StoreFrontsRequestHelper";
        }
        return ::jstatic["StoreFrontsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["StoreFrontsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("StoreFrontsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["StoreFrontsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["StoreFrontsRequestHelperFactory.FACTORYNAME"] <- "StoreFrontsRequestHelperFactory";
        }
        return ::jstatic["StoreFrontsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["StoreFrontsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_StoreFrontsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::StoreFrontsRequestHelperFactory.staticGet_FACTORYNAME(), ::StoreFrontsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


