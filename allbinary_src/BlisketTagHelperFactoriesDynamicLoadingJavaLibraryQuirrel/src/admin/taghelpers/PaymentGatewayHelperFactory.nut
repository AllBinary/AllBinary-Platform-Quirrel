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

::PaymentGatewayHelperFactory <- class(::JObject) {
    static jclassname = "PaymentGatewayHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_PaymentGatewayHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("PaymentGatewayHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["PaymentGatewayHelperFactory.CLASSNAME"] <- null;
            ::jstatic["PaymentGatewayHelperFactory.CLASSNAME"] <- "admin.taghelpers.PaymentGatewayHelper";
        }
        return ::jstatic["PaymentGatewayHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["PaymentGatewayHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("PaymentGatewayHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["PaymentGatewayHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["PaymentGatewayHelperFactory.FACTORYNAME"] <- "PaymentGatewayFactory";
        }
        return ::jstatic["PaymentGatewayHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["PaymentGatewayHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_PaymentGatewayHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::PaymentGatewayHelperFactory.staticGet_FACTORYNAME(), ::PaymentGatewayHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


