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

::RootStoreCategoryPropertiesFactory <- class(::JObject) {
    static jclassname = "RootStoreCategoryPropertiesFactory";
    static jpackage = "org.allbinary.business.category.properties.root.store";
    static jinterfaces = " CategoryPropertiesFactoryInterface ";
    logUtil = null;
    categoryPropertiesInterface = null;

    function initFields_RootStoreCategoryPropertiesFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_RootStoreCategoryPropertiesFactory_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootStoreCategoryPropertiesFactory();
        this.categoryPropertiesInterface = ::RootStoreCategoryProperties().jinit_RootStoreCategoryProperties_1(transformInfoInterface);
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface AbPath
    function jinit_RootStoreCategoryPropertiesFactory_2(transformInfoInterface, abPath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RootStoreCategoryPropertiesFactory();
        this.categoryPropertiesInterface = ::RootStoreCategoryProperties().jinit_RootStoreCategoryProperties_2(transformInfoInterface, abPath);
        return this;
    }
    

    // jquirrel overload: TransformInfoInterface Node
    // Quirrel: jinit_RootStoreCategoryPropertiesFactory_2 (transformInfoInterface, node) left out: Java overloads with the same arity and the same body as the jinit_RootStoreCategoryPropertiesFactory_2 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: TransformInfoInterface HashMap
    // Quirrel: jinit_RootStoreCategoryPropertiesFactory_2 (transformInfoInterface, categoryPropertiesHashMap) left out: Java overloads with the same arity and the same body as the jinit_RootStoreCategoryPropertiesFactory_2 above (Quirrel rejects a duplicate class member)
    

    function getInstance_0() {
        try {
            return this.categoryPropertiesInterface;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


