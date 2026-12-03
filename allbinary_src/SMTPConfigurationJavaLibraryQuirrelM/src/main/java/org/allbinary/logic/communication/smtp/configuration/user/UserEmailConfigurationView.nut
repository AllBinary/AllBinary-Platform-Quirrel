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
// package org.allbinary.logic.communication.smtp.configuration.user

::UserEmailConfigurationView <- class(::JObject) {
    static jclassname = "UserEmailConfigurationView";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    userEmailConfigurationInterface = null;

    function initFields_UserEmailConfigurationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    // jquirrel overload: Node
    function jinit_UserEmailConfigurationView_1_jo1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailConfigurationView();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.userEmailConfigurationInterface = ::UserEmailConfiguration().jinit_UserEmailConfiguration_0();
        local childNodeList = node.getChildNodes_0();
        local userEmailEventsConfigurationNode = ::DomSearchHelper.getNodeNoThrow_2(::UserEmailEventsConfigurationData.staticGet_NAME(), childNodeList);
        local userEmailEventsConfigurationView = ::UserEmailEventsConfigurationView().jinit_UserEmailEventsConfigurationView_1(userEmailEventsConfigurationNode);
        this.userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface_1(userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface_0());
        return this;
    }
    

    // jquirrel overload: UserEmailConfigurationInterface
    function jinit_UserEmailConfigurationView_1_jo2(userEmailConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailConfigurationView();
        this.userEmailConfigurationInterface = userEmailConfigurationInterface;
        return this;
    }

    // Quirrel: Java overloads of jinit_UserEmailConfigurationView_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_UserEmailConfigurationView_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_UserEmailConfigurationView_1_jo1(jarg0);
        return this.jinit_UserEmailConfigurationView_1_jo2(jarg0);
    }
    

    function getEmailConfigurationInterface_0() {
        return this.userEmailConfigurationInterface;
    }
    

    function toXmlNode_1(document) {
        local emailConfigurationMapping = ::UserEmailConfigurationMapping().jinit_UserEmailConfigurationMapping_1(this.userEmailConfigurationInterface);
        local hashMap = emailConfigurationMapping.toHashMap_0();
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::UserEmailConfigurationData.staticGet_NAME(), hashMap);
        local userEmailConfigurationInterface = this.getEmailConfigurationInterface_0();
        local userEmailEventsConfigurationInterface = userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface_0();
        local userEmailEventsConfigurationView = ::UserEmailEventsConfigurationView().jinit_UserEmailEventsConfigurationView_1(userEmailEventsConfigurationInterface);
        node.appendChild_1(userEmailEventsConfigurationView.toXmlNode_1(document));
        return node;
    }
}


