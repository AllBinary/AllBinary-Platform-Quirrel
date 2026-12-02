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

::CustomItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "CustomItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_CustomItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("CustomItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["CustomItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["CustomItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.CustomItemsRequestHelper";
        }
        return ::jstatic["CustomItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["CustomItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("CustomItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["CustomItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["CustomItemsRequestHelperFactory.FACTORYNAME"] <- "CustomItemsRequestHelperFactory";
        }
        return ::jstatic["CustomItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["CustomItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_CustomItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::CustomItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::CustomItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


