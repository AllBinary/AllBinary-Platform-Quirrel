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
// package org.allbinary.logic.communication.smtp.configuration.server

::EmailServerConfigurationView <- class(::JObject) {
    static jclassname = "EmailServerConfigurationView";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.server";
    static jinterfaces = " DomNodeInterface ";
    emailServerConfigurationInterface = null;

    function initFields_EmailServerConfigurationView() {
        ;
    }
    

    // jquirrel overload: Node
    function jinit_EmailServerConfigurationView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfigurationView();
        local childNodeList = node.getChildNodes_0();
        local server = ::DomNodeHelper.getTextNodeValue_2(::EmailServerConfigurationData.staticGet_SERVER(), childNodeList);
        local accountName = ::DomNodeHelper.getTextNodeValue_2(::EmailServerConfigurationData.staticGet_ACCOUNT(), childNodeList);
        local password = ::DomNodeHelper.getTextNodeValue_2(::EmailServerConfigurationData.staticGet_PASSWORD(), childNodeList);
        this.emailServerConfigurationInterface = ::EmailServerConfiguration().jinit_EmailServerConfiguration_3(accountName, password, server);
        return this;
    }
    

    // jquirrel overload: EmailServerConfigurationInterface
    function jinit_EmailServerConfigurationView_1_jo2(emailServerConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfigurationView();
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
        return this;
    }

    // Quirrel: Java overloads of jinit_EmailServerConfigurationView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_EmailServerConfigurationView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_EmailServerConfigurationView_1_jo1(jarg0);
        return this.jinit_EmailServerConfigurationView_1_jo2(jarg0);
    }
    

    function getEmailConfigurationInterface_0() {
        return this.emailServerConfigurationInterface;
    }
    

    function toXmlNode_1(document) {
        local emailConfigurationMapping = ::EmailServerConfigurationMapping().jinit_EmailServerConfigurationMapping_1(this.emailServerConfigurationInterface);
        local hashMap = emailConfigurationMapping.toHashMap_0();
        local node = ::ModDomHelper.createNodeWithValueNodes_3(document, ::EmailServerConfigurationData.staticGet_NAME(), hashMap);
        return node;
    }
}


