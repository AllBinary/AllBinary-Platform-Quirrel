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

::ContextConfigurationInterfaceFactory <- class(::JObject) {
    static jclassname = "ContextConfigurationInterfaceFactory";
    static jpackage = "org.allbinary.business.context.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "ContextConfigurationInterfaceFactory"];

    function initFields_ContextConfigurationInterfaceFactory() {
    }
    function staticGet_instance() {
        if (::ContextConfigurationInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::ContextConfigurationInterfaceFactory);
            if (!("ContextConfigurationInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["ContextConfigurationInterfaceFactory.instance"] <- null;
                ::jstatic["ContextConfigurationInterfaceFactory.instance"] <- ::ContextConfigurationInterfaceFactory().jinit_ContextConfigurationInterfaceFactory_0();
            }
        }
        return ::jstatic["ContextConfigurationInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ContextConfigurationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::ContextConfigurationInterfaceFactory);
        ::jstatic["ContextConfigurationInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ContextConfigurationInterfaceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ContextConfigurationInterfaceFactory.staticGet_instance();
    }
    

    function jinit_ContextConfigurationInterfaceFactory_0() {
        if (::ContextConfigurationInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::ContextConfigurationInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationInterfaceFactory();
        return this;
    }
    

    // jquirrel overload: Document
    function getInstance_1_jo1(document) {
        local contextConfigurationData = ::ContextConfigurationData.getInstance_0();
        local contextConfigurationNode = ::DomSearchHelper.getNode_2(contextConfigurationData.NAME, document.getChildNodes_0());
        return ::ContextConfigurationView().jinit_ContextConfigurationView_1(contextConfigurationNode).getContextConfigurationInterface_0();
    }
    

    // jquirrel overload: String
    function getInstance_1_jo2(contextName) {
        local abPath = ::ContextConfigurationPathUtil.getAbPath_1(contextName);
        local contextConfigurationData = ::ContextConfigurationData.getInstance_0();
        local documentString = ::CryptFileReader().jinit_CryptFileReader_2(contextConfigurationData.UNCRYPTED_EXTENSION, contextConfigurationData.ENCRYPTED_EXTENSION).get_1(abPath);
        local document = ::DomDocumentHelper.create_1(documentString);
        return this.getInstance_1(document);
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "Document")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
}


