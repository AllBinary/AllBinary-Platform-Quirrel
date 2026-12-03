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
// package org.allbinary.business.user.modules.configuration

::UserConfigurationView <- class(::JObject) {
    static jclassname = "UserConfigurationView";
    static jpackage = "org.allbinary.business.user.modules.configuration";
    static jinterfaces = " DomNodeInterface ";
    userConfigurationInterface = null;

    function initFields_UserConfigurationView() {
        ;
    }
    

    // jquirrel overload: Node
    function jinit_UserConfigurationView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfigurationView();
        this.userConfigurationInterface = ::UserConfiguration().jinit_UserConfiguration_0();
        local childNodeList = node.getChildNodes_0();
        local emailConfigurationNode = ::DomSearchHelper.getNode_2(::UserEmailConfigurationData.staticGet_NAME(), childNodeList);
        local userEmailConfigurationView = ::UserEmailConfigurationView().jinit_UserEmailConfigurationView_1(emailConfigurationNode);
        local userEmailConfigurationInterface = userEmailConfigurationView.getEmailConfigurationInterface_0();
        this.userConfigurationInterface.setUserEmailConfigurationInterface_1(userEmailConfigurationInterface);
        local timeCreatedNode = ::DomSearchHelper.getNode_2(::EntryData.getInstance_0().TIMECREATED, childNodeList);
        local timeCreatedView = ::TimeCreatedView().jinit_TimeCreatedView_1(timeCreatedNode);
        this.userConfigurationInterface.setTimeCreated_1(timeCreatedView.getTimeCreated_0());
        local timeLastModifiedNode = ::DomSearchHelper.getNode_2(::EntryData.getInstance_0().LASTMODIFIED, childNodeList);
        local timeLastModifiedView = ::TimeLastModifiedView().jinit_TimeLastModifiedView_1(timeLastModifiedNode);
        this.userConfigurationInterface.setTimeLastModified_1(timeLastModifiedView.getTimeLastModified_0());
        return this;
    }
    

    // jquirrel overload: UserConfigurationInterface
    function jinit_UserConfigurationView_1_jo2(userConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfigurationView();
        this.userConfigurationInterface = userConfigurationInterface;
        return this;
    }

    // Quirrel: Java overloads of jinit_UserConfigurationView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_UserConfigurationView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_UserConfigurationView_1_jo1(jarg0);
        return this.jinit_UserConfigurationView_1_jo2(jarg0);
    }
    

    function getUserConfigurationInterface_0() {
        return this.userConfigurationInterface;
    }
    

    function toXmlNode_1(document) {
        local node = document.createElement_1(::UserConfigurationData.staticGet_NAME());
        local userEmailConfigurationView = ::UserEmailConfigurationView().jinit_UserEmailConfigurationView_1(this.userConfigurationInterface.getUserEmailConfigurationInterface_0());
        node.appendChild_1(userEmailConfigurationView.toXmlNode_1(document));
        local timeCreatedView = ::TimeCreatedView().jinit_TimeCreatedView_1(this.userConfigurationInterface.getTimeCreated_0());
        node.appendChild_1(timeCreatedView.toXmlNode_1(document));
        local timeLastModifiedView = ::TimeLastModifiedView().jinit_TimeLastModifiedView_1(this.userConfigurationInterface.getTimeLastModified_0());
        node.appendChild_1(timeLastModifiedView.toXmlNode_1(document));
        return node;
    }
}


