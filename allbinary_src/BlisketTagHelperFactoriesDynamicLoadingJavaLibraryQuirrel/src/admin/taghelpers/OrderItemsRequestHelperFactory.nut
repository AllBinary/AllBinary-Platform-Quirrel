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

::OrderItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "OrderItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_OrderItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("OrderItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["OrderItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["OrderItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.OrderItemsRequestHelper";
        }
        return ::jstatic["OrderItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["OrderItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("OrderItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["OrderItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["OrderItemsRequestHelperFactory.FACTORYNAME"] <- "OrderItemsRequestHelperFactory";
        }
        return ::jstatic["OrderItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["OrderItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_OrderItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::OrderItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::OrderItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


