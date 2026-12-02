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

::InputAutomationModuleConfiguration <- class(::JObject) {
    static jclassname = "InputAutomationModuleConfiguration";
    static jpackage = "org.allbinary.input.automation.module.configuration";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    className = null;
    name = null;
    inputAutomationModuleInterface = null;

    function initFields_InputAutomationModuleConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.className = null;
        this.name = null;
        this.inputAutomationModuleInterface = null;
    }
    

    function jinit_InputAutomationModuleConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfiguration();
        return this;
    }
    

    function jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfiguration();
        this.init_2(abeClientInformation, node);
        return this;
    }
    

    function jinit_InputAutomationModuleConfiguration_3(abeClientInformation, name, className) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfiguration();
        this.setName_1(name);
        this.setClassName_1(className);
        this.init_1(abeClientInformation);
        return this;
    }
    

    function jinit_InputAutomationModuleConfiguration_1(inputAutomationModuleInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationModuleConfiguration();
        this.setInputAutomationModuleInterface_1(inputAutomationModuleInterface);
        this.setClassName_1(::jcall(::jgetclass(this.inputAutomationModuleInterface), "getName_0"));
        return this;
    }
    

    function init_2(abeClientInformation, node) {
        local nodeList = node.getChildNodes_0();
        if ((nodeList != null)) {
            local classNameNode = ::DomSearchHelper.getNode_2(::DynamicObjectData.staticGet_NAME(), nodeList);
            if ((classNameNode != null)) {
                this.setClassName_1(::DomNodeHelper.getTextNodeValue_1(classNameNode));
                this.init_1(abeClientInformation);
            } else {
                this.logUtil.putF_3("Class Node Null", this, this.commonStrings.INIT);
            }
        } else {
            this.logUtil.putF_3((::InputAutomationData.staticGet_NAME() + " Node Has No Children"), this, "Contructor");
        }
    }
    

    function init_1(abeClientInformation) {
        try {
            this.logUtil.putF_3(("Name: " + this.getName_0()), this, this.commonStrings.INIT);
            this.logUtil.putF_3(("ClassName: " + this.className), this, this.commonStrings.INIT);
            this.setInputAutomationModuleInterface_1(::AbeFactory.getInstance_0().getInstance_0().getInstance_2(abeClientInformation, this.getClassName_0()));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toDomNode_1(document) {
        local node = document.createElement_1(::InputAutomationModuleData.staticGet_NAME());
        local classNameNode = ::ModDomHelper.createTextNode_3(document, ::DynamicObjectData.staticGet_NAME(), this.getClassName_0());
        node.appendChild_1(classNameNode);
        return node;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.logUtil.putF_3(("Name: " + name), this, "setName");
        this.name = name;
    }
    

    function getClassName_0() {
        return this.className;
    }
    

    function setClassName_1(className) {
        this.logUtil.putF_3(("ClassName : " + className), this, "setClassName");
        this.className = className;
    }
    

    function getInputAutomationModuleInterface_0() {
        return this.inputAutomationModuleInterface;
    }
    

    function setInputAutomationModuleInterface_1(inputAutomationModuleInterface) {
        this.logUtil.putF_3(("InputAutomationModuleFactoryInterface : " + ::jstr(inputAutomationModuleInterface)), this, "setInputAutomationModuleInterface");
        this.inputAutomationModuleInterface = inputAutomationModuleInterface;
        this.setName_1(::jcall(this.inputAutomationModuleInterface, "getName_0"));
    }
}


