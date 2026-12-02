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

::BasicOptionItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "BasicOptionItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasicOptionItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasicOptionItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasicOptionItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasicOptionItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasicOptionItemsRequestHelper";
        }
        return ::jstatic["BasicOptionItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasicOptionItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasicOptionItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasicOptionItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasicOptionItemsRequestHelperFactory.FACTORYNAME"] <- "BasicOptionItemsRequestHelperFactory";
        }
        return ::jstatic["BasicOptionItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasicOptionItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasicOptionItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicOptionItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasicOptionItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::BasicOptionItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


