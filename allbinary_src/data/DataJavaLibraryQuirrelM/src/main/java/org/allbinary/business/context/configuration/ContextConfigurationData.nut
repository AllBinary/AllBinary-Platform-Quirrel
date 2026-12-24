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

::ContextConfigurationData <- class(::JObject) {
    static jclassname = "ContextConfigurationData";
    static jpackage = "org.allbinary.business.context.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "ContextConfigurationData"];
    NAME = null;
    UNCRYPTED_EXTENSION = null;
    ENCRYPTED_EXTENSION = null;

    function initFields_ContextConfigurationData() {
        this.NAME = "CONTEXT_CONFIGURATION_NAME";
        this.UNCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION;
        this.ENCRYPTED_EXTENSION = ::CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION;
    }
    function staticGet_instance() {
        if (::ContextConfigurationData.jclinitstate[0] != 3) {
            ::jclinit(::ContextConfigurationData);
            if (!("ContextConfigurationData.instance" in ::jstatic)) {
                ::jstatic["ContextConfigurationData.instance"] <- null;
                ::jstatic["ContextConfigurationData.instance"] <- ::ContextConfigurationData().jinit_ContextConfigurationData_0();
            }
        }
        return ::jstatic["ContextConfigurationData.instance"];
    }
    function staticSet_instance(value) {
        if (::ContextConfigurationData.jclinitstate[0] != 3) ::jclinit(::ContextConfigurationData);
        ::jstatic["ContextConfigurationData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ContextConfigurationData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ContextConfigurationData.staticGet_instance();
    }
    

    function jinit_ContextConfigurationData_0() {
        if (::ContextConfigurationData.jclinitstate[0] != 3) ::jclinit(::ContextConfigurationData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationData();
        return this;
    }
}


