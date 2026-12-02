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
// package views.business.context.modules.storefront.customizer.hedges.header

::InsertHeaderValidationView <- class(::TopBarView) {
    static jclassname = "InsertHeaderValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.hedges.header";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    LOGOPATH = null;

    function initFields_InsertHeaderValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.LOGOPATH = "logo/";
    }
    

    function jinit_InsertHeaderValidationView_1(transformInfoInterface) {
        ::TopBarView.jinit_TopBarView_1.call(this, transformInfoInterface);
        this.initFields_InsertHeaderValidationView();
        local multipartRequestHashMap = ::MultipartRequestParams().jinit_MultipartRequestParams_1(this.getPageContext_0()).toHashMap_0();
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
        local fullPath = ((::URLGLOBALS.getWebappPath_0() + storeFrontInterface.getCurrentHostNamePath_0()) + this.LOGOPATH);
        multipartRequestHashMap.put_2(::LogoData.getInstance_0().IMAGEPATH, fullPath);
        this.heading = ::HeadingValidation().jinit_HeadingValidation_1(multipartRequestHashMap);
        return this;
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function isValid_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("topbarValidation", this, this.commonStrings.IS_VALID);
            }
            local isValid = this.heading.isValid_0();
            if ((isValid == true)) {
                ::CustomizerUtil.getInstance_0().insert_2(this.getTransformInfoInterface_0(), this);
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
            stringBuffer.append_1(this.heading.validationInfo_0());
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
        return ::TopBarView.getTransformInfoInterface_0.call(this);
    }
}


