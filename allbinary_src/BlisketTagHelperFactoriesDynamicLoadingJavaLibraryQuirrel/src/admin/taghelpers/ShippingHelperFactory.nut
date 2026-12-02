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

::ShippingHelperFactory <- class(::JObject) {
    static jclassname = "ShippingHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_ShippingHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("ShippingHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["ShippingHelperFactory.CLASSNAME"] <- null;
            ::jstatic["ShippingHelperFactory.CLASSNAME"] <- "admin.taghelpers.ShippingHelper";
        }
        return ::jstatic["ShippingHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["ShippingHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("ShippingHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["ShippingHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["ShippingHelperFactory.FACTORYNAME"] <- "ShippingHelperFactory";
        }
        return ::jstatic["ShippingHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["ShippingHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_ShippingHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::ShippingHelperFactory.staticGet_FACTORYNAME(), ::ShippingHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


