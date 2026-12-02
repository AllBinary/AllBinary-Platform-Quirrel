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

::XmlOptionItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "XmlOptionItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_XmlOptionItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("XmlOptionItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["XmlOptionItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["XmlOptionItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.XmlOptionItemsRequestHelper";
        }
        return ::jstatic["XmlOptionItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["XmlOptionItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("XmlOptionItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["XmlOptionItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["XmlOptionItemsRequestHelperFactory.FACTORYNAME"] <- "XmlOptionHelperFactory";
        }
        return ::jstatic["XmlOptionItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["XmlOptionItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_XmlOptionItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlOptionItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::XmlOptionItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::XmlOptionItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


