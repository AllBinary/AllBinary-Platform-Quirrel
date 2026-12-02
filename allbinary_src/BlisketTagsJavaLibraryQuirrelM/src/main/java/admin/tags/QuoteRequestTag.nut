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

::QuoteRequestTag <- class(::TableTag) {
    static jclassname = "QuoteRequestTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    storeName = null;

    function initFields_QuoteRequestTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.storeName = null;
    }
    

    function jinit_QuoteRequestTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_QuoteRequestTag();
        this.setTagHelperFactory_1(::QuoteHelperFactory().jinit_QuoteHelperFactory_0());
        this.setTagRequestHelperFactory_1(::QuoteRequestHelperFactory().jinit_QuoteRequestHelperFactory_0());
        return this;
    }
    

    function setStoreName_1(storeName) {
        this.storeName = storeName;
    }
    

    function email_0() {
        try {
            local anyType = ::QuoteHelperFactory().jinit_QuoteHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            local helperClass = ::jgetclass(anyType);
            local method = helperClass.getMethod_2("email", null);
            local result = method.invoke_2(anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to send QuoteRequest emails";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "sendEmail()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if ((this.getCommand_0() != null)) {
                this.getPropertiesHashMap_0().put_2(::StoreFrontData.getInstance_0().NAME, this.storeName);
                if ((::jcall(this.getCommand_0(), "compareTo_1", "EMAIL") == 0)) {
                    this.email_0();
                    return this.EVAL_BODY_INCLUDE;
                } else {
                    return ::TableTag.doStartTag_0.call(this);
                }
            }
            return ::jinheritedstatic(::QuoteRequestTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::QuoteRequestTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::QuoteRequestTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


