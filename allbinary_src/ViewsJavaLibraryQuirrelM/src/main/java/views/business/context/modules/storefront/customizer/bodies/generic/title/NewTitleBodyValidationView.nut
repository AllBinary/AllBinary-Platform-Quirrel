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
// package views.business.context.modules.storefront.customizer.bodies.generic.title

::NewTitleBodyValidationView <- class(::TitleBodyCustomizerView) {
    static jclassname = "NewTitleBodyValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.bodies.generic.title";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_NewTitleBodyValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_NewTitleBodyValidationView_1(transformInfoInterface) {
        ::TitleBodyCustomizerView.jinit_TitleBodyCustomizerView_1.call(this, transformInfoInterface);
        this.initFields_NewTitleBodyValidationView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, "NewTitleBodyValidationView()");
        }
        this.titleBody = ::TitleBodyValidation().jinit_TitleBodyValidation_0();
        return this;
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function isValid_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("View Name: " + ::jcall(this.getTransformInfoInterface_0(), "getName_0")), this, this.commonStrings.IS_VALID);
            }
            {
                ::CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.titleBody);
            }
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
            stringBuffer.append_1(this.titleBody.validationInfo_0());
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
    

    function view_0() {
        return ::ValidationOnlyTempUtil.getInstance_0().view_1(this);
    }
    

    function getTransformInfoInterface_0() {
        return ::TitleBodyCustomizerView.getTransformInfoInterface_0.call(this);
    }
}


