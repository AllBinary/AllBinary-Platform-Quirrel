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
// package views.admin.storefront

::AddValidationStoreFrontView <- class(::HttpContextView) {
    static jclassname = "AddValidationStoreFrontView";
    static jpackage = "views.admin.storefront";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    newStoreFrontInterface = null;

    function initFields_AddValidationStoreFrontView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_AddValidationStoreFrontView_1(transformInfoInterface) {
        ::HttpContextView.jinit_HttpContextView_1.call(this, transformInfoInterface);
        this.initFields_AddValidationStoreFrontView();
        this.newStoreFrontInterface = ::StoreFront().jinit_StoreFront_1(this.getPageContext_0().getRequest_0());
        if ((::jcall(this.newStoreFrontInterface, "getName_0") == null)) {
            this.newStoreFrontInterface.setName_1(this.getWeblisketSession_0().getStoreName_0());
        }
        return this;
    }
    

    function isValid_0() {
        try {
            local valid = true;
            if ((this.newStoreFrontInterface.isValid_0() == false)) {
                valid = false;
            }
            if ((::StoreFrontFactory.getInstance_1(::jcall(this.newStoreFrontInterface, "getName_0")) != null)) {
                valid = false;
            }
            if (::AbFile.createAbFileFromAbPath_1(::AbPath().jinit_AbPath_2(this.getStoreViewsPath_0(), ::StringUtil.getInstance_0().EMPTY_STRING)).isFile_0()) {
                valid = false;
            }
            return valid;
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
    

    function getStoreViewsPath_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
        stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        stringBuffer.append_1(::jcall(this.newStoreFrontInterface, "getName_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((this.newStoreFrontInterface.isValid_0() == false)) {
                stringBuffer.append_1(this.newStoreFrontInterface.validationInfo_0());
            }
            if ((::StoreFrontFactory.getInstance_1(::jcall(this.newStoreFrontInterface, "getName_0")) != null)) {
                stringBuffer.append_1("Store name already used<br/>");
            }
            if (::AbFile.createAbFileFromAbPath_1(::AbPath().jinit_AbPath_2(this.getStoreViewsPath_0(), ::StringUtil.getInstance_0().EMPTY_STRING)).isFile_0()) {
                stringBuffer.append_1("Store name clashes with template name<br/>");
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
    

    function view_0() {
        return ::ValidationOnlyTempUtil.getInstance_0().view_1(this);
    }
    

    function getTransformInfoInterface_0() {
        return ::HttpContextView.getTransformInfoInterface_0.call(this);
    }
}


