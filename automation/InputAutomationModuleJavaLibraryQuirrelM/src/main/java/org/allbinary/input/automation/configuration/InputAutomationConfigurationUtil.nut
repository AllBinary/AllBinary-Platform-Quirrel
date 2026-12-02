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

::InputAutomationConfigurationUtil <- class(::JObject) {
    static jclassname = "InputAutomationConfigurationUtil";
    static jpackage = "org.allbinary.input.automation.configuration";
    static jinterfaces = " ";

    function initFields_InputAutomationConfigurationUtil() {
    }
    

    function jinit_InputAutomationConfigurationUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationConfigurationUtil();
        return this;
    }
    

    function getChangeEvent_1(inputAutomationModuleInterface) {
        local inputAutomationModuleConfiguration = ::InputAutomationModuleConfiguration().jinit_InputAutomationModuleConfiguration_1(inputAutomationModuleInterface);
        local inputAutomationConfigurationModuleChangeEvent = ::InputAutomationConfigurationModuleChangeEvent().jinit_InputAutomationConfigurationModuleChangeEvent_1(inputAutomationModuleConfiguration);
        return inputAutomationConfigurationModuleChangeEvent;
    }
}


