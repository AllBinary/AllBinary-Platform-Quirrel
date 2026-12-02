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
// package org.allbinary.input.automation.actions.script.condition

::GenericProfileActionScriptConditionData <- class(::JObject) {
    static jclassname = "GenericProfileActionScriptConditionData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";

    function initFields_GenericProfileActionScriptConditionData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionScriptConditionData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptConditionData.NAME"] <- null;
            ::jstatic["GenericProfileActionScriptConditionData.NAME"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME";
        }
        return ::jstatic["GenericProfileActionScriptConditionData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionScriptConditionData.NAME"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionScriptConditionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActionScriptConditionData();
        return this;
    }
}


