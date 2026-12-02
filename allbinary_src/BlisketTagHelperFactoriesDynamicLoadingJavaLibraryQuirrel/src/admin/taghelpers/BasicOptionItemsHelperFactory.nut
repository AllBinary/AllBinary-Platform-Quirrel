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

::BasicOptionItemsHelperFactory <- class(::JObject) {
    static jclassname = "BasicOptionItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasicOptionItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasicOptionItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasicOptionItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasicOptionItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasicOptionItemsHelper";
        }
        return ::jstatic["BasicOptionItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasicOptionItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasicOptionItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasicOptionItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasicOptionItemsHelperFactory.FACTORYNAME"] <- "BasicOptionItemsHelperFactory";
        }
        return ::jstatic["BasicOptionItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasicOptionItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasicOptionItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicOptionItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasicOptionItemsHelperFactory.staticGet_FACTORYNAME(), ::BasicOptionItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


