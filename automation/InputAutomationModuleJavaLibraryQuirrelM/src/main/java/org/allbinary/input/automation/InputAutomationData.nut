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
// package org.allbinary.input.automation

::InputAutomationData <- class(::JObject) {
    static jclassname = "InputAutomationData";
    static jpackage = "org.allbinary.input.automation";
    static jinterfaces = " ";

    function initFields_InputAutomationData() {
    }
    function staticGet_NAME() {
        if (!("InputAutomationData.NAME" in ::jstatic)) {
            ::jstatic["InputAutomationData.NAME"] <- null;
            ::jstatic["InputAutomationData.NAME"] <- "INPUT_AUTOMATION";
        }
        return ::jstatic["InputAutomationData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["InputAutomationData.NAME"] <- value;
        return value;
    };
    function staticGet_INSTALLATION() {
        if (!("InputAutomationData.INSTALLATION" in ::jstatic)) {
            ::jstatic["InputAutomationData.INSTALLATION"] <- null;
            ::jstatic["InputAutomationData.INSTALLATION"] <- "INPUT_AUTOMATION_INSTALLATION";
        }
        return ::jstatic["InputAutomationData.INSTALLATION"];
    }
    function staticSet_INSTALLATION(value) {
        ::jstatic["InputAutomationData.INSTALLATION"] <- value;
        return value;
    };
    

    function jinit_InputAutomationData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationData();
        return this;
    }
}


