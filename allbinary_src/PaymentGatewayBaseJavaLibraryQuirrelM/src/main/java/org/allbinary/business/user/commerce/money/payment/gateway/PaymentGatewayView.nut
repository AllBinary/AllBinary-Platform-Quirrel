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

::PaymentGatewayView <- class(::JObject) {
    static jclassname = "PaymentGatewayView";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    paymentGatewayInterface = null;

    function initFields_PaymentGatewayView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_PaymentGatewayView_1(paymentGatewayInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayView();
        this.paymentGatewayInterface = paymentGatewayInterface;
        return this;
    }
    

    function getPaymentGatewayInterface_0() {
        return this.paymentGatewayInterface;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "toXmlNode");
            }
            local hashMap = ::PaymentGatewayMapping().jinit_PaymentGatewayMapping_1(this.paymentGatewayInterface).toHashMap_0();
            hashMap.putAll_1(this.toHashMap_0());
            local paymentGatewayNode = ::ModDomHelper.createNodeWithValueNodes_3(document, ::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), hashMap);
            return paymentGatewayNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlNode", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


