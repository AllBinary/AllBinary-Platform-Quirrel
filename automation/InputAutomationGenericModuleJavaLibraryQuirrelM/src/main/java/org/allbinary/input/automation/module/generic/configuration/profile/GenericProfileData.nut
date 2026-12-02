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
// package org.allbinary.input.automation.module.generic.configuration.profile

::GenericProfileData <- class(::JObject) {
    static jclassname = "GenericProfileData";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " ";

    function initFields_GenericProfileData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileData.NAME"] <- null;
            ::jstatic["GenericProfileData.NAME"] <- "GENERIC_PROFILE_NAME";
        }
        return ::jstatic["GenericProfileData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileData.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfileData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileData();
        return this;
    }
}


