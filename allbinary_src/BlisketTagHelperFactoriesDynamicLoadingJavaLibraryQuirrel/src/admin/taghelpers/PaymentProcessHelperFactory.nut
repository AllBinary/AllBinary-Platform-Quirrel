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

::PaymentProcessHelperFactory <- class(::JObject) {
    static jclassname = "PaymentProcessHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PaymentProcessHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PaymentProcessHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PaymentProcessHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PaymentProcessHelperFactory.CLASSNAME"] <- "admin.taghelpers.PaymentProcessHelper";
        }
        return ::jstatic["PaymentProcessHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PaymentProcessHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PaymentProcessHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PaymentProcessHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PaymentProcessHelperFactory.FACTORYNAME"] <- "PaymentProcessFactory";
        }
        return ::jstatic["PaymentProcessHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PaymentProcessHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PaymentProcessHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentProcessHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PaymentProcessHelperFactory.staticGet_FACTORYNAME(), ::PaymentProcessHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


