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

::AdminConfigurationHelperFactory <- class(::JObject) {
    static jclassname = "AdminConfigurationHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_AdminConfigurationHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AdminConfigurationHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AdminConfigurationHelperFactory.CLASSNAME"] <- null;
            ::jstatic["AdminConfigurationHelperFactory.CLASSNAME"] <- "admin.taghelpers.AdminConfigurationHelper";
        }
        return ::jstatic["AdminConfigurationHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AdminConfigurationHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("AdminConfigurationHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["AdminConfigurationHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["AdminConfigurationHelperFactory.FACTORYNAME"] <- "AdminConfigurationHelperFactory";
        }
        return ::jstatic["AdminConfigurationHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["AdminConfigurationHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_AdminConfigurationHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminConfigurationHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::AdminConfigurationHelperFactory.staticGet_FACTORYNAME(), ::AdminConfigurationHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


