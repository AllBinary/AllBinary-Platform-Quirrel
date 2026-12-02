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

::SpecialItemsHelperFactory <- class(::JObject) {
    static jclassname = "SpecialItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_SpecialItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("SpecialItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["SpecialItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["SpecialItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.SpecialItemsHelper";
        }
        return ::jstatic["SpecialItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["SpecialItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("SpecialItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["SpecialItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["SpecialItemsHelperFactory.FACTORYNAME"] <- "SpecialItemsHelperFactory";
        }
        return ::jstatic["SpecialItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["SpecialItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_SpecialItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpecialItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::SpecialItemsHelperFactory.staticGet_FACTORYNAME(), ::SpecialItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


