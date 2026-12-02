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

::GenericProfileActionData <- class(::JObject) {
    static jclassname = "GenericProfileActionData";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ";

    function initFields_GenericProfileActionData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionData.NAME"] <- null;
            ::jstatic["GenericProfileActionData.NAME"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME";
        }
        return ::jstatic["GenericProfileActionData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionData.NAME"] <- value;
        return value;
    };
    function staticGet_SCRIPT() {
        if (!("GenericProfileActionData.SCRIPT" in ::jstatic)) {
            ::jstatic["GenericProfileActionData.SCRIPT"] <- null;
            ::jstatic["GenericProfileActionData.SCRIPT"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT";
        }
        return ::jstatic["GenericProfileActionData.SCRIPT"];
    }
    function staticSet_SCRIPT(value) {
        ::jstatic["GenericProfileActionData.SCRIPT"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActionData();
        return this;
    }
}


