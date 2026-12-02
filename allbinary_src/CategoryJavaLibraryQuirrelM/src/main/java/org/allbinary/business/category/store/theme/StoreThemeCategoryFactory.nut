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

::StoreThemeCategoryFactory <- class(::JObject) {
    static jclassname = "StoreThemeCategoryFactory";
    static jpackage = "org.allbinary.business.category.store.theme";
    static jinterfaces = " CategoryFactoryInterface ";
    logUtil = null;
    commonStrings = null;
    transformInfoInterface = null;

    function initFields_StoreThemeCategoryFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_StoreThemeCategoryFactory_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreThemeCategoryFactory();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)");
        }
        this.transformInfoInterface = transformInfoInterface;
        return this;
    }
    

    function getRootInstance_0() {
        try {
            local categoryPropertiesFactoryInterface = ::RootStoreThemeCategoryPropertiesFactory().jinit_RootStoreThemeCategoryPropertiesFactory_1(this.transformInfoInterface);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, 0);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getRootInstance()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getRootInstance_1(categoryAbPath) {
        try {
            local level = ::CategoryUtil.getPathLevel_1(categoryAbPath);
            local categoryPropertiesFactoryInterface = ::RootStoreThemeCategoryPropertiesFactory().jinit_RootStoreThemeCategoryPropertiesFactory_2(this.transformInfoInterface, categoryAbPath);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getRootInstance(String)", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getRootInstanceFromNode_1(node) {
        try {
            local categoryPropertiesFactoryInterface = ::RootStoreThemeCategoryPropertiesFactory().jinit_RootStoreThemeCategoryPropertiesFactory_2(this.transformInfoInterface, node);
            local categoryPath = ::AbPath().jinit_AbPath_2(::CategoryUtil.getNameFromNode_1(node), ::StringUtil.getInstance_0().EMPTY_STRING);
            local level = ::CategoryUtil.getPathLevel_1(categoryPath);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_4(this.transformInfoInterface, node, categoryPropertiesFactoryInterface, level);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getRootInstance(node)", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
    

    // jquirrel overload: String int
    function getInstance_2_jo1(categoryPath, level) {
        try {
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryPath);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface String
    function getInstance_3_jo1(rootCategoryInterface, parentCategoryInterface, categoryPath) {
        try {
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryPath);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_4(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", e);
            }
            return null;
            } else {
                throw jcaught4;
            }
        }
    }
    

    // jquirrel overload: Node int
    function getInstance_2_jo2(node, level) {
        try {
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(node);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(Node, int)", e);
            }
            return null;
            } else {
                throw jcaught5;
            }
        }
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface Node
    function getInstance_3_jo2(rootCategoryInterface, parentCategoryInterface, node) {
        try {
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(node);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_4(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e);
            }
            return null;
            } else {
                throw jcaught6;
            }
        }
    }
    

    // jquirrel overload: HashMap int
    function getInstance_2_jo3(categoryPropertiesHashMap, level) {
        try {
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryPropertiesHashMap);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_3(this.transformInfoInterface, categoryPropertiesFactoryInterface, level);
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            return null;
            } else {
                throw jcaught7;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String int")) return this.getInstance_2_jo1(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "Node int")) return this.getInstance_2_jo2(jarg0, jarg1);
        return this.getInstance_2_jo3(jarg0, jarg1);
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface HashMap
    function getInstance_3_jo3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap) {
        try {
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryPropertiesHashMap);
            return ::StoreThemeCategory().jinit_StoreThemeCategory_4(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e);
            }
            return null;
            } else {
                throw jcaught8;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "CategoryInterface CategoryInterface String")) return this.getInstance_3_jo1(jarg0, jarg1, jarg2);
        if (::jquirreloverload([jarg0, jarg1, jarg2], "CategoryInterface CategoryInterface Node")) return this.getInstance_3_jo2(jarg0, jarg1, jarg2);
        return this.getInstance_3_jo3(jarg0, jarg1, jarg2);
    }
}


