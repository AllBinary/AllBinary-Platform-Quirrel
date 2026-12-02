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

::StoreFrontsTag <- class(::TableTag) {
    static jclassname = "StoreFrontsTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_StoreFrontsTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_StoreFrontsTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_StoreFrontsTag();
        this.setTagHelperFactory_1(::StoreFrontsHelperFactory().jinit_StoreFrontsHelperFactory_0());
        this.setTagRequestHelperFactory_1(::StoreFrontsRequestHelperFactory().jinit_StoreFrontsRequestHelperFactory_0());
        return this;
    }
    

    function generateSelect_0() {
        try {
            local anyType = this.getTagHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("generateSelect", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to generate storefronts select";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function install_0() {
        try {
            local anyType = this.getTagRequestHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("install", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to generate storefronts select";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function sendStoreCreatedEmails_0() {
        try {
            local anyType = this.getTagRequestHelperFactoryInterface_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local method = ::jgetclass(anyType).getMethod_2("sendStoreCreatedEmails", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to send email";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "sendStoreCreatedEmails()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (this.isEnabled_0()) {
                if ((this.getCommand_0() != null)) {
                    local storeFrontData = ::StoreFrontData.getInstance_0();
                    if ((::jcall(this.getCommand_0(), "compareTo_1", storeFrontData.SELECT) == 0)) {
                        this.pageContext.getOut_0().print_1(this.generateSelect_0());
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", storeFrontData.INSTALL) == 0)) {
                        this.getPropertiesHashMap_0().put_2("current", this.getCurrent_0());
                        this.getPropertiesHashMap_0().put_2("total", this.getTotal_0());
                        if ((::jcall(this.getCurrent_0(), "intValue_0") == ::jcall(this.getTotal_0(), "intValue_0"))) {
                            return ::TagSupport.staticGet_EVAL_BODY_INCLUDE();
                        }
                        this.install_0();
                    } else if ((::jcall(this.getCommand_0(), "compareTo_1", storeFrontData.INSTALL_COMPLETE) == 0)) {
                        this.sendStoreCreatedEmails_0();
                    } else {
                        return ::TableTag.doStartTag_0.call(this);
                    }
                }
            }
            return ::jinheritedstatic(::StoreFrontsTag, "SKIP_BODY");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "LicensingException")) {
                local e = jcaught3;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StoreFrontsTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StoreFrontsTag, "SKIP_BODY");
            } else {
                throw jcaught3;
            }
        }
    }
}


