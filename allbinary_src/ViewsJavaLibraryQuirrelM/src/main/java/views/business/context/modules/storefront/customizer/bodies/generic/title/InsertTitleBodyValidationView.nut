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

::InsertTitleBodyValidationView <- class(::TitleBodyCustomizerView) {
    static jclassname = "InsertTitleBodyValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.bodies.generic.title";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_InsertTitleBodyValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_InsertTitleBodyValidationView_1(transformInfoInterface) {
        ::TitleBodyCustomizerView.jinit_TitleBodyCustomizerView_1.call(this, transformInfoInterface);
        this.initFields_InsertTitleBodyValidationView();
        local requestHashMap = ::RequestParams().jinit_RequestParams_1(this.getPageContext_0()).toHashMap_0();
        this.titleBody = ::TitleBodyValidation().jinit_TitleBodyValidation_1(requestHashMap);
        return this;
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function isValid_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Started Validation", this, this.commonStrings.IS_VALID);
            }
            local isValid = this.titleBody.isValid_0();
            if ((isValid == true)) {
                ::CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this.titleBody);
            }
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
        try {
            return ::StoreCustomizerComponentUtil.getInstance_0().generate_2(this.abeClientInformation, this.getTransformInfoInterface_0());
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function getTransformInfoInterface_0() {
        return ::TitleBodyCustomizerView.getTransformInfoInterface_0.call(this);
    }
}


