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

::BasicTextEmailHelperFactory <- class(::JObject) {
    static jclassname = "BasicTextEmailHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasicTextEmailHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasicTextEmailHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasicTextEmailHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasicTextEmailHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasicTextEmailHelper";
        }
        return ::jstatic["BasicTextEmailHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasicTextEmailHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasicTextEmailHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasicTextEmailHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasicTextEmailHelperFactory.FACTORYNAME"] <- "BasicTextEmailHelperFactory";
        }
        return ::jstatic["BasicTextEmailHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasicTextEmailHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasicTextEmailHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicTextEmailHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasicTextEmailHelperFactory.staticGet_FACTORYNAME(), ::BasicTextEmailHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


