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
// package org.allbinary.business.category.properties.root

::RootCategoryPropertiesAbstract <- class(::JObject) {
    static jclassname = "RootCategoryPropertiesAbstract";
    static jpackage = "org.allbinary.business.category.properties.root";
    static jinterfaces = " RootCategoryPropertiesInterface ";
    category = null;
    fileName = null;

    function initFields_RootCategoryPropertiesAbstract() {
        this.category = ::CategoryData.getInstance_0().ROOTCATEGORY;
        this.fileName = ((this.category + ::AbPathData.getInstance_0().EXTENSION_SEP) + ::CategoryData.getInstance_0().UNCRYPTED_EXTENSION);
    }
    

    function jinit_RootCategoryPropertiesAbstract_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootCategoryPropertiesAbstract();
        return this;
    }
    

    function getKey_0() {
        return this.getValue_0();
    }
    

    function getValue_0() {
        return this.category;
    }
    

    function setValue_1(value) {
        throw ::Exception().jinit_Exception_1("No Value Allowed");
    }
    

    // jquirrel overload: AbPath
    function setRootFilePath_1_jo1(value) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    // jquirrel overload: String
    function setRootFilePath_1_jo2(value) {
        throw ::Exception().jinit_Exception_1("No Value Allowed");
    }

    // Quirrel: Java overloads of setRootFilePath_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function setRootFilePath_1(jarg0) {
        if (::jquirreloverload([jarg0], "AbPath")) return this.setRootFilePath_1_jo1(jarg0);
        return this.setRootFilePath_1_jo2(jarg0);
    }
    

    function getRootFilePath_0() {
        throw ::Exception().jinit_Exception_1("No Value Allowed");
    }
    

    function isRealRoot_0() {
        throw ::Exception().jinit_Exception_1("No A Real Root");
    }
    

    function isRoot_0() {
        throw ::Exception().jinit_Exception_1("Root but not implemented");
    }
    

    function getWebAppPath_1(categoryHierarchyInterface) {
        throw ::Exception().jinit_Exception_1("Not Root");
    }
    

    function getPath_1(categoryHierarchyInterface) {
        return ::AbPath.createAbPath_0();
    }
    

    function getFileName_0() {
        return this.fileName;
    }
    

    function isValid_0() {
        return true;
    }
    

    function toHashMap_0() {
        local categoryHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        categoryHashMap.put_2(::CategoryData.getInstance_0().NAME, this.category);
        return categoryHashMap;
    }
    

    function toVector_0() {
        local categoryVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        categoryVector.add_1(this.category);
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
}


