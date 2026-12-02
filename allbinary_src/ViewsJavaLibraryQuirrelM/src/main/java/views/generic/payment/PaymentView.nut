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
// package views.generic.payment

::PaymentView <- class(::HttpStoreComponentView) {
    static jclassname = "PaymentView";
    static jpackage = "views.generic.payment";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;

    function initFields_PaymentView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PaymentView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_PaymentView();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local paymentNode = document.createElement_1(::PaymentData.staticGet_PAYMENT());
            document.appendChild_1(paymentNode);
            local paymentVector = ::PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0().get_1(this.getWeblisketSession_0().getUserName_0());
            local size = paymentVector.size_0();
            for (local index = 0; (index < size); index++) {
                local payment = paymentVector.get_1(index);
                paymentNode.appendChild_1(payment.toXmlNode_1(document));
            }
            return paymentNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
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
            local error_ = "Failed to view Payment";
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


