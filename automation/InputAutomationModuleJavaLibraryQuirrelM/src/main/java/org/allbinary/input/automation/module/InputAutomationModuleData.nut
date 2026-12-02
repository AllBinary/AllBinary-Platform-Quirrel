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
// package org.allbinary.input.automation.module

::InputAutomationModuleData <- class(::JObject) {
    static jclassname = "InputAutomationModuleData";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";

    function initFields_InputAutomationModuleData() {
    }
    function staticGet_NAME() {
        if (!("InputAutomationModuleData.NAME" in ::jstatic)) {
            ::jstatic["InputAutomationModuleData.NAME"] <- null;
            ::jstatic["InputAutomationModuleData.NAME"] <- "INPUT_AUTOMATION_MODULE";
        }
        return ::jstatic["InputAutomationModuleData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["InputAutomationModuleData.NAME"] <- value;
        return value;
    };
    function staticGet_MODULE_NAME_END() {
        if (!("InputAutomationModuleData.MODULE_NAME_END" in ::jstatic)) {
            ::jstatic["InputAutomationModuleData.MODULE_NAME_END"] <- null;
            ::jstatic["InputAutomationModuleData.MODULE_NAME_END"] <- " Module";
        }
        return ::jstatic["InputAutomationModuleData.MODULE_NAME_END"];
    }
    function staticSet_MODULE_NAME_END(value) {
        ::jstatic["InputAutomationModuleData.MODULE_NAME_END"] <- value;
        return value;
    };
    

    function jinit_InputAutomationModuleData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleData();
        return this;
    }
}


