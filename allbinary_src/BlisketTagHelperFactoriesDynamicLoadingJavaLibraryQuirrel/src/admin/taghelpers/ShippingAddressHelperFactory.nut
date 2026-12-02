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

::ShippingAddressHelperFactory <- class(::JObject) {
    static jclassname = "ShippingAddressHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_ShippingAddressHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("ShippingAddressHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["ShippingAddressHelperFactory.CLASSNAME"] <- null;
            ::jstatic["ShippingAddressHelperFactory.CLASSNAME"] <- "admin.taghelpers.ShippingAddressHelper";
        }
        return ::jstatic["ShippingAddressHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["ShippingAddressHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("ShippingAddressHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["ShippingAddressHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["ShippingAddressHelperFactory.FACTORYNAME"] <- "ShippingAddressHelperFactory";
        }
        return ::jstatic["ShippingAddressHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["ShippingAddressHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_ShippingAddressHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShippingAddressHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::ShippingAddressHelperFactory.staticGet_FACTORYNAME(), ::ShippingAddressHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


