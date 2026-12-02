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
// package tags.workflow.processing.basic

//and remove the hidden fields
::BasicWorkFlowTag <- class(::StoreWorkFlowTag) {
    static jclassname = "BasicWorkFlowTag";
    static jpackage = "tags.workflow.processing.basic";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_BasicWorkFlowTag() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_BasicWorkFlowTag_0() {
        ::StoreWorkFlowTag.jinit_StoreWorkFlowTag_0.call(this);
        this.initFields_BasicWorkFlowTag();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function doStartTag_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().JSPTAG)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            this.getPropertiesHashMap_0().put_2(::DynamicObjectData.staticGet_NAME(), "workflows.template.data.BasicStoreWorkFlow");
            return ::StoreWorkFlowTag.doStartTag_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::AbResponseHandler.sendJspTagRedirect_2(this.pageContext, e);
            return ::jinheritedstatic(::BasicWorkFlowTag, "SKIP_BODY");
            } else {
                throw jcaught0;
            }
        }
    }
}


