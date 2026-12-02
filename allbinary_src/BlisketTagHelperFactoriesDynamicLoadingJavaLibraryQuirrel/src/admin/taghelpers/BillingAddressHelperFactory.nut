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

::BillingAddressHelperFactory <- class(::JObject) {
    static jclassname = "BillingAddressHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BillingAddressHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BillingAddressHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BillingAddressHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BillingAddressHelperFactory.CLASSNAME"] <- "admin.taghelpers.BillingAddressHelper";
        }
        return ::jstatic["BillingAddressHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BillingAddressHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BillingAddressHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BillingAddressHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BillingAddressHelperFactory.FACTORYNAME"] <- "BillingAddressHelperFactory";
        }
        return ::jstatic["BillingAddressHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BillingAddressHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BillingAddressHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BillingAddressHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BillingAddressHelperFactory.staticGet_FACTORYNAME(), ::BillingAddressHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


