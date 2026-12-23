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

::InputAutomationModuleBundleActivator <- class(::JObject) {
    static jclassname = "InputAutomationModuleBundleActivator";
    static jpackage = "org.allbinary.input.automation.module.osgi";
    static jinterfaces = " BundleActivator ";
    logUtil = null;
    commonStrings = null;
    inputAutomationModuleInterface = null;
    serviceFactory = null;

    function initFields_InputAutomationModuleBundleActivator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_InputAutomationModuleBundleActivator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleBundleActivator();
        this.init_0();
        return this;
    }
    

    function init_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getInputAutomationConfigurationModuleChangeListener_1(context) {
        local serviceReference = context.getServiceReference_1(::jcall("bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener", "getName_0"));
        if ((serviceReference != null)) {
            local inputAutomationConfigurationModuleChangeListener = context.getService_1(serviceReference);
            if ((inputAutomationConfigurationModuleChangeListener == null)) {
                throw ::Exception().jinit_Exception_1("No Service For ServiceReference");
            }
            return inputAutomationConfigurationModuleChangeListener;
        } else {
            this.logUtil.putF_3(("No ServiceReference: " + ::jcall("bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener", "getName_0")), this, "addModules");
            return null;
        }
    }
    

    function addModules_1(context) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "addModules");
            local inputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener_1(context);
            if ((inputAutomationConfigurationModuleChangeListener != null)) {
                for (local index = 0; (index < this.getInputAutomationModuleInterface_0().len()); index++) {
                    local inputAutomationConfigurationModuleChangeEvent = ::InputAutomationConfigurationUtil.getChangeEvent_1(this.getInputAutomationModuleInterface_0()[index]);
                    inputAutomationConfigurationModuleChangeListener.onAdd_1(inputAutomationConfigurationModuleChangeEvent);
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.putF_3(this.commonStrings.EXCEPTION, this, "addModules");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function registerAsService_1(bundleContext) {
        ::OSGIActivatorUtil.registerAsService_3(bundleContext, this.getServiceFactory_0(), ::jcall("bundle.input.automation.module.InputAutomationModuleServiceInterface", "getName_0"));
    }
    

    function removeModules_1(context) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "removeModules");
            local inputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener_1(context);
            if ((inputAutomationConfigurationModuleChangeListener != null)) {
                for (local index = 0; (index < this.getInputAutomationModuleInterface_0().len()); index++) {
                    local inputAutomationConfigurationModuleChangeEvent = ::InputAutomationConfigurationUtil.getChangeEvent_1(this.getInputAutomationModuleInterface_0()[index]);
                    inputAutomationConfigurationModuleChangeListener.onRemove_1(inputAutomationConfigurationModuleChangeEvent);
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.putF_3(this.commonStrings.EXCEPTION, this, "removeModules");
            } else {
                throw jcaught1;
            }
        }
    }
    

    function start_1(context) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.START);
        this.addModules_1(context);
        this.registerAsService_1(context);
    }
    

    function stop_1(context) {
        this.logUtil.putF_3(this.commonStrings.START, this, "stop");
        this.removeModules_1(context);
    }
    

    function getInputAutomationModuleInterface_0() {
        return this.inputAutomationModuleInterface;
    }
    

    function setInputAutomationModuleInterface_1(inputAutomationModuleInterface) {
        this.inputAutomationModuleInterface = inputAutomationModuleInterface;
    }
    

    function getServiceFactory_0() {
        return this.serviceFactory;
    }
    

    function setServiceFactory_1(serviceObject) {
        this.serviceFactory = serviceObject;
    }
}


