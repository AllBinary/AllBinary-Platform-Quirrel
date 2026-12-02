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

::InputAutomationModulesData <- class(::JObject) {
    static jclassname = "InputAutomationModulesData";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";

    function initFields_InputAutomationModulesData() {
    }
    function staticGet_NAME() {
        if (!("InputAutomationModulesData.NAME" in ::jstatic)) {
            ::jstatic["InputAutomationModulesData.NAME"] <- null;
            ::jstatic["InputAutomationModulesData.NAME"] <- "INPUT_AUTOMATION_MODULES";
        }
        return ::jstatic["InputAutomationModulesData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["InputAutomationModulesData.NAME"] <- value;
        return value;
    };
    

    function jinit_InputAutomationModulesData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModulesData();
        return this;
    }
}


