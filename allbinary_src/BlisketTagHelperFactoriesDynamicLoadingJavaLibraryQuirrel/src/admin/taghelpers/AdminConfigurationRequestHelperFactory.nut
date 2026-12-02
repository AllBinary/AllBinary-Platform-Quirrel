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

::AdminConfigurationRequestHelperFactory <- class(::JObject) {
    static jclassname = "AdminConfigurationRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_AdminConfigurationRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("AdminConfigurationRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["AdminConfigurationRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["AdminConfigurationRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.AdminConfigurationRequestHelper";
        }
        return ::jstatic["AdminConfigurationRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["AdminConfigurationRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("AdminConfigurationRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["AdminConfigurationRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["AdminConfigurationRequestHelperFactory.FACTORYNAME"] <- "AdminConfigurationRequestHelperFactory";
        }
        return ::jstatic["AdminConfigurationRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["AdminConfigurationRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_AdminConfigurationRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminConfigurationRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::AdminConfigurationRequestHelperFactory.staticGet_FACTORYNAME(), ::AdminConfigurationRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


