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

::OrderItemsHelperFactory <- class(::JObject) {
    static jclassname = "OrderItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_OrderItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("OrderItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["OrderItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["OrderItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.OrderItemsHelper";
        }
        return ::jstatic["OrderItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["OrderItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("OrderItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["OrderItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["OrderItemsHelperFactory.FACTORYNAME"] <- "OrderItemsHelperFactory";
        }
        return ::jstatic["OrderItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["OrderItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_OrderItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OrderItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::OrderItemsHelperFactory.staticGet_FACTORYNAME(), ::OrderItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


