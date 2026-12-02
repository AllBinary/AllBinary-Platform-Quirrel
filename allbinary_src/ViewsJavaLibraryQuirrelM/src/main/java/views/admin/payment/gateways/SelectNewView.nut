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
// package views.admin.payment.gateways

::SelectNewView <- class(::PaymentGatewayViewAbstract) {
    static jclassname = "SelectNewView";
    static jpackage = "views.admin.payment.gateways";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_SelectNewView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_SelectNewView_1(transformInfoInterface) {
        ::PaymentGatewayViewAbstract.jinit_PaymentGatewayViewAbstract_1.call(this, transformInfoInterface);
        this.initFields_SelectNewView();
        return this;
    }
    

    function view_0() {
        try {
            local paymentGatewayEntityInterface = ::PaymentGatewayEntityFactory.getInstance_0();
            local existingGateways = paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(this.getPaymentGatewayPrimaryKey_0().getStoreName_0());
            local allGatewaysLessExisting = ::BasicPaymentTypeUtil.getInstance_0().difference_1(existingGateways);
            return ::PaymentGatewaysView().jinit_PaymentGatewaysView_2(this.getTransformInfoInterface_0(), allGatewaysLessExisting).view_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


