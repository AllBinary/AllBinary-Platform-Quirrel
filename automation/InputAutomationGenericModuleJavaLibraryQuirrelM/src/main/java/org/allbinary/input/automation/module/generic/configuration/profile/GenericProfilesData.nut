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

::GenericProfilesData <- class(::JObject) {
    static jclassname = "GenericProfilesData";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile";
    static jinterfaces = " ";

    function initFields_GenericProfilesData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfilesData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfilesData.NAME"] <- null;
            ::jstatic["GenericProfilesData.NAME"] <- "GENERIC_PROFILES_NAME";
        }
        return ::jstatic["GenericProfilesData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfilesData.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfilesData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfilesData();
        return this;
    }
}


