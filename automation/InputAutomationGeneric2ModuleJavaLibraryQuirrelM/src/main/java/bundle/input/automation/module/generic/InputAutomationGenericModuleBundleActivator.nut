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
// package bundle.input.automation.module.generic

::InputAutomationGenericModuleBundleActivator <- class(::InputAutomationModuleBundleActivator) {
    static jclassname = "InputAutomationGenericModuleBundleActivator";
    static jpackage = "bundle.input.automation.module.generic";
    static jinterfaces = " ";

    function initFields_InputAutomationGenericModuleBundleActivator() {
    }
    

    function jinit_InputAutomationGenericModuleBundleActivator_0() {
        ::InputAutomationModuleBundleActivator.jinit_InputAutomationModuleBundleActivator_0.call(this);
        this.initFields_InputAutomationGenericModuleBundleActivator();
        return this;
    }
    

    function init_0() {
        local inputAutomationGenericModuleServiceFactory = ::InputAutomationGenericModuleServiceFactory.getInstance_0();
        this.setInputAutomationModuleInterface_1(inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray_0());
        this.setServiceFactory_1(inputAutomationGenericModuleServiceFactory);
    }
}


