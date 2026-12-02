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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions

::GenericProfileActionsData <- class(::JObject) {
    static jclassname = "GenericProfileActionsData";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ";

    function initFields_GenericProfileActionsData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionsData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionsData.NAME"] <- null;
            ::jstatic["GenericProfileActionsData.NAME"] <- "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME";
        }
        return ::jstatic["GenericProfileActionsData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionsData.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActionsData();
        return this;
    }
}


