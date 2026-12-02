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

::PermissionItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "PermissionItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PermissionItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PermissionItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PermissionItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PermissionItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.PermissionItemsRequestHelper";
        }
        return ::jstatic["PermissionItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PermissionItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PermissionItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PermissionItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PermissionItemsRequestHelperFactory.FACTORYNAME"] <- "PermissionItemsRequestHelperFactory";
        }
        return ::jstatic["PermissionItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PermissionItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PermissionItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PermissionItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PermissionItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::PermissionItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


