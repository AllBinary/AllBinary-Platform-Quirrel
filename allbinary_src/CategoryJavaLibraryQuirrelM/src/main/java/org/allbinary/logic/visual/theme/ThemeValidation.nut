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
// package org.allbinary.logic.visual.theme

::ThemeValidation <- class(::JObject) {
    static jclassname = "ThemeValidation";
    static jpackage = "org.allbinary.logic.visual.theme";
    static jinterfaces = " ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface ";
    logUtil = null;
    commonStrings = null;
    transformInfoInterface = null;
    styleValidationInterface = null;
    themeName = null;
    themePreviewImageName = null;
    webAppAbPath = null;
    categoryAbPath = null;
    fileAbPath = null;

    function initFields_ThemeValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        this.fileAbPath = null;
    }
    

    function jinit_ThemeValidation_3(transformInfoInterface, cssStyleValidation, categoryThemePath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThemeValidation();
        this.transformInfoInterface = transformInfoInterface;
        local pathData = ::AbPathData.getInstance_0();
        local pathUtil = ::PathUtil.getInstance_0();
        this.categoryAbPath = pathUtil.removeNameFromPath_1(categoryThemePath);
        this.themeName = pathData.getNameFromPath_1(categoryThemePath);
        this.styleValidationInterface = cssStyleValidation;
        this.init_0();
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface HashMap
    function jinit_ThemeValidation_2_jo1(transformInfoInterface, hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThemeValidation();
        this.transformInfoInterface = transformInfoInterface;
        local categoryThemeAbPath = ::AbPath().jinit_AbPath_2(hashMap.get_1(::ThemeData.getInstance_0().PATH), ::StringUtil.getInstance_0().EMPTY_STRING);
        local pathData = ::AbPathData.getInstance_0();
        local pathUtil = ::PathUtil.getInstance_0();
        this.categoryAbPath = pathUtil.removeNameFromPath_1(::jcall(categoryThemeAbPath, "toString_0"));
        this.themeName = pathData.getNameFromPath_1(::jcall(categoryThemeAbPath, "toString_0"));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("CategoryThemePath: ");
            stringBuffer.append_1(::jcall(categoryThemeAbPath, "toString_0"));
            stringBuffer.append_1(" & CategoryPath: ");
            stringBuffer.append_1(::jcall(this.categoryAbPath, "toString_0"));
            stringBuffer.append_1(" & ThemeName: ");
            stringBuffer.append_1(this.themeName);
            this.logUtil.putF_3("Http Request Constructor", this, ::jcall(stringBuffer, "toString_0"));
        }
        this.init_0();
        return this;
    }
    

    // jquirrel overload: StoreThemeCategoryInterface Node
    function jinit_ThemeValidation_2_jo2(storeThemeCategoryInterface, node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThemeValidation();
        this.transformInfoInterface = storeThemeCategoryInterface.getTransformInfoInterface_0();
        this.categoryAbPath = storeThemeCategoryInterface.getPath_0();
        local themeNameNode = ::DomSearchHelper.getNode_2(::ThemeData.getInstance_0().NAME, node.getChildNodes_0());
        local valueNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), themeNameNode.getChildNodes_0());
        this.themeName = ::DomNodeHelper.getTextNodeValue_1(valueNode);
        local previewImageNameNode = ::DomSearchHelper.getNode_2(::ThemeData.getInstance_0().PREVIEW_IMAGE_NAME, node.getChildNodes_0());
        local previewImageNameValueNode = ::DomSearchHelper.getNode_2(::DomData.staticGet_VALUE(), previewImageNameNode.getChildNodes_0());
        this.themePreviewImageName = ::DomNodeHelper.getTextNodeValue_1(previewImageNameValueNode);
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath_0();
        this.init_1(storeThemeCategoryInterface);
        return this;
    }

    // Quirrel: Java overloads of jinit_ThemeValidation_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_ThemeValidation_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "TransformInfoInterface HashMap")) return this.jinit_ThemeValidation_2_jo1(jarg0, jarg1);
        return this.jinit_ThemeValidation_2_jo2(jarg0, jarg1);
    }
    

    function init_0() {
        local categoryFactoryInterface = ::StoreThemeCategoryFactory().jinit_StoreThemeCategoryFactory_1(this.getTransformInfoInterface_0());
        local categoryLoaderInterface = ::CategoryLoaderFactory.getInstance_1(categoryFactoryInterface);
        local rootStoreThemeCategoryInterface = categoryFactoryInterface.getRootInstance_0();
        this.init_1(rootStoreThemeCategoryInterface);
    }
    

    function init_1(storeThemeCategoryInterface) {
        this.fileAbPath = ::AbPath().jinit_AbPath_2((::jcall(storeThemeCategoryInterface.getRootFilePath_0(), "toString_0") + ::jcall(this.categoryAbPath, "toString_0")), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath_0();
    }
    

    function getTransformInfoInterface_0() {
        return this.transformInfoInterface;
    }
    

    function getName_0() {
        return this.themeName;
    }
    

    function getPreviewImageName_0() {
        return this.themePreviewImageName;
    }
    

    function getPreviewImagePath_0() {
        return (::jcall(this.webAppAbPath, "toString_0") + ::jcall(this.categoryAbPath, "toString_0"));
    }
    

    function getPath_0() {
        return ::jcall(this.categoryAbPath, "toString_0");
    }
    

    function getCssStyleValidation_0() {
        if ((this.styleValidationInterface == null)) {
            local cssStyleFileAbPath = ::AbPath().jinit_AbPath_2(::jcall(this.fileAbPath, "toString_0"), ((this.themeName + ::AbPathData.getInstance_0().EXTENSION_SEP) + ::CategoryData.getInstance_0().UNCRYPTED_EXTENSION));
            local cryptFileReader = ::CryptFileReader().jinit_CryptFileReader_2(::CategoryData.getInstance_0().UNCRYPTED_EXTENSION, ::CategoryData.getInstance_0().ENCRYPTED_EXTENSION);
            local document = ::DomDocumentHelper.create_1(cryptFileReader.get_1(cssStyleFileAbPath));
            this.styleValidationInterface = ::CssStyleValidation().jinit_CssStyleValidation_1(document);
        }
        return this.styleValidationInterface;
    }
    

    function isValid_0() {
        try {
            local isValid = true;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!::StringValidationUtil.getInstance_0().isValidRequired_3(::jcall(this.categoryAbPath, "toString_0"), ::AbSqlData.staticGet_MINSTRING(), ::AbSqlData.staticGet_MAXSTRING())) {
                isValid = false;
            }
            if (!::StringValidationUtil.getInstance_0().isValidRequired_3(this.themeName, ::AbSqlData.staticGet_MINSTRING(), ::AbSqlData.staticGet_MAXSTRING())) {
                isValid = false;
            }
            if (!::jcall(this.getCssStyleValidation_0().isValid_0(), "booleanValue_0")) {
                isValid = false;
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("End: " + ::jstr(isValid)), this, this.commonStrings.IS_VALID);
            }
            return isValid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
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
            stringBuffer.append_1("Theme Validation Error");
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
    

    function getKey_0() {
        return this.getName_0();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.getName_0());
        vector.add_1(this.getPath_0());
        vector.add_1(this.getPreviewImageName_0());
        vector.add_1(this.getPreviewImagePath_0());
        return vector;
    }
    

    function toHashMap_0() {
        local themeData = ::ThemeData.getInstance_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(themeData.NAME, this.getName_0());
        hashMap.put_2(themeData.PATH, this.getPath_0());
        hashMap.put_2(themeData.PREVIEW_IMAGE_NAME, this.getPreviewImageName_0());
        hashMap.put_2(themeData.PREVIEW_IMAGE_PATH, this.getPreviewImagePath_0());
        return hashMap;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::ThemeData.getInstance_0().NAME, this.toHashMap_0());
        local domNodeInterface = this.getCssStyleValidation_0();
        node.appendChild_1(domNodeInterface.toXmlNode_1(document));
        return node;
    }
}


