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

::OrderHelperFactory <- class(::JObject) {
    static jclassname = "OrderHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_OrderHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("OrderHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["OrderHelperFactory.CLASSNAME"] <- null;
            ::jstatic["OrderHelperFactory.CLASSNAME"] <- "admin.taghelpers.OrderHelper";
        }
        return ::jstatic["OrderHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["OrderHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("OrderHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["OrderHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["OrderHelperFactory.FACTORYNAME"] <- "OrderHelperFactory";
        }
        return ::jstatic["OrderHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["OrderHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_OrderHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::OrderHelperFactory.staticGet_FACTORYNAME(), ::OrderHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


