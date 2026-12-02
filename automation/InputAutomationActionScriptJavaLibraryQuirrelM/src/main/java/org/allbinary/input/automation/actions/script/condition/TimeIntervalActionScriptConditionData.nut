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

::TimeIntervalActionScriptConditionData <- class(::JObject) {
    static jclassname = "TimeIntervalActionScriptConditionData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";

    function initFields_TimeIntervalActionScriptConditionData() {
    }
    function staticGet_NAME() {
        if (!("TimeIntervalActionScriptConditionData.NAME" in ::jstatic)) {
            ::jstatic["TimeIntervalActionScriptConditionData.NAME"] <- null;
            ::jstatic["TimeIntervalActionScriptConditionData.NAME"] <- "TIME_INTERVAL_ACTION_CONDITION_NAME";
        }
        return ::jstatic["TimeIntervalActionScriptConditionData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TimeIntervalActionScriptConditionData.NAME"] <- value;
        return value;
    };
    function staticGet_TIME() {
        if (!("TimeIntervalActionScriptConditionData.TIME" in ::jstatic)) {
            ::jstatic["TimeIntervalActionScriptConditionData.TIME"] <- null;
            ::jstatic["TimeIntervalActionScriptConditionData.TIME"] <- "TIME_INTERVAL_ACTION_CONDITION_TIME";
        }
        return ::jstatic["TimeIntervalActionScriptConditionData.TIME"];
    }
    function staticSet_TIME(value) {
        ::jstatic["TimeIntervalActionScriptConditionData.TIME"] <- value;
        return value;
    };
    

    function jinit_TimeIntervalActionScriptConditionData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeIntervalActionScriptConditionData();
        return this;
    }
}


