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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

::GenericProfileActionScriptOutputData <- class(::JObject) {
    static jclassname = "GenericProfileActionScriptOutputData";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";

    function initFields_GenericProfileActionScriptOutputData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionScriptOutputData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptOutputData.NAME"] <- null;
            ::jstatic["GenericProfileActionScriptOutputData.NAME"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME";
        }
        return ::jstatic["GenericProfileActionScriptOutputData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionScriptOutputData.NAME"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("GenericProfileActionScriptOutputData.TYPE" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptOutputData.TYPE"] <- null;
            ::jstatic["GenericProfileActionScriptOutputData.TYPE"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE";
        }
        return ::jstatic["GenericProfileActionScriptOutputData.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["GenericProfileActionScriptOutputData.TYPE"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionScriptOutputData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActionScriptOutputData();
        return this;
    }
}


