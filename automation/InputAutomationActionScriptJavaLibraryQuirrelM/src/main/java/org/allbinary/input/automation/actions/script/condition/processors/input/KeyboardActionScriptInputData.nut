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

::KeyboardActionScriptInputData <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_KeyboardActionScriptInputData() {
    }
    function staticGet_NAME() {
        if (!("KeyboardActionScriptInputData.NAME" in ::jstatic)) {
            ::jstatic["KeyboardActionScriptInputData.NAME"] <- null;
            ::jstatic["KeyboardActionScriptInputData.NAME"] <- "KEY_ACTION_INPUT_NAME";
        }
        return ::jstatic["KeyboardActionScriptInputData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["KeyboardActionScriptInputData.NAME"] <- value;
        return value;
    };
    function staticGet_KEY() {
        if (!("KeyboardActionScriptInputData.KEY" in ::jstatic)) {
            ::jstatic["KeyboardActionScriptInputData.KEY"] <- null;
            ::jstatic["KeyboardActionScriptInputData.KEY"] <- "KEY_ACTION_INPUT_KEY";
        }
        return ::jstatic["KeyboardActionScriptInputData.KEY"];
    }
    function staticSet_KEY(value) {
        ::jstatic["KeyboardActionScriptInputData.KEY"] <- value;
        return value;
    };
    function staticGet_DELAY_BETWEEN_KEYS() {
        if (!("KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS" in ::jstatic)) {
            ::jstatic["KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS"] <- null;
            ::jstatic["KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS"] <- "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS";
        }
        return ::jstatic["KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS"];
    }
    function staticSet_DELAY_BETWEEN_KEYS(value) {
        ::jstatic["KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS"] <- value;
        return value;
    };
    function staticGet_PRESS() {
        if (!("KeyboardActionScriptInputData.PRESS" in ::jstatic)) {
            ::jstatic["KeyboardActionScriptInputData.PRESS"] <- null;
            ::jstatic["KeyboardActionScriptInputData.PRESS"] <- "KEY_ACTION_INPUT_PRESS";
        }
        return ::jstatic["KeyboardActionScriptInputData.PRESS"];
    }
    function staticSet_PRESS(value) {
        ::jstatic["KeyboardActionScriptInputData.PRESS"] <- value;
        return value;
    };
    function staticGet_RELEASE() {
        if (!("KeyboardActionScriptInputData.RELEASE" in ::jstatic)) {
            ::jstatic["KeyboardActionScriptInputData.RELEASE"] <- null;
            ::jstatic["KeyboardActionScriptInputData.RELEASE"] <- "KEY_ACTION_INPUT_RELEASE";
        }
        return ::jstatic["KeyboardActionScriptInputData.RELEASE"];
    }
    function staticSet_RELEASE(value) {
        ::jstatic["KeyboardActionScriptInputData.RELEASE"] <- value;
        return value;
    };
    

    function jinit_KeyboardActionScriptInputData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyboardActionScriptInputData();
        return this;
    }
}


