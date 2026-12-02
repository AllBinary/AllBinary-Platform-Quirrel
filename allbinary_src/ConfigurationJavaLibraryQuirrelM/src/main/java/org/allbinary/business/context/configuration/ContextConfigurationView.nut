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
    

    function jinit_ContextConfigurationView_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationView();
        local childNodeList = node.getChildNodes_0();
        this.contextConfigurationInterface = ::ContextConfiguration().jinit_ContextConfiguration_0();
        local emailConfigurationNode = ::DomSearchHelper.getNode_2(::EmailServerConfigurationData.staticGet_NAME(), childNodeList);
        local emailServerConfigurationView = ::EmailServerConfigurationView().jinit_EmailServerConfigurationView_1(emailConfigurationNode);
        this.contextConfigurationInterface.setEmailServerConfigurationInterface_1(emailServerConfigurationView.getEmailConfigurationInterface_0());
        return this;
    }
    

    function jinit_ContextConfigurationView_1(contextConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfigurationView();
        this.contextConfigurationInterface = contextConfigurationInterface;
        return this;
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


