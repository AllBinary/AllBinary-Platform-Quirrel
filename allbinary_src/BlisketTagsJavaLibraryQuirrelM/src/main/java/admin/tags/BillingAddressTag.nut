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

::BillingAddressTag <- class(::TableTag) {
    static jclassname = "BillingAddressTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    value = null;

    function initFields_BillingAddressTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.value = null;
    }
    

    function jinit_BillingAddressTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_BillingAddressTag();
        this.setTagHelperFactory_1(::BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0());
        this.setTagRequestHelperFactory_1(::BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0());
        return this;
    }
    

    function setValue_1(value) {
        this.value = value;
    }
    

    function set_0() {
        try {
            local anyType = ::BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("set", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to set billing Address";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "set()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setToShippingAddress_0() {
        try {
            local anyType = ::BillingAddressHelperFactory().jinit_BillingAddressHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local addressHelperClass = ::jgetclass(anyType);
            local method = addressHelperClass.getMethod_2("setToShippingAddress", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to Set Billing address to Shipping Address";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setToShippingAddress()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != null)) {
                    if ((::jcall(this.getCommand_0(), "compareTo_1", ::BillingAddressData.staticGet_SELECT()) == 0)) {
                        this.set_0();
                        return this.EVAL_BODY_INCLUDE;
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", ::BillingAddressData.staticGet_SETTOSHIPPINGADDRESS()) == 0)) {
                        this.setToShippingAddress_0();
                    } else {
                        return ::TableTag.doStartTag_0.call(this);
                    }
                }
            }
            return ::jinheritedstatic(::BillingAddressTag, "SKIP_BODY");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BillingAddressTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BillingAddressTag, "SKIP_BODY");
            } else {
                throw jcaught2;
            }
        }
    }
}


