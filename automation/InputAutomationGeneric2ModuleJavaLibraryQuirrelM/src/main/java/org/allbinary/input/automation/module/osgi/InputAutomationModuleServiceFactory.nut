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
// package org.allbinary.input.automation.module.osgi

::InputAutomationModuleServiceFactory <- class(::JObject) {
    static jclassname = "InputAutomationModuleServiceFactory";
    static jpackage = "org.allbinary.input.automation.module.osgi";
    static jinterfaces = " ServiceFactory ";
    logUtil = null;
    commonStrings = null;
    inputAutomationModuleInterfaceArray = null;

    function initFields_InputAutomationModuleServiceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.inputAutomationModuleInterfaceArray = null;
    }
    

    function jinit_InputAutomationModuleServiceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleServiceFactory();
        return this;
    }
    

    function getService_2(bundle, registration) {
        this.logUtil.putF_3(this.commonStrings.START, this, "getService");
        return ::InputAutomationModuleService().jinit_InputAutomationModuleService_1(this.getInputAutomationModuleInterfaceArray_0());
    }
    

    function ungetService_3(bundle, registration, service) {
    }
    

    function getInputAutomationModuleInterfaceArray_0() {
        return this.inputAutomationModuleInterfaceArray;
    }
    

    function setInputAutomationModuleInterfaceArray_1(inputAutomationModuleInterfaceArray) {
        this.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray;
    }
}


