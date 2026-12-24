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

::UserConfigurationData <- class(::JObject) {
    static jclassname = "UserConfigurationData";
    static jpackage = "org.allbinary.business.user.modules.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "UserConfigurationData"];

    function initFields_UserConfigurationData() {
    }
    function staticGet_NAME() {
        if (!("UserConfigurationData.NAME" in ::jstatic)) ::jstatic["UserConfigurationData.NAME"] <- "USER_CONFIGURATION_NAME";
        return ::jstatic["UserConfigurationData.NAME"];
    }
    function staticSet_NAME(value) {
        if (::UserConfigurationData.jclinitstate[0] != 3) ::jclinit(::UserConfigurationData);
        ::jstatic["UserConfigurationData.NAME"] <- value;
        return value;
    };
    function staticGet_UNCRYPTED_EXTENSION() {
        if (::UserConfigurationData.jclinitstate[0] != 3) {
            ::jclinit(::UserConfigurationData);
            if (!("UserConfigurationData.UNCRYPTED_EXTENSION" in ::jstatic)) {
                ::jstatic["UserConfigurationData.UNCRYPTED_EXTENSION"] <- null;
                ::jstatic["UserConfigurationData.UNCRYPTED_EXTENSION"] <- ::CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION;
            }
        }
        return ::jstatic["UserConfigurationData.UNCRYPTED_EXTENSION"];
    }
    function staticSet_UNCRYPTED_EXTENSION(value) {
        if (::UserConfigurationData.jclinitstate[0] != 3) ::jclinit(::UserConfigurationData);
        ::jstatic["UserConfigurationData.UNCRYPTED_EXTENSION"] <- value;
        return value;
    };
    function staticGet_ENCRYPTED_EXTENSION() {
        if (::UserConfigurationData.jclinitstate[0] != 3) {
            ::jclinit(::UserConfigurationData);
            if (!("UserConfigurationData.ENCRYPTED_EXTENSION" in ::jstatic)) {
                ::jstatic["UserConfigurationData.ENCRYPTED_EXTENSION"] <- null;
                ::jstatic["UserConfigurationData.ENCRYPTED_EXTENSION"] <- ::CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION;
            }
        }
        return ::jstatic["UserConfigurationData.ENCRYPTED_EXTENSION"];
    }
    function staticSet_ENCRYPTED_EXTENSION(value) {
        if (::UserConfigurationData.jclinitstate[0] != 3) ::jclinit(::UserConfigurationData);
        ::jstatic["UserConfigurationData.ENCRYPTED_EXTENSION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UserConfigurationData, ["NAME", "UNCRYPTED_EXTENSION", "ENCRYPTED_EXTENSION"]);
    }
    

    function jinit_UserConfigurationData_0() {
        if (::UserConfigurationData.jclinitstate[0] != 3) ::jclinit(::UserConfigurationData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfigurationData();
        return this;
    }
}


