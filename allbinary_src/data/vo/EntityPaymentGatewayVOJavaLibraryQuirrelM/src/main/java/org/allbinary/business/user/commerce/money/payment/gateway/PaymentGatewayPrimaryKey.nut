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
// package org.allbinary.business.user.commerce.money.payment.gateway

::PaymentGatewayPrimaryKey <- class(::JObject) {
    static jclassname = "PaymentGatewayPrimaryKey";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " Serializable ";
    storeName = null;
    name = null;

    function initFields_PaymentGatewayPrimaryKey() {
        ;
        ;
    }
    

    function jinit_PaymentGatewayPrimaryKey_2(storeName, gatewayName) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayPrimaryKey();
        this.setStoreName_1(storeName);
        this.setName_1(gatewayName);
        return this;
    }
    

    function getStoreName_0() {
        return this.storeName;
    }
    

    function setStoreName_1(storeName) {
        this.storeName = storeName;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall("org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey", "getName_0"));
        stringBuffer.append_1(::jcall("org.allbinary.business.context.modules.storefront.StoreFront", "getName_0"));
        stringBuffer.append_1(" =");
        stringBuffer.append_1(this.getStoreName_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::jcall("PaymentGateway", "getName_0"));
        stringBuffer.append_1("=");
        stringBuffer.append_1(this.getName_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


