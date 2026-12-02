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
// package views.admin.workflow

::AddValidationView <- class(::WorkFlowView) {
    static jclassname = "AddValidationView";
    static jpackage = "views.admin.workflow";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    abeClientInformation = null;

    function initFields_AddValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
    }
    

    function jinit_AddValidationView_1(transformInfoInterface) {
        ::WorkFlowView.jinit_WorkFlowView_1.call(this, transformInfoInterface);
        this.initFields_AddValidationView();
        this.workFlowInterface = ::NewWorkFlowFactory.getInstance_0().getInstance_3(this.abeClientInformation, this.getPropertiesHashMap_0(), this.getPageContext_0());
        return this;
    }
    

    function isValid_0() {
        try {
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((::WorkFlowEntityFactory.getInstance_0().create2_0().get_2(::jcall(this.workFlowInterface, "getName_0"), this.getTransformInfoInterface_0().getStoreName_0()) != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Workflow already exist", this, "validationInfo()");
                }
                stringBuffer.append_1("The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return ::WorkFlowView.getTransformInfoInterface_0.call(this);
    }
}


