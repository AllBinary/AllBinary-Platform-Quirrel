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

::StoreFrontHelperFactory <- class(::JObject) {
    static jclassname = "StoreFrontHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_StoreFrontHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("StoreFrontHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["StoreFrontHelperFactory.CLASSNAME"] <- null;
            ::jstatic["StoreFrontHelperFactory.CLASSNAME"] <- "admin.taghelpers.StoreFrontHelper";
        }
        return ::jstatic["StoreFrontHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["StoreFrontHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("StoreFrontHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["StoreFrontHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["StoreFrontHelperFactory.FACTORYNAME"] <- "StoreFrontHelperFactory";
        }
        return ::jstatic["StoreFrontHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["StoreFrontHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_StoreFrontHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::StoreFrontHelperFactory.staticGet_FACTORYNAME(), ::StoreFrontHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


