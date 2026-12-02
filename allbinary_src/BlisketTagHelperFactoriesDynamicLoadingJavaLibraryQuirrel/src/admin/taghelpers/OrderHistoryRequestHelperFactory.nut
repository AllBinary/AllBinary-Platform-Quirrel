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

::OrderHistoryRequestHelperFactory <- class(::JObject) {
    static jclassname = "OrderHistoryRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_OrderHistoryRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("OrderHistoryRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["OrderHistoryRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.OrderHistoryRequestHelper";
        }
        return ::jstatic["OrderHistoryRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["OrderHistoryRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("OrderHistoryRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["OrderHistoryRequestHelperFactory.FACTORYNAME"] <- "OrderHistoryRequestHelperFactory";
        }
        return ::jstatic["OrderHistoryRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["OrderHistoryRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_OrderHistoryRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderHistoryRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::OrderHistoryRequestHelperFactory.staticGet_FACTORYNAME(), ::OrderHistoryRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


