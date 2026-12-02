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

::AlwaysActionScriptConditionData <- class(::JObject) {
    static jclassname = "AlwaysActionScriptConditionData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";

    function initFields_AlwaysActionScriptConditionData() {
    }
    function staticGet_NAME() {
        if (!("AlwaysActionScriptConditionData.NAME" in ::jstatic)) {
            ::jstatic["AlwaysActionScriptConditionData.NAME"] <- null;
            ::jstatic["AlwaysActionScriptConditionData.NAME"] <- "ALWAYS_ACTION_CONDITION_NAME";
        }
        return ::jstatic["AlwaysActionScriptConditionData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["AlwaysActionScriptConditionData.NAME"] <- value;
        return value;
    };
    function staticGet_IS_ON() {
        if (!("AlwaysActionScriptConditionData.IS_ON" in ::jstatic)) {
            ::jstatic["AlwaysActionScriptConditionData.IS_ON"] <- null;
            ::jstatic["AlwaysActionScriptConditionData.IS_ON"] <- "ALWAYS_ACTION_CONDITION_IS_ON";
        }
        return ::jstatic["AlwaysActionScriptConditionData.IS_ON"];
    }
    function staticSet_IS_ON(value) {
        ::jstatic["AlwaysActionScriptConditionData.IS_ON"] <- value;
        return value;
    };
    

    function jinit_AlwaysActionScriptConditionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AlwaysActionScriptConditionData();
        return this;
    }
}


