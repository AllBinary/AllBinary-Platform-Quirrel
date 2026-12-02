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
// package tags

//and hidden field removal
::StoreWorkFlowTag <- class(::HelperTag) {
    static jclassname = "StoreWorkFlowTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    logUtil = null;
    viewName = null;
    viewFile = null;

    function initFields_StoreWorkFlowTag() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.viewName = null;
        this.viewFile = null;
    }
    

    function jinit_StoreWorkFlowTag_0() {
        ::HelperTag.jinit_HelperTag_1.call(this, ::StoreTagWorkFlowHelperFactory().jinit_StoreTagWorkFlowHelperFactory_0());
        this.initFields_StoreWorkFlowTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function setName_1(value) {
        this.viewName = value;
        this.getPropertiesHashMap_0().put_2(::TransformInfoData.getInstance_0().NAME, this.viewName);
    }
    

    function process_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
            }
            local helperClass = ::jgetclass(this.getHelper_0());
            local method = helperClass.getMethod_2(this.commonStrings.PROCESS, null);
            local result = method.invoke_2(this.getHelper_0(), null);
            return ::jcall(result, "intValue_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper_0();
            return this.process_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagLicensingRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StoreWorkFlowTag, "SKIP_BODY");
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::StoreWorkFlowTag, "SKIP_BODY");
            } else {
                throw jcaught1;
            }
        }
    }
}


