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
// package org.allbinary.input.automation.osgi

::InputAutomationServiceFactory <- class(::JObject) {
    static jclassname = "InputAutomationServiceFactory";
    static jpackage = "org.allbinary.input.automation.osgi";
    static jinterfaces = " ServiceFactory ";
    static jclinitstate = [0, "InputAutomationServiceFactory"];
    logUtil = null;
    commonStrings = null;

    function initFields_InputAutomationServiceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_inputAutomationServiceFactory() {
        if (::InputAutomationServiceFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputAutomationServiceFactory);
            if (!("InputAutomationServiceFactory.inputAutomationServiceFactory" in ::jstatic)) {
                ::jstatic["InputAutomationServiceFactory.inputAutomationServiceFactory"] <- null;
                ::jstatic["InputAutomationServiceFactory.inputAutomationServiceFactory"] <- ::InputAutomationServiceFactory().jinit_InputAutomationServiceFactory_0();
            }
        }
        return ::jstatic["InputAutomationServiceFactory.inputAutomationServiceFactory"];
    }
    function staticSet_inputAutomationServiceFactory(value) {
        if (::InputAutomationServiceFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationServiceFactory);
        ::jstatic["InputAutomationServiceFactory.inputAutomationServiceFactory"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputAutomationServiceFactory, ["inputAutomationServiceFactory"]);
    }
    

    function jinit_InputAutomationServiceFactory_0() {
        if (::InputAutomationServiceFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationServiceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationServiceFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::InputAutomationServiceFactory.staticGet_inputAutomationServiceFactory();
    }
    

    function getService_2(bundle, registration) {
        this.logUtil.putF_3(this.commonStrings.START, this, "getService");
        return ::InputAutomationJFrame.getInstance_0();
    }
    

    function ungetService_3(bundle, registration, service) {
    }
}


