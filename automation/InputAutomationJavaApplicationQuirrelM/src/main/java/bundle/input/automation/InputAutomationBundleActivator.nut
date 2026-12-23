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
// package bundle.input.automation

::InputAutomationBundleActivator <- class(::JObject) {
    static jclassname = "InputAutomationBundleActivator";
    static jpackage = "bundle.input.automation";
    static jinterfaces = " BundleActivator InputAutomationBundleActivatorListenerInterface ";
    logUtil = null;
    commonStrings = null;

    function initFields_InputAutomationBundleActivator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_InputAutomationBundleActivator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationBundleActivator();
        return this;
    }
    function staticGet_moduleManagementThread() {
        if (!("InputAutomationBundleActivator.moduleManagementThread" in ::jstatic)) {
            ::jstatic["InputAutomationBundleActivator.moduleManagementThread"] <- null;
            ::jstatic["InputAutomationBundleActivator.moduleManagementThread"] <- null;
        }
        return ::jstatic["InputAutomationBundleActivator.moduleManagementThread"];
    }
    function staticSet_moduleManagementThread(value) {
        ::jstatic["InputAutomationBundleActivator.moduleManagementThread"] <- value;
        return value;
    };
    function staticGet_bundleContext() {
        if (!("InputAutomationBundleActivator.bundleContext" in ::jstatic)) {
            ::jstatic["InputAutomationBundleActivator.bundleContext"] <- null;
            ::jstatic["InputAutomationBundleActivator.bundleContext"] <- null;
        }
        return ::jstatic["InputAutomationBundleActivator.bundleContext"];
    }
    function staticSet_bundleContext(value) {
        ::jstatic["InputAutomationBundleActivator.bundleContext"] <- value;
        return value;
    };
    

    function getBundleContext_0() {
        return ::InputAutomationBundleActivator.staticGet_bundleContext();
    }
    

    function start_1(bundleContext) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.START);
            ::InputAutomationBundleActivator.staticSet_bundleContext(bundleContext);
            ::InputAutomationBundleActivator.staticSet_moduleManagementThread(::Thread().jinit_Thread_1(::InputAutomationNewBundleRunnable().jinit_InputAutomationNewBundleRunnable_1(this)));
            ::InputAutomationBundleActivator.staticGet_moduleManagementThread().start_0();
            ::InputAutomationJFrame.create_1(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.START, e);
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function registerAsService_0() {
        ::OSGIActivatorUtil.registerAsService_3(this.getBundleContext_0(), ::InputAutomationServiceFactory.getInstance_0(), ::jcall("bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener", "getName_0"));
        ::OSGIActivatorUtil.registerAsService_3(this.getBundleContext_0(), ::InputAutomationServiceFactory.getInstance_0(), ::jcall("bundle.input.automation.robot.InputAutomationRobotChangeListener", "getName_0"));
    }
    

    function useServices_0() {
        ::InputAutomationRobotServiceConsumer().jinit_InputAutomationRobotServiceConsumer_1(this.getBundleContext_0()).process_0();
        ::InputAutomationModuleServiceConsumer().jinit_InputAutomationModuleServiceConsumer_1(this.getBundleContext_0()).process_0();
    }
    

    function stop_1(context) {
        this.logUtil.putF_3(this.commonStrings.START, this, "stop");
        if ((::InputAutomationJFrame.getInstance_0() != null)) {
            ::InputAutomationJFrame.destroy_0();
        } else {
            this.logUtil.putF_3("Nothing to stop", this, "stop");
        }
    }
}


