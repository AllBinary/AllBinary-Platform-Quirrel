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
// package org.allbinary.business.category.store.theme

::StoreThemeCategory <- class(::Category) {
    static jclassname = "StoreThemeCategory";
    static jpackage = "org.allbinary.business.category.store.theme";
    static jinterfaces = " StoreThemeCategoryInterface ";
    transformInfoInterface = null;
    themeVector = null;

    function initFields_StoreThemeCategory() {
        ;
        ;
    }
    

    function jinit_StoreThemeCategory_3(transformInfoInterface, categoryPropertiesFactoryInterface, level) {
        ::Category.jinit_Category_2.call(this, categoryPropertiesFactoryInterface, level);
        this.initFields_StoreThemeCategory();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function jinit_StoreThemeCategory_4(transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) {
        ::Category.jinit_Category_3.call(this, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        this.initFields_StoreThemeCategory();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function jinit_StoreThemeCategory_4(transformInfoInterface, node, categoryPropertiesFactoryInterface, level) {
        ::Category.jinit_Category_2.call(this, categoryPropertiesFactoryInterface, level);
        this.initFields_StoreThemeCategory();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.addThemes_1(node);
        return this;
    }
    

    function jinit_StoreThemeCategory_5(transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) {
        ::Category.jinit_Category_3.call(this, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        this.initFields_StoreThemeCategory();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.addThemes_1(node);
        return this;
    }
    

    function getTransformInfoInterface_0() {
        return this.transformInfoInterface;
    }
    

    function addThemes_1(node) {
        local themesNode = ::DomSearchHelper.getNode_2(::ThemesData.getInstance_0().NAME, node.getChildNodes_0());
        local nodeList = themesNode.getChildNodes_0();
        for (local index = 0; (index < nodeList.getLength_0()); index++) {
            local themeNode = nodeList.item_1(index);
            if ((::jcall(themeNode.getNodeName_0(), "compareTo_1", ::ThemeData.getInstance_0().NAME) == 0)) {
                this.themeVector.add_1(::ThemeValidation().jinit_ThemeValidation_2(this, themeNode));
            }
        }
    }
    

    function addTheme_1(themeValidation) {
        this.themeVector.add_1(themeValidation);
    }
    

    function getThemes_0() {
        return this.themeVector;
    }
    

    function isValid_0() {
        if (!::jcall(::Category.isValid_0.call(this), "booleanValue_0")) {
            return false;
        }
        return true;
    }
    

    function toHashMap_0() {
        local categoryHashMap = ::Category.toHashMap_0.call(this);
        categoryHashMap.put_2(::ThemesData.getInstance_0().NAME, this.themeVector);
        return categoryHashMap;
    }
    

    function toVector_0() {
        local categoryVector = ::Category.toVector_0.call(this);
        return categoryVector;
    }
}


