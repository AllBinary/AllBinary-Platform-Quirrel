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

::InitHelperFactory <- class(::JObject) {
    static jclassname = "InitHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_InitHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("InitHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["InitHelperFactory.CLASSNAME"] <- null;
            ::jstatic["InitHelperFactory.CLASSNAME"] <- "admin.taghelpers.InitHelper";
        }
        return ::jstatic["InitHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["InitHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("InitHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["InitHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["InitHelperFactory.FACTORYNAME"] <- "InitHelperFactory";
        }
        return ::jstatic["InitHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["InitHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_InitHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::InitHelperFactory.staticGet_FACTORYNAME(), ::InitHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


