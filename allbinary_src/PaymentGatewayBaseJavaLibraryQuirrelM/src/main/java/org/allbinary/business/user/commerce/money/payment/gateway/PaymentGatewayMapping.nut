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

::PaymentGatewayMapping <- class(::JObject) {
    static jclassname = "PaymentGatewayMapping";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " TableMappingInterface ";
    paymentGatewayInterface = null;

    function initFields_PaymentGatewayMapping() {
        ;
    }
    

    function jinit_PaymentGatewayMapping_1(paymentGatewayInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayMapping();
        this.paymentGatewayInterface = paymentGatewayInterface;
        return this;
    }
    

    function toHashMap_0() {
        return this.paymentGatewayInterface.toHashMap_1(false);
    }
    

    function toVector_0() {
        return this.paymentGatewayInterface.toVector_1(false);
    }
    

    function getKey_0() {
        return this.paymentGatewayInterface.getKey_0();
    }
}


