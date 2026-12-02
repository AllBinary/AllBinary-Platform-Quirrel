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

::BasicGroupItemsHelperFactory <- class(::JObject) {
    static jclassname = "BasicGroupItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasicGroupItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasicGroupItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasicGroupItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasicGroupItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasicGroupItemsHelper";
        }
        return ::jstatic["BasicGroupItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasicGroupItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasicGroupItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasicGroupItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasicGroupItemsHelperFactory.FACTORYNAME"] <- "BasicGroupItemsHelperFactory";
        }
        return ::jstatic["BasicGroupItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasicGroupItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasicGroupItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGroupItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasicGroupItemsHelperFactory.staticGet_FACTORYNAME(), ::BasicGroupItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


