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

::PaymentTransactionResultHelperFactory <- class(::JObject) {
    static jclassname = "PaymentTransactionResultHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PaymentTransactionResultHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PaymentTransactionResultHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PaymentTransactionResultHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PaymentTransactionResultHelperFactory.CLASSNAME"] <- "admin.taghelpers.PaymentTransactionResultHelper";
        }
        return ::jstatic["PaymentTransactionResultHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PaymentTransactionResultHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PaymentTransactionResultHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PaymentTransactionResultHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PaymentTransactionResultHelperFactory.FACTORYNAME"] <- "PaymentTransactionResultFactory";
        }
        return ::jstatic["PaymentTransactionResultHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PaymentTransactionResultHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PaymentTransactionResultHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentTransactionResultHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PaymentTransactionResultHelperFactory.staticGet_FACTORYNAME(), ::PaymentTransactionResultHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


