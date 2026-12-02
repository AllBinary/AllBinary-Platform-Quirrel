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
// package org.allbinary.business.user.modules.configuration

::UserConfigurationInterfaceFactory <- class(::JObject) {
    static jclassname = "UserConfigurationInterfaceFactory";
    static jpackage = "org.allbinary.business.user.modules.configuration";
    static jinterfaces = " ";

    function initFields_UserConfigurationInterfaceFactory() {
    }
    function staticGet_configurationName() {
        if (!("UserConfigurationInterfaceFactory.configurationName" in ::jstatic)) {
            ::jstatic["UserConfigurationInterfaceFactory.configurationName"] <- null;
            ::jstatic["UserConfigurationInterfaceFactory.configurationName"] <- "DefaultUserConfiguration";
        }
        return ::jstatic["UserConfigurationInterfaceFactory.configurationName"];
    }
    function staticSet_configurationName(value) {
        ::jstatic["UserConfigurationInterfaceFactory.configurationName"] <- value;
        return value;
    };
    

    function jinit_UserConfigurationInterfaceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfigurationInterfaceFactory();
        return this;
    }
    

    // jquirrel overload: Document
    function getInstance_1_jo1(document) {
        local configurationNode = ::DomSearchHelper.getNode_2(::UserConfigurationData.staticGet_NAME(), document.getChildNodes_0());
        return ::UserConfigurationView().jinit_UserConfigurationView_1(configurationNode).getUserConfigurationInterface_0();
    }
    

    // jquirrel overload: UserRole
    function getInstance_1_jo2(userRole) {
        local abPath = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().USERCONFIGURATIONPATH), (((::UserConfigurationInterfaceFactory.staticGet_configurationName() + ::jcall(userRole, "toString_0")) + ::AbPathData.getInstance_0().EXTENSION_SEP) + ::UserConfigurationData.staticGet_UNCRYPTED_EXTENSION()));
        local documentString = ::CryptFileReader().jinit_CryptFileReader_2(::UserConfigurationData.staticGet_UNCRYPTED_EXTENSION(), ::UserConfigurationData.staticGet_ENCRYPTED_EXTENSION()).get_1(abPath);
        local document = ::DomDocumentHelper.create_1(documentString);
        return ::UserConfigurationInterfaceFactory.getInstance_1(document);
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
    

    function getInstance_0() {
        return ::UserConfiguration().jinit_UserConfiguration_0();
    }
}


