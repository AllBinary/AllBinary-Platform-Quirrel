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
// package org.allbinary.input.automation.actions.script.condition.processors.input

::GenericProfileActionScriptInputData <- class(::JObject) {
    static jclassname = "GenericProfileActionScriptInputData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_GenericProfileActionScriptInputData() {
    }
    function staticGet_NAME() {
        if (!("GenericProfileActionScriptInputData.NAME" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptInputData.NAME"] <- null;
            ::jstatic["GenericProfileActionScriptInputData.NAME"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME";
        }
        return ::jstatic["GenericProfileActionScriptInputData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["GenericProfileActionScriptInputData.NAME"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("GenericProfileActionScriptInputData.TYPE" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptInputData.TYPE"] <- null;
            ::jstatic["GenericProfileActionScriptInputData.TYPE"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE";
        }
        return ::jstatic["GenericProfileActionScriptInputData.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["GenericProfileActionScriptInputData.TYPE"] <- value;
        return value;
    };
    function staticGet_DELAY() {
        if (!("GenericProfileActionScriptInputData.DELAY" in ::jstatic)) {
            ::jstatic["GenericProfileActionScriptInputData.DELAY"] <- null;
            ::jstatic["GenericProfileActionScriptInputData.DELAY"] <- "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY";
        }
        return ::jstatic["GenericProfileActionScriptInputData.DELAY"];
    }
    function staticSet_DELAY(value) {
        ::jstatic["GenericProfileActionScriptInputData.DELAY"] <- value;
        return value;
    };
    

    function jinit_GenericProfileActionScriptInputData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GenericProfileActionScriptInputData();
        return this;
    }
}


