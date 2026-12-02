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

::GatewayView <- class(::PaymentGatewayViewAbstract) {
    static jclassname = "GatewayView";
    static jpackage = "views.admin.payment.gateway";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_GatewayView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_GatewayView_1(transformInfoInterface) {
        ::PaymentGatewayViewAbstract.jinit_PaymentGatewayViewAbstract_1.call(this, transformInfoInterface);
        this.initFields_GatewayView();
        return this;
    }
    

    function getFormData_1(request) {
        ::PaymentGatewayViewAbstract.getFormData_1.call(this, request);
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", ::jcall(this.getPaymentGatewayPrimaryKey_0(), "getName_0"))) {
            this.getPaymentGatewayPrimaryKey_0().setName_1(this.getWeblisketSession_0().getPaymentMethod_0());
        }
    }
    

    function view_0() {
        try {
            local paymentGatewayInterface = ::PaymentGatewayEntityFactory.getInstance_0().getPaymentGatewayInterface_2(this.getPaymentGatewayPrimaryKey_0().getStoreName_0(), ::BasicPaymentTypeUtil.getInstance_0().get_1(::jcall(this.getPaymentGatewayPrimaryKey_0(), "getName_0")));
            return ::PaymentGatewayComponent().jinit_PaymentGatewayComponent_2(this.getTransformInfoInterface_0(), paymentGatewayInterface).view_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "edit()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


