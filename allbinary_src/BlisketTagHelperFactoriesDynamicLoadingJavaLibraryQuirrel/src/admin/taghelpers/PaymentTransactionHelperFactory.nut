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

::PaymentTransactionHelperFactory <- class(::JObject) {
    static jclassname = "PaymentTransactionHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PaymentTransactionHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PaymentTransactionHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PaymentTransactionHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PaymentTransactionHelperFactory.CLASSNAME"] <- "admin.taghelpers.PaymentTransactionHelper";
        }
        return ::jstatic["PaymentTransactionHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PaymentTransactionHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PaymentTransactionHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PaymentTransactionHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PaymentTransactionHelperFactory.FACTORYNAME"] <- "PaymentTransactionFactory";
        }
        return ::jstatic["PaymentTransactionHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PaymentTransactionHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PaymentTransactionHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PaymentTransactionHelperFactory.staticGet_FACTORYNAME(), ::PaymentTransactionHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


