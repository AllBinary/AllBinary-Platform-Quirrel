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

::MouseActionScriptInputData <- class(::JObject) {
    static jclassname = "MouseActionScriptInputData";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";

    function initFields_MouseActionScriptInputData() {
    }
    function staticGet_NAME() {
        if (!("MouseActionScriptInputData.NAME" in ::jstatic)) {
            ::jstatic["MouseActionScriptInputData.NAME"] <- null;
            ::jstatic["MouseActionScriptInputData.NAME"] <- "MOUSE_ACTION_INPUT_NAME";
        }
        return ::jstatic["MouseActionScriptInputData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["MouseActionScriptInputData.NAME"] <- value;
        return value;
    };
    function staticGet_BUTTONS() {
        if (!("MouseActionScriptInputData.BUTTONS" in ::jstatic)) {
            ::jstatic["MouseActionScriptInputData.BUTTONS"] <- null;
            ::jstatic["MouseActionScriptInputData.BUTTONS"] <- "MOUSE_ACTION_INPUT_BUTTONS";
        }
        return ::jstatic["MouseActionScriptInputData.BUTTONS"];
    }
    function staticSet_BUTTONS(value) {
        ::jstatic["MouseActionScriptInputData.BUTTONS"] <- value;
        return value;
    };
    function staticGet_MOVE() {
        if (!("MouseActionScriptInputData.MOVE" in ::jstatic)) {
            ::jstatic["MouseActionScriptInputData.MOVE"] <- null;
            ::jstatic["MouseActionScriptInputData.MOVE"] <- "MOUSE_ACTION_INPUT_MOVE";
        }
        return ::jstatic["MouseActionScriptInputData.MOVE"];
    }
    function staticSet_MOVE(value) {
        ::jstatic["MouseActionScriptInputData.MOVE"] <- value;
        return value;
    };
    function staticGet_MOVE_X() {
        if (!("MouseActionScriptInputData.MOVE_X" in ::jstatic)) {
            ::jstatic["MouseActionScriptInputData.MOVE_X"] <- null;
            ::jstatic["MouseActionScriptInputData.MOVE_X"] <- "MOUSE_ACTION_INPUT_MOVE_X";
        }
        return ::jstatic["MouseActionScriptInputData.MOVE_X"];
    }
    function staticSet_MOVE_X(value) {
        ::jstatic["MouseActionScriptInputData.MOVE_X"] <- value;
        return value;
    };
    function staticGet_MOVE_Y() {
        if (!("MouseActionScriptInputData.MOVE_Y" in ::jstatic)) {
            ::jstatic["MouseActionScriptInputData.MOVE_Y"] <- null;
            ::jstatic["MouseActionScriptInputData.MOVE_Y"] <- "MOUSE_ACTION_INPUT_MOVE_Y";
        }
        return ::jstatic["MouseActionScriptInputData.MOVE_Y"];
    }
    function staticSet_MOVE_Y(value) {
        ::jstatic["MouseActionScriptInputData.MOVE_Y"] <- value;
        return value;
    };
    

    function jinit_MouseActionScriptInputData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MouseActionScriptInputData();
        return this;
    }
}


