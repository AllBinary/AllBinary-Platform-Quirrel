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
// package org.allbinary.logic.communication.smtp.configuration.user.event

::UserEmailEventConfigurationView <- class(::JObject) {
    static jclassname = "UserEmailEventConfigurationView";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " DomNodeInterface ";
    userEmailEventConfigurationInterface = null;

    function initFields_UserEmailEventConfigurationView() {
        this.userEmailEventConfigurationInterface = null;
    }
    

    // jquirrel overload: Node
    function jinit_UserEmailEventConfigurationView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventConfigurationView();
        local childNodeList = node.getChildNodes_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local name = ::DomNodeHelper.getTextNodeValue_2(::UserEmailEventConfigurationData.staticGet_NAME(), childNodeList);
        hashMap.put_2(::UserEmailEventConfigurationData.staticGet_NAME(), name);
        local eventListenerClassPath = ::DomNodeHelper.getTextNodeValue_2(::UserEmailEventConfigurationData.staticGet_LISTENER_CLASSPATH(), childNodeList);
        hashMap.put_2(::UserEmailEventConfigurationData.staticGet_LISTENER_CLASSPATH(), eventListenerClassPath);
        this.setUserEmailEventConfigurationInterface_1(::UserEmailEventConfiguration().jinit_UserEmailEventConfiguration_1(hashMap));
        return this;
    }
    

    // jquirrel overload: UserEmailEventConfigurationInterface
    function jinit_UserEmailEventConfigurationView_1_jo2(userEmailEventConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventConfigurationView();
        this.setUserEmailEventConfigurationInterface_1(userEmailEventConfigurationInterface);
        return this;
    }

    // Quirrel: Java overloads of jinit_UserEmailEventConfigurationView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_UserEmailEventConfigurationView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_UserEmailEventConfigurationView_1_jo1(jarg0);
        return this.jinit_UserEmailEventConfigurationView_1_jo2(jarg0);
    }
    

    function toXmlNode_1(document) {
        local userEmailEventConfigurationMapping = ::UserEmailEventConfigurationMapping().jinit_UserEmailEventConfigurationMapping_1(this.getUserEmailEventConfigurationInterface_0());
        local hashMap = userEmailEventConfigurationMapping.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::UserEmailEventConfigurationData.staticGet_NAME(), hashMap);
        return node;
    }
    

    function getUserEmailEventConfigurationInterface_0() {
        return this.userEmailEventConfigurationInterface;
    }
    

    function setUserEmailEventConfigurationInterface_1(userEmailEventConfigurationInterface) {
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
    }
}


