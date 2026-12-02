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
// package taghelpers

::InventoryHelperFactory <- class(::JObject) {
    static jclassname = "InventoryHelperFactory";
    static jpackage = "taghelpers";
    static jinterfaces = " ";

    function initFields_InventoryHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("InventoryHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["InventoryHelperFactory.CLASSNAME"] <- null;
            ::jstatic["InventoryHelperFactory.CLASSNAME"] <- "taghelpers.InventoryHelper";
        }
        return ::jstatic["InventoryHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["InventoryHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("InventoryHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["InventoryHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["InventoryHelperFactory.FACTORYNAME"] <- "taghelpers.InventoryHelperFactory";
        }
        return ::jstatic["InventoryHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["InventoryHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_InventoryHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventoryHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::InventoryHelperFactory.staticGet_FACTORYNAME(), ::InventoryHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


