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

::XmlOptionItemsHelperFactory <- class(::JObject) {
    static jclassname = "XmlOptionItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_XmlOptionItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("XmlOptionItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["XmlOptionItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["XmlOptionItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.XmlOptionItemsHelper";
        }
        return ::jstatic["XmlOptionItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["XmlOptionItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("XmlOptionItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["XmlOptionItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["XmlOptionItemsHelperFactory.FACTORYNAME"] <- "XmlOptionHelperFactory";
        }
        return ::jstatic["XmlOptionItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["XmlOptionItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_XmlOptionItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlOptionItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::XmlOptionItemsHelperFactory.staticGet_FACTORYNAME(), ::XmlOptionItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


