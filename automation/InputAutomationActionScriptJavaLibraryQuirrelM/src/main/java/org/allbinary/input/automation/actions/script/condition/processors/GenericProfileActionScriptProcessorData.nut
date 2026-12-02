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
// package org.allbinary.input.automation.actions.script.condition.processors

::GenericProfileActionScriptProcessorData <- class(::JObject) {
    static jclassname = "GenericProfileActionScriptProcessorData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors";
    static jinterfaces = " ";

    function initFields_GenericProfileActionScriptProcessorData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionScriptProcessorData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptProcessorData.NAME"] <- null;
            ::jstatic["GenericProfileActionScriptProcessorData.NAME"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME";
        }
        return ::jstatic["GenericProfileActionScriptProcessorData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionScriptProcessorData.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionScriptProcessorData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActionScriptProcessorData();
        return this;
    }
}


