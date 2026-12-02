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

::InventoryRequestHelperFactory <- class(::JObject) {
    static jclassname = "InventoryRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_InventoryRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("InventoryRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["InventoryRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["InventoryRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.InventoryRequestHelper";
        }
        return ::jstatic["InventoryRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["InventoryRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("InventoryRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["InventoryRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["InventoryRequestHelperFactory.FACTORYNAME"] <- "InventoryRequestHelperFactory";
        }
        return ::jstatic["InventoryRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["InventoryRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_InventoryRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventoryRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::InventoryRequestHelperFactory.staticGet_FACTORYNAME(), ::InventoryRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


