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

::PaymentGatewayComponent <- class(::HttpStoreComponentView) {
    static jclassname = "PaymentGatewayComponent";
    static jpackage = "views.admin.payment.gateway";
    static jinterfaces = " ";
    logUtil = null;
    paymentGatewayInterface = null;

    function initFields_PaymentGatewayComponent() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_PaymentGatewayComponent_2(transformInfoInterface, paymentGatewayInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_PaymentGatewayComponent();
        this.paymentGatewayInterface = paymentGatewayInterface;
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        local paymentType = ::BasicPaymentTypeUtil.getInstance_0().get_1(::jcall(this.paymentGatewayInterface, "getName_0"));
        local paymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface_0();
        local domNodeInterface = paymentGatewayDomNodeFactoryInterface.getInstance_1(this.paymentGatewayInterface);
        this.addDomNodeInterface_1(domNodeInterface);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to view payment gateway";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
}


