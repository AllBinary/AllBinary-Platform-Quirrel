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

::PaymentHelperFactory <- class(::JObject) {
    static jclassname = "PaymentHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PaymentHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PaymentHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PaymentHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PaymentHelperFactory.CLASSNAME"] <- "admin.taghelpers.PaymentHelper";
        }
        return ::jstatic["PaymentHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PaymentHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PaymentHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PaymentHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PaymentHelperFactory.FACTORYNAME"] <- "PaymentHelperFactory";
        }
        return ::jstatic["PaymentHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PaymentHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PaymentHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PaymentHelperFactory.staticGet_FACTORYNAME(), ::PaymentHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


