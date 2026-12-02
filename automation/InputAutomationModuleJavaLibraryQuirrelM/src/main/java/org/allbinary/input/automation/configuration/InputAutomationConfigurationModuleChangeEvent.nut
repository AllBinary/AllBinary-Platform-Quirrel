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
// package org.allbinary.input.automation.configuration

::InputAutomationConfigurationModuleChangeEvent <- class(::JObject) {
    static jclassname = "InputAutomationConfigurationModuleChangeEvent";
    static jpackage = "org.allbinary.input.automation.configuration";
    static jinterfaces = " ";
    inputAutomationModuleConfiguration = null;

    function initFields_InputAutomationConfigurationModuleChangeEvent() {
        this.inputAutomationModuleConfiguration = null;
    }
    

    function jinit_InputAutomationConfigurationModuleChangeEvent_1(inputAutomationModuleConfiguration) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationConfigurationModuleChangeEvent();
        this.setInputAutomationModuleConfiguration_1(inputAutomationModuleConfiguration);
        return this;
    }
    

    function getInputAutomationModuleConfiguration_0() {
        return this.inputAutomationModuleConfiguration;
    }
    

    function setInputAutomationModuleConfiguration_1(inputAutomationModuleConfiguration) {
        this.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration;
    }
}


