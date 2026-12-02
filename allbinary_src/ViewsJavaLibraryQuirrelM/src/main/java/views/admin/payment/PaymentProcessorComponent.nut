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
// package views.admin.payment

::PaymentProcessorComponent <- class(::HttpStoreComponentView) {
    static jclassname = "PaymentProcessorComponent";
    static jpackage = "views.admin.payment";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_PaymentProcessorComponent() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PaymentProcessorComponent_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_PaymentProcessorComponent();
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        local paymentProcessorInterface = ::PaymentProcessorInterfaceFactory.getInstance_0().getInstance_1(this.getTransformInfoInterface_0());
        paymentProcessorInterface.process_0();
        local httpTransformInfoInterface = this.getTransformInfoInterface_0();
        httpTransformInfoInterface.getWeblisketSession_0().removeBasket_0();
        this.addDomNodeInterface_1(paymentProcessorInterface);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


