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

::CustomItemsHelperFactory <- class(::JObject) {
    static jclassname = "CustomItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_CustomItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("CustomItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["CustomItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["CustomItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.CustomItemsHelper";
        }
        return ::jstatic["CustomItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["CustomItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("CustomItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["CustomItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["CustomItemsHelperFactory.FACTORYNAME"] <- "CustomItemselperFactory";
        }
        return ::jstatic["CustomItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["CustomItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_CustomItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::CustomItemsHelperFactory.staticGet_FACTORYNAME(), ::CustomItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


