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

::PaymentTag <- class(::TableTag) {
    static jclassname = "PaymentTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    storeName = null;
    propertiesHashMap = null;

    function initFields_PaymentTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.storeName = null;
        this.propertiesHashMap = null;
    }
    

    function jinit_PaymentTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_PaymentTag();
        this.setTagHelperFactory_1(::PaymentHelperFactory().jinit_PaymentHelperFactory_0());
        this.setTagRequestHelperFactory_1(::PaymentHelperFactory().jinit_PaymentHelperFactory_0());
        return this;
    }
    

    function setStoreName_1(value) {
        this.storeName = value;
    }
    

    function select_0() {
        try {
            local anyType = ::PaymentHelperFactory().jinit_PaymentHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("select", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to select Payment";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "selectPayment()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                this.propertiesHashMap = ::StdUtil.getInstance_0().createHashMap_0();
                this.propertiesHashMap.put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
                if ((this.getCommand_0() != null)) {
                    if ((::jcall(this.getCommand_0(), "compareTo_1", ::PaymentData.staticGet_SELECT()) == 0)) {
                        local output = this.select_0();
                        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut_0().print_1((output + "<br />"));
                        }
                        return this.EVAL_BODY_INCLUDE;
                    } else {
                        return ::TableTag.doStartTag_0.call(this);
                    }
                }
            }
            return ::jinheritedstatic(::PaymentTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::PaymentTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::PaymentTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


