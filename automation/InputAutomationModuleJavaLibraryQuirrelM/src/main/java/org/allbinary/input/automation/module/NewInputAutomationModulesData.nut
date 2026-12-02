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

::NewInputAutomationModulesData <- class(::JObject) {
    static jclassname = "NewInputAutomationModulesData";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";

    function initFields_NewInputAutomationModulesData() {
    }
    function staticGet_NAME() {
        if (!("NewInputAutomationModulesData.NAME" in ::jstatic)) {
            ::jstatic["NewInputAutomationModulesData.NAME"] <- null;
            ::jstatic["NewInputAutomationModulesData.NAME"] <- "NEW_INPUT_AUTOMATION_MODULES";
        }
        return ::jstatic["NewInputAutomationModulesData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["NewInputAutomationModulesData.NAME"] <- value;
        return value;
    };
    

    function jinit_NewInputAutomationModulesData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NewInputAutomationModulesData();
        return this;
    }
}


