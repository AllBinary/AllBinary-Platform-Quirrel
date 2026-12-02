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

::PaymentGatewaysView <- class(::HttpStoreComponentView) {
    static jclassname = "PaymentGatewaysView";
    static jpackage = "views.admin.payment.gateways";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    paymentGatewayVector = null;

    function initFields_PaymentGatewaysView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_PaymentGatewaysView_2(transformInfoInterface, gatewayVector) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_PaymentGatewaysView();
        this.paymentGatewayVector = gatewayVector;
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local storeName = this.getTransformInfoInterface_0().getStoreName_0();
            local paymentGatewaysNode = document.createElement_1(::PaymentGatewaysData.staticGet_NAME());
            local size = this.paymentGatewayVector.size_0();
            for (local index = 0; (index < size); index++) {
                local paymentType = this.paymentGatewayVector.get_1(index);
                local hashMap = paymentType.toHashMap_0();
                hashMap.put_2(::EntryData.getInstance_0().DEFAULT, ::jcall(::PaymentTypeUtil.getInstance_0().getDefault_1(storeName).getBasicPaymentType_0(), "getName_0"));
                local paymentGatewayNode = ::ModDomHelper.createNodeWithValueNodes_3(document, ::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"), hashMap);
                paymentGatewaysNode.appendChild_1(paymentGatewayNode);
            }
            return paymentGatewaysNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to view payment gateways";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
}


