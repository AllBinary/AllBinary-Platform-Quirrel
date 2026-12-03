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
// package org.allbinary.input.automation.module.configuration

::InputAutomationModuleConfigurations <- class(::JObject) {
    static jclassname = "InputAutomationModuleConfigurations";
    static jpackage = "org.allbinary.input.automation.module.configuration";
    static jinterfaces = " ";
    logUtil = null;
    hashMap = null;

    function initFields_InputAutomationModuleConfigurations() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.hashMap = null;
    }
    

    // jquirrel overload: AbeClientInformationInterface File
    function jinit_InputAutomationModuleConfigurations_2_jo1(abeClientInformation, file) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfigurations();
        this.setHashMap_1(::HashMap().jinit_HashMap_0());
        local bytes = ::jnewarray(100000, 0);
        local idFile = ::FileInputStream().jinit_FileInputStream_1(file);
        local length = idFile.read_1(bytes);
        local data = ::jnewstring(bytes);
        local endIndex = ::jcall(data, "lastIndexOf_1", '>');
        local document = ::DomDocumentHelper.create_1(::jcall(data, "substring_2", 0, ::jint(endIndex + 1)));
        local nodeList = document.getElementsByTagName_1(::NewInputAutomationModulesData.staticGet_NAME());
        if ((nodeList.getLength_0() > 0)) {
            local nameNodeList = document.getElementsByTagName_1(::InputAutomationModuleData.staticGet_NAME());
            this.logUtil.putF_3(("Number Of Module(s) Specified: " + ::jstr(nameNodeList.getLength_0())), this, "Contructor");
            for (local index = 0; (index < nameNodeList.getLength_0()); index++) {
                local node = nameNodeList.item_1(index);
                this.add_1(::InputAutomationModuleConfiguration().jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node));
            }
        }
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface Document
    function jinit_InputAutomationModuleConfigurations_2_jo2(abeClientInformation, document) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfigurations();
        this.setHashMap_1(::HashMap().jinit_HashMap_0());
        local nameNodeList = document.getElementsByTagName_1(::InputAutomationModuleData.staticGet_NAME());
        this.logUtil.putF_3(("Number Of Module(s) Specified: " + ::jstr(nameNodeList.getLength_0())), this, "Contructor");
        for (local index = 0; (index < nameNodeList.getLength_0()); index++) {
            local node = nameNodeList.item_1(index);
            this.add_1(::InputAutomationModuleConfiguration().jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node));
        }
        return this;
    }

    // Quirrel: Java overloads of jinit_InputAutomationModuleConfigurations_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_InputAutomationModuleConfigurations_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "AbeClientInformationInterface File")) return this.jinit_InputAutomationModuleConfigurations_2_jo1(jarg0, jarg1);
        return this.jinit_InputAutomationModuleConfigurations_2_jo2(jarg0, jarg1);
    }
    

    function jinit_InputAutomationModuleConfigurations_1(inputAutomationModuleConfigurationList) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfigurations();
        this.setHashMap_1(::HashMap().jinit_HashMap_0());
        local size = inputAutomationModuleConfigurationList.size_0();
        local inputAutomationModuleConfiguration = null;
        for (local index = 0; (index < size); index++) {
            inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get_1(index);
            this.add_1(inputAutomationModuleConfiguration);
        }
        return this;
    }
    

    function jinit_InputAutomationModuleConfigurations_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfigurations();
        this.setHashMap_1(::HashMap().jinit_HashMap_0());
        return this;
    }
    

    function add_1(inputAutomationModuleConfiguration) {
        this.getHashMap_0().put_2(inputAutomationModuleConfiguration.getClassName_0(), inputAutomationModuleConfiguration);
    }
    

    function remove_1(inputAutomationModuleConfiguration) {
        this.getHashMap_0().remove_1(inputAutomationModuleConfiguration.getClassName_0());
    }
    

    function getHashMap_0() {
        return this.hashMap;
    }
    

    function setHashMap_1(hashMap) {
        this.hashMap = hashMap;
    }
}


