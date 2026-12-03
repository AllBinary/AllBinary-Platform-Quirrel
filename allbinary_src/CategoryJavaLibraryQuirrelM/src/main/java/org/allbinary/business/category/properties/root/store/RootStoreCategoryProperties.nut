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
// package org.allbinary.business.category.properties.root.store

::RootStoreCategoryProperties <- class(::JObject) {
    static jclassname = "RootStoreCategoryProperties";
    static jpackage = "org.allbinary.business.category.properties.root.store";
    static jinterfaces = " RootCategoryPropertiesInterface CategoryPropertiesInterface ";
    logUtil = null;
    pathData = null;
    fileAbPath = null;
    abPath = null;
    category = null;
    isRealRoot = false;
    webAppAbPath = null;
    transformInfoInterface = null;

    function initFields_RootStoreCategoryProperties() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.pathData = ::AbPathData.getInstance_0();
        this.fileAbPath = null;
        ;
        ;
        ;
        this.webAppAbPath = null;
        ;
    }
    

    function jinit_RootStoreCategoryProperties_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = ::AbPath.createAbPath_0();
        this.category = ::CategoryData.getInstance_0().ROOTCATEGORY;
        this.isRealRoot = true;
        this.initPath_0();
        this.log_0();
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface AbPath
    function jinit_RootStoreCategoryProperties_2_jo1(transformInfoInterface, categoryAbPath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = categoryAbPath;
        this.category = this.pathData.getNameFromPath_1(::jcall(categoryAbPath, "toString_0"));
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.category)) {
            this.isRealRoot = true;
            this.category = ::CategoryData.getInstance_0().ROOTCATEGORY;
        }
        this.initPath_0();
        this.log_0();
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface Node
    function jinit_RootStoreCategoryProperties_2_jo2(transformInfoInterface, node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        local categoryPath = ::CategoryUtil.getNameFromNode_1(node);
        this.abPath = ::AbPath().jinit_AbPath_2(categoryPath, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.category = this.pathData.getNameFromPath_1(categoryPath);
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.category)) {
            this.isRealRoot = true;
            this.category = ::CategoryData.getInstance_0().ROOTCATEGORY;
        }
        this.initPath_0();
        this.log_0();
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface HashMap
    function jinit_RootStoreCategoryProperties_2_jo3(transformInfoInterface, categoryPropertiesHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        local categoryPath = ::jnewstring(categoryPropertiesHashMap.get_1(::CategoryData.getInstance_0().NAME));
        this.abPath = ::AbPath().jinit_AbPath_2(categoryPath, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.category = this.pathData.getNameFromPath_1(categoryPath);
        if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.category)) {
            this.isRealRoot = true;
            this.category = ::CategoryData.getInstance_0().ROOTCATEGORY;
        }
        this.initPath_0();
        this.log_0();
        return this;
    }

    // Quirrel: Java overloads of jinit_RootStoreCategoryProperties_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_RootStoreCategoryProperties_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "TransformInfoInterface AbPath")) return this.jinit_RootStoreCategoryProperties_2_jo1(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "TransformInfoInterface Node")) return this.jinit_RootStoreCategoryProperties_2_jo2(jarg0, jarg1);
        return this.jinit_RootStoreCategoryProperties_2_jo3(jarg0, jarg1);
    }
    

    function initPath_0() {
        local transformInfoHttpStoreInterface = this.transformInfoInterface;
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(transformInfoHttpStoreInterface.getStoreName_0());
        local postPath = (storeFrontInterface.getCurrentHostNamePath_0() + storeFrontInterface.getCategoryPath_0());
        local httpServletRequest = transformInfoHttpStoreInterface.getPageContext_0().getRequest_0();
        this.webAppAbPath = ::AbPath().jinit_AbPath_2((::jstr(httpServletRequest.getContextPath_0()) + postPath), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.setRootFilePath_1(::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + postPath), ::StringUtil.getInstance_0().EMPTY_STRING));
    }
    

    function isRealRoot_0() {
        return this.isRealRoot;
    }
    

    function isRoot_0() {
        return true;
    }
    

    function getKey_0() {
        return this.getValue_0();
    }
    

    function setPath_1(path) {
        this.abPath = path;
    }
    

    function setRootFilePath_1(value) {
        this.fileAbPath = value;
    }
    

    function getRootFilePath_0() {
        return this.fileAbPath;
    }
    

    function getValue_0() {
        return this.category;
    }
    

    function getWebAppPath_0() {
        return this.webAppAbPath;
    }
    

    function getPath_1(categoryHierarchyInterface) {
        return this.abPath;
    }
    

    function getFileName_0() {
        return ((::jstr(this.getValue_0()) + ::AbPathData.getInstance_0().EXTENSION_SEP) + ::CategoryData.getInstance_0().UNCRYPTED_EXTENSION);
    }
    

    function setValue_1(value) {
        this.category = value;
    }
    

    function isValid_0() {
        return true;
    }
    

    function toHashMap_0() {
        local categoryHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        categoryHashMap.put_2(::CategoryData.getInstance_0().NAME, this.getValue_0());
        return categoryHashMap;
    }
    

    function toVector_0() {
        local categoryVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        categoryVector.add_1(this.getValue_0());
        return categoryVector;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        return null;
    }
    

    function log_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("filePath = ").append_1(::jcall(this.fileAbPath, "toString_0")).append_1("\npath = ").append_1(::jcall(this.abPath, "toString_0")).append_1("\ncategory = ").append_1(this.category), "toString_0"), this, "log()");
        }
    }
}


