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

::DeleteValidationView <- class(::WorkFlowView) {
    static jclassname = "DeleteValidationView";
    static jpackage = "views.admin.workflow";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    workFlowName = null;

    function initFields_DeleteValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_DeleteValidationView_1(transformInfoInterface) {
        ::WorkFlowView.jinit_WorkFlowView_1.call(this, transformInfoInterface);
        this.initFields_DeleteValidationView();
        this.workFlowName = this.getPageContext_0().getRequest_0().getParameter_1(::WorkFlowData.getInstance_0().NAME);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Name: " + this.workFlowName), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function isValid_0() {
        try {
            if ((this.workFlowName == null)) {
                return false;
            }
            if ((::WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.workFlowName, this.getWeblisketSession_0().getStoreName_0()) == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("WorkFlow does not exist.", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to validate form", this, this.commonStrings.IS_VALID, e);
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
            if ((this.workFlowName == null)) {
                stringBuffer.append_1("WorkFlow name is invalid<br />");
            }
            if ((::WorkFlowEntityFactory.getInstance_0().create2_0().get_2(this.workFlowName, this.getWeblisketSession_0().getStoreName_0()) == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("WorkFlow does not exist.", this, "validationInfo()");
                }
                stringBuffer.append_1("WorkFlow does not exist<br />");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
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


