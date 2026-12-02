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

::UserEmailEventsConfigurationView <- class(::JObject) {
    static jclassname = "UserEmailEventsConfigurationView";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    userEmailEventsConfigurationInterface = null;

    function initFields_UserEmailEventsConfigurationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_UserEmailEventsConfigurationView_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventsConfigurationView();
        this.userEmailEventsConfigurationInterface = ::UserEmailEventsConfiguration().jinit_UserEmailEventsConfiguration_0();
        local childNodeList = node.getChildNodes_0();
        local emailEventConfigurationNodeVector = ::DomSearchHelper.getAllNodesNoThrow_2(::UserEmailEventConfigurationData.staticGet_NAME(), childNodeList);
        local size = emailEventConfigurationNodeVector.size_0();
        for (local index = 0; (index < size); index++) {
            local userEmailConfigurationNode = emailEventConfigurationNodeVector.get_1(index);
            local userEmailEventConfigurationView = ::UserEmailEventConfigurationView().jinit_UserEmailEventConfigurationView_1(userEmailConfigurationNode);
            this.userEmailEventsConfigurationInterface.addUserEmailEventConfiguration_1(userEmailEventConfigurationView.getUserEmailEventConfigurationInterface_0());
        }
        return this;
    }
    

    function jinit_UserEmailEventsConfigurationView_1(userEmailEventsConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventsConfigurationView();
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
        return this;
    }
    

    function getUserEmailEventsConfigurationInterface_0() {
        return this.userEmailEventsConfigurationInterface;
    }
    

    function toXmlNode_1(document) {
        local userEmailConfigurationMapping = ::UserEmailEventsConfigurationMapping().jinit_UserEmailEventsConfigurationMapping_1(this.userEmailEventsConfigurationInterface);
        local node = document.createElement_1(::UserEmailEventsConfigurationData.staticGet_NAME());
        local emailEventHashMap = this.getUserEmailEventsConfigurationInterface_0().getEventConfigurationHashMap_0();
        local set = emailEventHashMap.keySet_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(("Number Of Email Events Specified in file: " + ::jstr(set.size_0())), this, this.commonStrings.CONSTRUCTOR);
        }
        local eventNameArray = set.toArray_0();
        local size = eventNameArray.len();
        for (local index = 0; (index < size); index++) {
            local eventName = eventNameArray[index];
            local userEmailEventsConfigurationInterface = emailEventHashMap.get_1(eventName);
            local userEmailEventConfigurationView = ::UserEmailEventConfigurationView().jinit_UserEmailEventConfigurationView_1(userEmailEventsConfigurationInterface);
            node.appendChild_1(userEmailEventConfigurationView.toXmlNode_1(document));
        }
        return node;
    }
}


