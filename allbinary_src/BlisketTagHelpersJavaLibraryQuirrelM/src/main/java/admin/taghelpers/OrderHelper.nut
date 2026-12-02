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
// package admin.taghelpers

::OrderHelper <- class(::TagHelper) {
    static jclassname = "OrderHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    weblisketSession = null;
    storeFrontInterface = null;
    propertiesHashMap = null;
    pageContext = null;
    request = null;

    function initFields_OrderHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.storeFrontInterface = null;
        ;
        ;
        ;
    }
    

    function jinit_OrderHelper_2(propertiesHashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_OrderHelper();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = pageContext.getRequest_0();
        local storeName = propertiesHashMap.get_1(::StoreFrontData.getInstance_0().NAME);
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", storeName)) {
            this.storeFrontInterface = ::StoreFrontFactory.getInstance_1(storeName);
        }
        this.weblisketSession = ::WeblisketSession().jinit_WeblisketSession_2(this.propertiesHashMap, this.pageContext);
        return this;
    }
    

    function setPaymentGateway_0() {
        try {
            local paymentGatewayBoolean = false;
            local orderInterface = this.weblisketSession.getOrder_0();
            local requestPaymentGateway = this.request.getParameter_1(::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0"));
            if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", requestPaymentGateway)) {
                this.weblisketSession.setPaymentMethod_1(requestPaymentGateway);
                orderInterface.setPaymentMethod_1(requestPaymentGateway);
                paymentGatewayBoolean = true;
            }
            local paymentGatewayEntityInterface = ::PaymentGatewayEntityFactory.getInstance_0();
            local paymentTypeVector = paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(this.weblisketSession.getStoreName_0());
            if ((paymentTypeVector.size_0() == 1)) {
                local paymentType = paymentTypeVector.get_1(0);
                local paymentGatewayInterface = paymentGatewayEntityInterface.getPaymentGatewayInterface_2(this.weblisketSession.getStoreName_0(), paymentType);
                local paymentGateway = ::jcall(paymentGatewayInterface, "getName_0");
                this.weblisketSession.setPaymentMethod_1(paymentGateway);
                orderInterface.setPaymentMethod_1(paymentGateway);
                paymentGatewayBoolean = true;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Successfully set PaymentGateway Order: ");
                stringBuffer.append_1(orderInterface.getId_0());
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(orderInterface.getPaymentMethod_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "setPaymentGateway()");
            }
            return paymentGatewayBoolean;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failed to set PaymentGateway for Order: ");
                try {
                    local orderInterface = this.weblisketSession.getOrder_0();
                    if ((orderInterface != null)) {
                        stringBuffer.append_1(orderInterface.getId_0());
                        stringBuffer.append_1(" to: ");
                        stringBuffer.append_1(orderInterface.getPaymentMethod_0());
                    }
                } catch (jcaught1v) {
                    local jcaught1 = ::jcatch(jcaught1v);
                    if (::jinstanceof(jcaught1, "Exception")) {
                        local ex = jcaught1;
                    stringBuffer.append_1(" Exception Getting");
                    } else {
                        throw jcaught1;
                    }
                }
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "setPaymentGateway()", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function process_0() {
        try {
            local order = this.weblisketSession.getOrder_0();
            order.setStoreName_1(::jcall(this.storeFrontInterface, "getName_0"));
            local result = ::OrderProcessorUtil.getInstance_0().process_2(this.weblisketSession.getUserName_0(), order);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(("Successfully Processed Order: " + result), this, "processOrder()");
            }
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Failed to Process Order: ");
            try {
                stringBuffer.append_1(this.weblisketSession.getOrder_0().getId_0());
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local ex = jcaught3;
                stringBuffer.append_1(" Exception Getting Id");
                } else {
                    throw jcaught3;
                }
            }
            local error_ = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
}


