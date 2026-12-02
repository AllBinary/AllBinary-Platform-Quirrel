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
// package org.allbinary.business.category

::CategoryAbstractFactory <- class(::JObject) {
    static jclassname = "CategoryAbstractFactory";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " CategoryFactoryInterface ";
    logUtil = null;
    commonStrings = null;

    function initFields_CategoryAbstractFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_CategoryAbstractFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryAbstractFactory();
        return this;
    }
    

    function getRootInstance_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRootInstance_1(categoryAbPath) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRootInstanceFromNode_1(node) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    // jquirrel overload: String
    function getInstance_1_jo1(categoryName) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "getInstance(String)");
            }
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryName);
            return ::Category().jinit_Category_1(categoryPropertiesFactoryInterface);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface String
    function getInstance_3_jo1(rootCategoryInterface, parentCategoryInterface, categoryName) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, String)");
            }
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryName);
            return ::Category().jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    // jquirrel overload: Node
    function getInstance_1_jo2(node) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "getInstance(Node)");
            }
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(node);
            return ::Category().jinit_Category_1(categoryPropertiesFactoryInterface);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(Node, int)", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface Node
    function getInstance_3_jo2(rootCategoryInterface, parentCategoryInterface, node) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, Node)");
            }
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(node);
            return ::Category().jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    // jquirrel overload: CategoryInterface CategoryInterface HashMap
    function getInstance_3_jo3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)");
            }
            local categoryPropertiesFactoryInterface = ::CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(categoryPropertiesHashMap);
            return ::Category().jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e);
            }
            return null;
            } else {
                throw jcaught4;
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


