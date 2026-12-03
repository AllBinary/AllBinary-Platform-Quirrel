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
// package org.allbinary.business.context.configuration

::ContextConfigurationView <- class(::JObject) {
    static jclassname = "ContextConfigurationView";
    static jpackage = "org.allbinary.business.context.configuration";
    static jinterfaces = " DomNodeInterface ";
    contextConfigurationInterface = null;

    function initFields_ContextConfigurationView() {
        ;
    }
    

    // jquirrel overload: Node
    function jinit_ContextConfigurationView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationView();
        local childNodeList = node.getChildNodes_0();
        this.contextConfigurationInterface = ::ContextConfiguration().jinit_ContextConfiguration_0();
        local emailConfigurationNode = ::DomSearchHelper.getNode_2(::EmailServerConfigurationData.staticGet_NAME(), childNodeList);
        local emailServerConfigurationView = ::EmailServerConfigurationView().jinit_EmailServerConfigurationView_1(emailConfigurationNode);
        this.contextConfigurationInterface.setEmailServerConfigurationInterface_1(emailServerConfigurationView.getEmailConfigurationInterface_0());
        return this;
    }
    

    // jquirrel overload: ContextConfigurationInterface
    function jinit_ContextConfigurationView_1_jo2(contextConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationView();
        this.contextConfigurationInterface = contextConfigurationInterface;
        return this;
    }

    // Quirrel: Java overloads of jinit_ContextConfigurationView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_ContextConfigurationView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_ContextConfigurationView_1_jo1(jarg0);
        return this.jinit_ContextConfigurationView_1_jo2(jarg0);
    }
    

    function getContextConfigurationInterface_0() {
        return this.contextConfigurationInterface;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::ContextConfigurationData.getInstance_0().NAME);
        local emailServerConfigurationView = ::EmailServerConfigurationView().jinit_EmailServerConfigurationView_1(this.getContextConfigurationInterface_0().getEmailServerConfigurationInterface_0());
        node.appendChild_1(emailServerConfigurationView.toXmlNode_1(document));
        return node;
    }
}


