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

::StoreFrontsHelperFactory <- class(::JObject) {
    static jclassname = "StoreFrontsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_StoreFrontsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("StoreFrontsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["StoreFrontsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["StoreFrontsHelperFactory.CLASSNAME"] <- "admin.taghelpers.StoreFrontsHelper";
        }
        return ::jstatic["StoreFrontsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["StoreFrontsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("StoreFrontsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["StoreFrontsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["StoreFrontsHelperFactory.FACTORYNAME"] <- "StoreFrontsHelperFactory";
        }
        return ::jstatic["StoreFrontsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["StoreFrontsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_StoreFrontsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::StoreFrontsHelperFactory.staticGet_FACTORYNAME(), ::StoreFrontsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


