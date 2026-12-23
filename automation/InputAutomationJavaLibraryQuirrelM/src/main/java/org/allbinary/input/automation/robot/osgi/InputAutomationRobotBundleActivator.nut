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
// package org.allbinary.input.automation.robot.osgi

::InputAutomationRobotBundleActivator <- class(::JObject) {
    static jclassname = "InputAutomationRobotBundleActivator";
    static jpackage = "org.allbinary.input.automation.robot.osgi";
    static jinterfaces = " BundleActivator ";
    logUtil = null;
    commonStrings = null;
    inputRobotInterface = null;
    serviceFactory = null;

    function initFields_InputAutomationRobotBundleActivator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_InputAutomationRobotBundleActivator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationRobotBundleActivator();
        this.init_0();
        return this;
    }
    

    function init_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function registerAsService_1(bundleContext) {
        ::OSGIActivatorUtil.registerAsService_3(bundleContext, this.getServiceFactory_0(), ::jcall("bundle.input.automation.robot.InputAutomationRobotServiceInterface", "getName_0"));
    }
    

    function getInputAutomationRobotChangeListener_1(context) {
        local serviceReference = context.getServiceReference_1(::jcall("bundle.input.automation.robot.InputAutomationRobotChangeListener", "getName_0"));
        if ((serviceReference != null)) {
            local inputAutomationRobotChangeListener = context.getService_1(serviceReference);
            if ((inputAutomationRobotChangeListener == null)) {
                throw ::Exception().jinit_Exception_1("No Service For ServiceReference");
            }
            return inputAutomationRobotChangeListener;
        } else {
            this.logUtil.putF_3(("No ServiceReference: " + ::jcall("bundle.input.automation.robot.InputAutomationRobotChangeListener", "getName_0")), this, "getInputAutomationRobotChangeListener");
            return null;
        }
    }
    

    function addRobots_1(context) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "addRobots");
            local inputAutomationRobotChangeListener = this.getInputAutomationRobotChangeListener_1(context);
            if ((inputAutomationRobotChangeListener != null)) {
                for (local index = 0; (index < this.getInputRobotInterface_0().len()); index++) {
                    local inputAutomationRobotChangeEvent = ::InputAutomationRobotUtil.getChangeEvent_1(this.getInputRobotInterface_0()[index]);
                    inputAutomationRobotChangeListener.onAdd_1(inputAutomationRobotChangeEvent);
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
    

    function removeRobots_1(context) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "removeRobots");
            local inputAutomationRobotChangeListener = this.getInputAutomationRobotChangeListener_1(context);
            if ((inputAutomationRobotChangeListener != null)) {
                for (local index = 0; (index < this.getInputRobotInterface_0().len()); index++) {
                    local inputAutomationRobotChangeEvent = ::InputAutomationRobotUtil.getChangeEvent_1(this.getInputRobotInterface_0()[index]);
                    inputAutomationRobotChangeListener.onRemove_1(inputAutomationRobotChangeEvent);
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.putF_3(this.commonStrings.EXCEPTION, this, "removeRobots");
            } else {
                throw jcaught1;
            }
        }
    }
    

    function start_1(context) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.START);
        this.addRobots_1(context);
        this.registerAsService_1(context);
    }
    

    function stop_1(context) {
        this.logUtil.putF_3("Stop", this, this.commonStrings.START);
        this.removeRobots_1(context);
    }
    

    function getServiceFactory_0() {
        return this.serviceFactory;
    }
    

    function setServiceFactory_1(serviceObject) {
        this.serviceFactory = serviceObject;
    }
    

    function getInputRobotInterface_0() {
        return this.inputRobotInterface;
    }
    

    function setInputRobotInterface_1(inputRobotInterface) {
        this.inputRobotInterface = inputRobotInterface;
    }
}


