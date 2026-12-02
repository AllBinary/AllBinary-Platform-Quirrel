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

::CustomLoaderHelperFactory <- class(::JObject) {
    static jclassname = "CustomLoaderHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_CustomLoaderHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("CustomLoaderHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["CustomLoaderHelperFactory.CLASSNAME"] <- null;
            ::jstatic["CustomLoaderHelperFactory.CLASSNAME"] <- "admin.taghelpers.CustomLoaderHelper";
        }
        return ::jstatic["CustomLoaderHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["CustomLoaderHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("CustomLoaderHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["CustomLoaderHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["CustomLoaderHelperFactory.FACTORYNAME"] <- "CustomLoaderHelperFactory";
        }
        return ::jstatic["CustomLoaderHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["CustomLoaderHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_CustomLoaderHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomLoaderHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        local abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        return ::HelperFactory.getInstance_5(abeClientInformation, ::CustomLoaderHelperFactory.staticGet_FACTORYNAME(), ::CustomLoaderHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
    

    function getInstance_1(abeClientInformation) {
        return ::HelperFactory.getInstance_3(abeClientInformation, ::CustomLoaderHelperFactory.staticGet_FACTORYNAME(), ::CustomLoaderHelperFactory.staticGet_CLASSNAME());
    }
}


