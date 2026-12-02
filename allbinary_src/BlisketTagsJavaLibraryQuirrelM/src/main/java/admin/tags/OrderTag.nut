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
// package admin.tags

::OrderTag <- class(::CustomTagSupport) {
    static jclassname = "OrderTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    command = null;
    storeName = null;
    propertiesHashMap = null;

    function initFields_OrderTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.command = null;
        this.storeName = null;
        this.propertiesHashMap = null;
    }
    

    function jinit_OrderTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_OrderTag();
        return this;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function process_0() {
        try {
            local anyType = ::OrderHelperFactory().jinit_OrderHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2(this.commonStrings.PROCESS, null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to Process Order: ";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setPaymentGateway_0() {
        try {
            local anyType = ::OrderHelperFactory().jinit_OrderHelperFactory_0().getInstance_2(this.propertiesHashMap, this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("setPaymentGateway", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to setPaymentGateway for Order";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setPaymentGateway()", e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if ((this.command != null)) {
                this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
                this.propertiesHashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
                if ((::jcall(this.command, "compareTo_1", ::GLOBALS2.staticGet_PROCESS()) == 0)) {
                    this.process_0();
                } else if ((::jcall(this.command, "compareTo_1", ::jcall(::PaymentGatewayData.staticGet_NAME(), "toString_0")) == 0)) {
                    if ((this.setPaymentGateway_0() == true)) {
                        return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                    }
                }
            }
            return ::TagSupport.staticGet_SKIP_BODY();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::OrderTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::OrderTag, "SKIP_BODY");
            } else {
                throw jcaught2;
            }
        }
    }
}


