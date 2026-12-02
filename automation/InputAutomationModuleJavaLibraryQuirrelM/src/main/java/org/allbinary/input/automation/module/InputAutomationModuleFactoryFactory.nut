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
// package org.allbinary.input.automation.module

::InputAutomationModuleFactoryFactory <- class(::JObject) {
    static jclassname = "InputAutomationModuleFactoryFactory";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";
    logUtil = null;
    hashMap = null;
    defaultListModelHelper = null;
    helpSetListenerInterface = null;

    function initFields_InputAutomationModuleFactoryFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_InputAutomationModuleFactoryFactory_2(inputAutomationModuleConfigurations, helpSetListenerInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleFactoryFactory();
        this.helpSetListenerInterface = helpSetListenerInterface;
        this.defaultListModelHelper = ::DefaultListModelHelper().jinit_DefaultListModelHelper_0();
        this.hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local collection = inputAutomationModuleConfigurations.getHashMap_0().values_0();
        local iterator = collection.iterator_0();
        local inputAutomationModuleConfiguration = null;
        while (iterator.hasNext_0()) {
            inputAutomationModuleConfiguration = iterator.next_0();
            this.add_1(inputAutomationModuleConfiguration);
        }
        this.defaultListModelHelper.initDefaultModelList_0();
        this.logUtil.putF_3((((("Loaded " + ::jstr(this.hashMap.size_0())) + "/") + ::jstr(this.defaultListModelHelper.getListModel_0().getSize_0())) + " Input Automation Modules"), this, "Contructor");
        return this;
    }
    

    function add_1(inputAutomationModuleConfiguration) {
        local inputAutomationModuleInterface = inputAutomationModuleConfiguration.getInputAutomationModuleInterface_0();
        this.hashMap.put_2(::jcall(inputAutomationModuleConfiguration, "getName_0"), inputAutomationModuleInterface);
        this.defaultListModelHelper.add_1(::jcall(inputAutomationModuleConfiguration, "getName_0"));
        local helpSet = inputAutomationModuleInterface.getHelpSet_0();
        if (!::JavaHelpSetNotifier.isNotified_1(helpSet)) {
            local helpSetEvent = ::HelpSetEvent().jinit_HelpSetEvent_3(this, helpSet, ::HelpSetEvent.staticGet_HELPSET_ADDED());
            this.helpSetListenerInterface.helpSetAdded_1(helpSetEvent);
        }
    }
    

    function getListModel_0() {
        return this.defaultListModelHelper.getListModel_0();
    }
    

    function getInstance_1(moduleName) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(("Getting Module: " + moduleName), this, commonStrings.GET_INSTANCE);
        local inputAutomationModuleFactoryInterface = this.hashMap.get_1(moduleName);
        if ((inputAutomationModuleFactoryInterface == null)) {
            this.logUtil.putF_3((("Module: " + moduleName) + " was null"), this, commonStrings.GET_INSTANCE);
        }
        return inputAutomationModuleFactoryInterface;
    }
}


