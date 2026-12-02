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

::SpecialItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "SpecialItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_SpecialItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("SpecialItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["SpecialItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["SpecialItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.SpecialItemsRequestHelper";
        }
        return ::jstatic["SpecialItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["SpecialItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("SpecialItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["SpecialItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["SpecialItemsRequestHelperFactory.FACTORYNAME"] <- "SpecialItemsRequestHelperFactory";
        }
        return ::jstatic["SpecialItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["SpecialItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_SpecialItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpecialItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::SpecialItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::SpecialItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


