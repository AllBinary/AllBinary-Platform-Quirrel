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
// package org.allbinary.business.category.store

::StoreCategoryFactory <- class(::CategoryAbstractFactory) {
    static jclassname = "StoreCategoryFactory";
    static jpackage = "org.allbinary.business.category.store";
    static jinterfaces = " CategoryFactoryInterface ";
    logUtil = null;
    transformInfoInterface = null;

    function initFields_StoreCategoryFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_StoreCategoryFactory_1(transformInfoInterface) {
        ::CategoryAbstractFactory.jinit_CategoryAbstractFactory_0.call(this);
        this.initFields_StoreCategoryFactory();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().CATEGORY)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)");
        }
        this.transformInfoInterface = transformInfoInterface;
        return this;
    }
    

    function getRootInstance_0() {
        try {
            local categoryPropertiesFactoryInterface = ::RootStoreCategoryPropertiesFactory().jinit_RootStoreCategoryPropertiesFactory_1(this.transformInfoInterface);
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
    

    function getRootInstance_1(categoryPath) {
        try {
            local level = ::CategoryUtil.getPathLevel_1(categoryPath);
            local categoryPropertiesFactoryInterface = ::RootStoreCategoryPropertiesFactory().jinit_RootStoreCategoryPropertiesFactory_2(this.transformInfoInterface, categoryPath);
            return ::Category().jinit_Category_2(categoryPropertiesFactoryInterface, level);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getRootInstanceFromNode_1(node) {
        try {
            local categoryPropertiesFactoryInterface = ::RootStoreCategoryPropertiesFactory().jinit_RootStoreCategoryPropertiesFactory_2(this.transformInfoInterface, node);
            local categoryPath = ::AbPath().jinit_AbPath_2(::CategoryUtil.getNameFromNode_1(node), ::StringUtil.getInstance_0().EMPTY_STRING);
            local level = ::CategoryUtil.getPathLevel_1(categoryPath);
            return ::Category().jinit_Category_2(categoryPropertiesFactoryInterface, level);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
}


