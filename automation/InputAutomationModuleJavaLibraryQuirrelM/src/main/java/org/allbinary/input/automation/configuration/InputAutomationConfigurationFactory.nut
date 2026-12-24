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

::InputAutomationConfigurationFactory <- class(::JObject) {
    static jclassname = "InputAutomationConfigurationFactory";
    static jpackage = "org.allbinary.input.automation.configuration";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputAutomationConfigurationFactory"];
    logUtil = null;
    inputAutomationConfiguration = null;

    function initFields_InputAutomationConfigurationFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.inputAutomationConfiguration = null;
    }
    function staticGet_instance() {
        if (::InputAutomationConfigurationFactory.jclinitstate[0] != 3) {
            ::jclinit(::InputAutomationConfigurationFactory);
            if (!("InputAutomationConfigurationFactory.instance" in ::jstatic)) {
                ::jstatic["InputAutomationConfigurationFactory.instance"] <- null;
                ::jstatic["InputAutomationConfigurationFactory.instance"] <- ::InputAutomationConfigurationFactory().jinit_InputAutomationConfigurationFactory_0();
            }
        }
        return ::jstatic["InputAutomationConfigurationFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::InputAutomationConfigurationFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationConfigurationFactory);
        ::jstatic["InputAutomationConfigurationFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputAutomationConfigurationFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InputAutomationConfigurationFactory.staticGet_instance();
    }
    

    function jinit_InputAutomationConfigurationFactory_0() {
        if (::InputAutomationConfigurationFactory.jclinitstate[0] != 3) ::jclinit(::InputAutomationConfigurationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationConfigurationFactory();
        return this;
    }
    

    function init_1(abeClientInformation) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local INPUT_AUTOMATION_CONFIGURATION = "InputAutomationConfiguration";
        local file = ::InputAutomationConfiguration.getFile_0();
        if (file.isFile_0()) {
            logUtil.putF_3("LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            local jaxbContext = ::JAXBContext.newInstance_1("InputAutomationConfiguration");
            local unmarshaller = jaxbContext.createUnmarshaller_0();
            local root = unmarshaller.unmarshal_2(::StreamSource().jinit_StreamSource_1(::FileInputStream().jinit_FileInputStream_1(file)), "InputAutomationConfiguration");
            this.inputAutomationConfiguration = root.getValue_0();
            local inputAutomationModuleConfigurationList = this.inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0();
            logUtil.putF_3(((("isInstalled: " + ::jstr(this.inputAutomationConfiguration.isInstalled_0())) + " inputAutomationModuleConfigurationList: ") + ::jstr(inputAutomationModuleConfigurationList)), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            if ((inputAutomationModuleConfigurationList != null)) {
                local size = inputAutomationModuleConfigurationList.size_0();
                local inputAutomationModuleConfiguration = null;
                for (local index = 0; (index < size); index++) {
                    inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get_1(index);
                    inputAutomationModuleConfiguration.init_1(abeClientInformation);
                }
            }
            logUtil.putF_3("LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
        } else {
            logUtil.putF_3("New Configuration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            this.inputAutomationConfiguration = ::InputAutomationConfiguration().jinit_InputAutomationConfiguration_0();
        }
    }
}


