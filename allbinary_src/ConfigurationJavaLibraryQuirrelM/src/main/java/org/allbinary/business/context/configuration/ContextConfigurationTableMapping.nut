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
// package org.allbinary.business.context.configuration

::ContextConfigurationTableMapping <- class(::JObject) {
    static jclassname = "ContextConfigurationTableMapping";
    static jpackage = "org.allbinary.business.context.configuration";
    static jinterfaces = " TableMappingInterface ";
    contextConfigurationInterface = null;

    function initFields_ContextConfigurationTableMapping() {
        ;
    }
    

    function jinit_ContextConfigurationTableMapping_1(contextConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationTableMapping();
        this.contextConfigurationInterface = contextConfigurationInterface;
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        return hashMap;
    }
    

    function getKey_0() {
        return ::ContextConfigurationData.getInstance_0().NAME;
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return vector;
    }
}


