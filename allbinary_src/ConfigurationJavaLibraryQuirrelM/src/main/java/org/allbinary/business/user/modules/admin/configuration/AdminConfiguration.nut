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
// package org.allbinary.business.user.modules.admin.configuration

::AdminConfiguration <- class(::JObject) {
    static jclassname = "AdminConfiguration";
    static jpackage = "org.allbinary.business.user.modules.admin.configuration";
    static jinterfaces = " AdminConfigurationInterface ";
    logUtil = null;
    commonStrings = null;
    contextConfigurationInterface = null;

    function initFields_AdminConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_AdminConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminConfiguration();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.contextConfigurationInterface = ::ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1(::AdminConfigurationData.staticGet_CONTEXTNAME());
        return this;
    }
    

    // jquirrel overload: HttpServletRequest
    function jinit_AdminConfiguration_1_jo1(request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminConfiguration();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.getFormData_1(::RequestParams().jinit_RequestParams_1(request).toHashMap_0());
        return this;
    }
    

    // jquirrel overload: HashMap
    function jinit_AdminConfiguration_1_jo2(storeHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminConfiguration();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.getFormData_1(storeHashMap);
        return this;
    }

    // Quirrel: Java overloads of jinit_AdminConfiguration_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_AdminConfiguration_1(jarg0) {
        if (::jquirreloverload([jarg0], "HttpServletRequest")) return this.jinit_AdminConfiguration_1_jo1(jarg0);
        return this.jinit_AdminConfiguration_1_jo2(jarg0);
    }
    

    function getFormData_1(storeHashMap) {
        this.logUtil.putF_3(this.commonStrings.START, this, "getFormData");
        this.setContextConfigurationInterface_1(::ContextConfiguration().jinit_ContextConfiguration_1(storeHashMap));
    }
    

    function write_0() {
        local contextConfigurationDomDocumentMapping = ::ContextConfigurationDomDocumentMapping().jinit_ContextConfigurationDomDocumentMapping_1(this.getContextConfigurationInterface_0());
        local cryptFileWriter = ::CryptFileWriter().jinit_CryptFileWriter_2(::ContextConfigurationData.getInstance_0().UNCRYPTED_EXTENSION, ::ContextConfigurationData.getInstance_0().ENCRYPTED_EXTENSION);
        cryptFileWriter.write_2(::ContextConfigurationPathUtil.getAbPath_1(::AdminConfigurationData.staticGet_CONTEXTNAME()), contextConfigurationDomDocumentMapping.toXmlDoc_0());
    }
    

    function getContextConfigurationInterface_0() {
        return this.contextConfigurationInterface;
    }
    

    function setContextConfigurationInterface_1(contextConfigurationInterface) {
        this.contextConfigurationInterface = contextConfigurationInterface;
    }
}


