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
// package bundle.input.automation.module

::InputAutomationModuleService <- class(::JObject) {
    static jclassname = "InputAutomationModuleService";
    static jpackage = "bundle.input.automation.module";
    static jinterfaces = " InputAutomationModuleServiceInterface ";
    inputAutomationModuleInterfaceArray = null;

    function initFields_InputAutomationModuleService() {
        this.inputAutomationModuleInterfaceArray = null;
    }
    

    function jinit_InputAutomationModuleService_1(inputAutomationModuleInterfaceArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleService();
        this.setInputAutomationModuleInterfaceArray_1(inputAutomationModuleInterfaceArray);
        return this;
    }
    

    function getInputAutomationModuleInterfaceArray_0() {
        return this.inputAutomationModuleInterfaceArray;
    }
    

    function setInputAutomationModuleInterfaceArray_1(inputAutomationModuleInterfaceArray) {
        this.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray;
    }
}


