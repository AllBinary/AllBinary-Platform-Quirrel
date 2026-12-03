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
// package org.allbinary.logic.communication.ftp.configuration

::FtpConfigurationView <- class(::JObject) {
    static jclassname = "FtpConfigurationView";
    static jpackage = "org.allbinary.logic.communication.ftp.configuration";
    static jinterfaces = " DomNodeInterface ";
    ftpConfigurationInterface = null;

    function initFields_FtpConfigurationView() {
        this.ftpConfigurationInterface = null;
    }
    

    // jquirrel overload: Node
    function jinit_FtpConfigurationView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FtpConfigurationView();
        this.setFtpConfigurationInterface_1(::FtpConfiguration().jinit_FtpConfiguration_0());
        local chileNodeList = node.getChildNodes_0();
        local server = ::DomNodeHelper.getTextNodeValue_2(::FtpConfigurationData.staticGet_SERVER(), chileNodeList);
        this.getFtpConfigurationInterface_0().setServer_1(server);
        local userName = ::DomNodeHelper.getTextNodeValue_2(::FtpConfigurationData.staticGet_USERNAME(), chileNodeList);
        this.getFtpConfigurationInterface_0().setUserName_1(userName);
        local password = ::DomNodeHelper.getTextNodeValue_2(::FtpConfigurationData.staticGet_PASSWORD(), chileNodeList);
        this.getFtpConfigurationInterface_0().setPassword_1(password);
        local path = ::DomNodeHelper.getTextNodeValue_2(::FtpConfigurationData.staticGet_PATH(), chileNodeList);
        this.getFtpConfigurationInterface_0().setPath_1(path);
        return this;
    }
    

    // jquirrel overload: FtpConfigurationInterface
    function jinit_FtpConfigurationView_1_jo2(ftpConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FtpConfigurationView();
        this.setFtpConfigurationInterface_1(ftpConfigurationInterface);
        return this;
    }

    // Quirrel: Java overloads of jinit_FtpConfigurationView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_FtpConfigurationView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_FtpConfigurationView_1_jo1(jarg0);
        return this.jinit_FtpConfigurationView_1_jo2(jarg0);
    }
    

    function toXmlNode_1(document) {
        local ftpConfigurationMapping = ::FtpConfigurationMapping().jinit_FtpConfigurationMapping_1(this.getFtpConfigurationInterface_0());
        local hashMap = ftpConfigurationMapping.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::FtpConfigurationData.staticGet_NAME(), hashMap);
        return node;
    }
    

    function getFtpConfigurationInterface_0() {
        return this.ftpConfigurationInterface;
    }
    

    function setFtpConfigurationInterface_1(ftpConfigurationInterface) {
        this.ftpConfigurationInterface = ftpConfigurationInterface;
    }
}


