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
// package views.business.context.modules.storefront.customizer.bodies.generic

::EditGenericBodyValidationView <- class(::GenericBodyCustomizerView) {
    static jclassname = "EditGenericBodyValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.bodies.generic";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_EditGenericBodyValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_EditGenericBodyValidationView_1(transformInfoInterface) {
        ::GenericBodyCustomizerView.jinit_GenericBodyCustomizerView_1.call(this, transformInfoInterface);
        this.initFields_EditGenericBodyValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            local document = ::CustomizerUtil.getInstance_0().getViewDataForComponentsInObjectConfig_1(this.getTransformInfoInterface_0());
            this.body = ::GenericBodyValidation().jinit_GenericBodyValidation_1(document);
            local isValid = this.body.isValid_0();
            return isValid;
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
            stringBuffer.append_1(this.body.validationInfo_0());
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
        return ::GenericBodyCustomizerView.getTransformInfoInterface_0.call(this);
    }
}


