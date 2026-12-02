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

::OrderHistoryTag <- class(::TableTag) {
    static jclassname = "OrderHistoryTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    logUtil = null;
    status = null;

    function initFields_OrderHistoryTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.status = null;
    }
    

    function jinit_OrderHistoryTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_OrderHistoryTag();
        this.setTagHelperFactory_1(::OrderHistoryHelperFactory().jinit_OrderHistoryHelperFactory_0());
        this.setTagRequestHelperFactory_1(::OrderHistoryRequestHelperFactory().jinit_OrderHistoryRequestHelperFactory_0());
        return this;
    }
    

    function setStatus_1(value) {
        this.status = value;
    }
    

    function setOrderStatus_0() {
        try {
            local request = this.pageContext.getRequest_0();
            local anyType = ::OrderHistoryRequestHelperFactory().jinit_OrderHistoryRequestHelperFactory_0().getInstance_2(this.getPropertiesHashMap_0(), this.pageContext);
            if ((this.status == null)) {
                local helperClass = ::jgetclass(anyType);
                local method = helperClass.getMethod_2("setOrderStatus", null);
                local result = method.invoke_2(anyType, null);
                return result;
            } else {
                local helperClass = ::jgetclass(anyType);
                local methodParams = [::jgetclass(this.status)];
                local method = helperClass.getMethod_2("setOrderStatus", methodParams);
                local methodArgs = [this.status];
                local result = method.invoke_2(anyType, methodArgs);
                return result;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to set Order Status";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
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
                if ((this.getCommand_0() != null)) {
                    this.getPropertiesHashMap_0().put_2(::OrderHistoryData.staticGet_STATUS(), this.status);
                    if ((::jcall(this.getCommand_0(), "compareTo_1", ::OrderHistoryData.staticGet_SETSTATUS()) == 0)) {
                        this.setOrderStatus_0();
                    } else {
                        return ::TableTag.doStartTag_0.call(this);
                    }
                }
            }
            return ::jinheritedstatic(::OrderHistoryTag, "SKIP_BODY");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::OrderHistoryTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::OrderHistoryTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


