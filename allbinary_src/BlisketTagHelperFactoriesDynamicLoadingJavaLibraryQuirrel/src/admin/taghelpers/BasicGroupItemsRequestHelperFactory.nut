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

::BasicGroupItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "BasicGroupItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasicGroupItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasicGroupItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasicGroupItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasicGroupItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasicGroupItemsRequestHelper";
        }
        return ::jstatic["BasicGroupItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasicGroupItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasicGroupItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasicGroupItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasicGroupItemsRequestHelperFactory.FACTORYNAME"] <- "BasicGroupItemsRequestHelperFactory";
        }
        return ::jstatic["BasicGroupItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasicGroupItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasicGroupItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGroupItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasicGroupItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::BasicGroupItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


