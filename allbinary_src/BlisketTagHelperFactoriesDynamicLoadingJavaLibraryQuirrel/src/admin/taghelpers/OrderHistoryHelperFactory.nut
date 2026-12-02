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

::OrderHistoryHelperFactory <- class(::JObject) {
    static jclassname = "OrderHistoryHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_OrderHistoryHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("OrderHistoryHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryHelperFactory.CLASSNAME"] <- null;
            ::jstatic["OrderHistoryHelperFactory.CLASSNAME"] <- "admin.taghelpers.OrderHistoryHelper";
        }
        return ::jstatic["OrderHistoryHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["OrderHistoryHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("OrderHistoryHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["OrderHistoryHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["OrderHistoryHelperFactory.FACTORYNAME"] <- "OrderHistoryHelperFactory";
        }
        return ::jstatic["OrderHistoryHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["OrderHistoryHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_OrderHistoryHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderHistoryHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::OrderHistoryHelperFactory.staticGet_FACTORYNAME(), ::OrderHistoryHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


