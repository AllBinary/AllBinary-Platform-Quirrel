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
// package views.business.context.modules.storefront.customizer.includes.style.theme

::EditThemeValidationView <- class(::ThemeCustomizerView) {
    static jclassname = "EditThemeValidationView";
    static jpackage = "views.business.context.modules.storefront.customizer.includes.style.theme";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_EditThemeValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_EditThemeValidationView_1(transformInfoInterface) {
        ::ThemeCustomizerView.jinit_ThemeCustomizerView_1.call(this, transformInfoInterface);
        this.initFields_EditThemeValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            local isValid = true;
            local categoryFactoryInterface = ::StoreThemeCategoryFactory().jinit_StoreThemeCategoryFactory_1(this.getTransformInfoInterface_0());
            local categoryLoaderInterface = ::CategoryLoaderFactory.getInstance_1(categoryFactoryInterface);
            local rootStoreThemeCategoryInterface = categoryFactoryInterface.getRootInstance_0();
            local storeThemeCategoryInterface = categoryLoaderInterface.getAll_1(rootStoreThemeCategoryInterface);
            this.validationInterface = ::StoreThemeCategoryPathValidationView().jinit_StoreThemeCategoryPathValidationView_1(storeThemeCategoryInterface);
            isValid = this.validationInterface.isValid_0();
            local domNodeInterface = this.validationInterface;
            local document = ::DomDocumentHelper.create_0();
            document.appendChild_1(domNodeInterface.toXmlNode_1(document));
            local documentString = ::XmlDocumentHelper.toString_1(document);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.putF_3(("Setting Data: " + documentString), this, this.commonStrings.CONSTRUCTOR);
            }
            this.getTransformInfoInterface_0().setData_1(documentString);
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
            stringBuffer.append_1(this.validationInterface.validationInfo_0());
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
        return ::ThemeCustomizerView.getTransformInfoInterface_0.call(this);
    }
}


