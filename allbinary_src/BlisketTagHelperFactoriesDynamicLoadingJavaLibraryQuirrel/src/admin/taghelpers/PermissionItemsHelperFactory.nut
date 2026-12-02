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

::PermissionItemsHelperFactory <- class(::JObject) {
    static jclassname = "PermissionItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PermissionItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PermissionItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PermissionItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PermissionItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.PermissionItemsHelper";
        }
        return ::jstatic["PermissionItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PermissionItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PermissionItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PermissionItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PermissionItemsHelperFactory.FACTORYNAME"] <- "PermissionItemsHelperFactory";
        }
        return ::jstatic["PermissionItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PermissionItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PermissionItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PermissionItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PermissionItemsHelperFactory.staticGet_FACTORYNAME(), ::PermissionItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


