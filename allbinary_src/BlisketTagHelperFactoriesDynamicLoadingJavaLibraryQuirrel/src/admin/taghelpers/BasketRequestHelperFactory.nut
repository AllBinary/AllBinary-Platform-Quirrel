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

::BasketRequestHelperFactory <- class(::JObject) {
    static jclassname = "BasketRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasketRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasketRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasketRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasketRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasketRequestHelper";
        }
        return ::jstatic["BasketRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasketRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasketRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasketRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasketRequestHelperFactory.FACTORYNAME"] <- "BasketRequestHelperFactory";
        }
        return ::jstatic["BasketRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasketRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasketRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasketRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasketRequestHelperFactory.staticGet_FACTORYNAME(), ::BasketRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


