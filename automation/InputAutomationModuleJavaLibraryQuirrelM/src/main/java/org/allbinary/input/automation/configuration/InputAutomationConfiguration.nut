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

//name="inputAutomationConfiguration", 
::InputAutomationConfiguration <- class(::JObject) {
    static jclassname = "InputAutomationConfiguration";
    static jpackage = "org.allbinary.input.automation.configuration";
    static jinterfaces = " ";
    logUtil = null;
    installed = false;
    inputAutomationModuleConfigurationList = null;

    function initFields_InputAutomationConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.installed = false;
        this.inputAutomationModuleConfigurationList = null;
    }
    function staticGet_FILENAME() {
        if (!("InputAutomationConfiguration.FILENAME" in ::jstatic)) {
            ::jstatic["InputAutomationConfiguration.FILENAME"] <- null;
            ::jstatic["InputAutomationConfiguration.FILENAME"] <- "InputAutomationConfig.xml";
        }
        return ::jstatic["InputAutomationConfiguration.FILENAME"];
    }
    function staticSet_FILENAME(value) {
        ::jstatic["InputAutomationConfiguration.FILENAME"] <- value;
        return value;
    };
    

    function jinit_InputAutomationConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputAutomationConfiguration();
        return this;
    }
    

    function getFile_0() {
        return ::File().jinit_File_1(::InputAutomationConfiguration.staticGet_FILENAME());
    }
    

    function isInstalled_0() {
        return this.installed;
    }
    

    function setInstalled_1(installed) {
        this.installed = installed;
        this.logUtil.putF_3(("Installed: " + ::jstr(installed)), this, "setIntalled");
    }
    

    function getInputAutomationModuleConfigurationList_0() {
        return this.inputAutomationModuleConfigurationList;
    }
    

    function save_0() {
        local document = ::DomDocumentHelper.create_0();
        local file = ::File().jinit_File_1(::InputAutomationConfiguration.staticGet_FILENAME());
        ::FileUtil.getInstance_0().copy_2(::AbPath().jinit_AbPath_2(file.getAbsolutePath_0(), ::StringUtil.getInstance_0().EMPTY_STRING), ::AbPath().jinit_AbPath_2((file.getAbsolutePath_0() + ".bak.xml"), ::StringUtil.getInstance_0().EMPTY_STRING));
        local jaxbContext = ::JAXBContext.newInstance_1("InputAutomationConfiguration");
        local marshaller = jaxbContext.createMarshaller_0();
        marshaller.setProperty_2(::Marshaller.staticGet_JAXB_FORMATTED_OUTPUT(), true);
        marshaller.marshal_2(this, document);
        ::DomDocumentFileHelper.save_2(::FileWrapperUtil.wrapFile_1(file), document);
    }
}


