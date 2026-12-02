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
// package views.admin.payment.gateway

::PaymentGatewayViewAbstract <- class(::TransformInfoHttpComposite) {
    static jclassname = "PaymentGatewayViewAbstract";
    static jpackage = "views.admin.payment.gateway";
    static jinterfaces = " ";
    paymentGatewayPrimaryKey = null;

    function initFields_PaymentGatewayViewAbstract() {
        this.paymentGatewayPrimaryKey = null;
    }
    

    function jinit_PaymentGatewayViewAbstract_1(transformInfoInterface) {
        ::TransformInfoHttpComposite.jinit_TransformInfoHttpComposite_1.call(this, transformInfoInterface);
        this.initFields_PaymentGatewayViewAbstract();
        this.getFormData_1(this.getPageContext_0().getRequest_0());
        return this;
    }
    

    function getFormData_1(request) {
        local storeName = this.getWeblisketSession_0().getStoreName_0();
        local gatewayName = request.getParameter_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
        this.setPaymentGatewayPrimaryKey_1(::PaymentGatewayPrimaryKey().jinit_PaymentGatewayPrimaryKey_2(storeName, gatewayName));
    }
    

    function getPaymentGatewayPrimaryKey_0() {
        return this.paymentGatewayPrimaryKey;
    }
    

    function setPaymentGatewayPrimaryKey_1(paymentGatewayPrimaryKey) {
        this.paymentGatewayPrimaryKey = paymentGatewayPrimaryKey;
    }
}


