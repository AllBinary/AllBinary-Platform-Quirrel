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
// package org.allbinary.input.automation.module.generic

::InputAutomationGenericModuleServiceFactory <- class(::InputAutomationModuleServiceFactory) {
    static jclassname = "InputAutomationGenericModuleServiceFactory";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputAutomationGenericModuleServiceFactory"];
    logUtil = null;

    function initFields_InputAutomationGenericModuleServiceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_inputAutomationGenericModuleServiceFactory() {
        if (::InputAutomationGenericModuleServiceFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputAutomationGenericModuleServiceFactory);
            if (!("InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory" in ::jstatic)) {
                ::jstatic["InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory"] <- null;
                ::jstatic["InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory"] <- ::InputAutomationGenericModuleServiceFactory().jinit_InputAutomationGenericModuleServiceFactory_0();
            }
        }
        return ::jstatic["InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory"];
    }
    function staticSet_inputAutomationGenericModuleServiceFactory(value) {
        if (::InputAutomationGenericModuleServiceFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationGenericModuleServiceFactory);
        ::jstatic["InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputAutomationGenericModuleServiceFactory, ["inputAutomationGenericModuleServiceFactory"]);
    }
    

    function jinit_InputAutomationGenericModuleServiceFactory_0() {
        if (::InputAutomationGenericModuleServiceFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationGenericModuleServiceFactory);
        ::InputAutomationModuleServiceFactory.jinit_InputAutomationModuleServiceFactory_0.call(this);
        this.initFields_InputAutomationGenericModuleServiceFactory();
        try {
            local inputAutomationModuleInterfaceArray = ::jnewarray(1, null);
            inputAutomationModuleInterfaceArray[0] = ::GenericModuleFactory().jinit_GenericModuleFactory_0();
            this.setInputAutomationModuleInterfaceArray_1(inputAutomationModuleInterfaceArray);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getInstance_0() {
        return ::InputAutomationGenericModuleServiceFactory.staticGet_inputAutomationGenericModuleServiceFactory();
    }
}


