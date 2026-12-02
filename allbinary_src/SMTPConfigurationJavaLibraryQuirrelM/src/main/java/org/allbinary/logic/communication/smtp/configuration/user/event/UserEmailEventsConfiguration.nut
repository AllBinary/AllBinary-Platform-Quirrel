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

::UserEmailEventsConfiguration <- class(::JObject) {
    static jclassname = "UserEmailEventsConfiguration";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " UserEmailEventsConfigurationInterface ";
    logUtil = null;
    commonStrings = null;
    emailEventHashMap = null;

    function initFields_UserEmailEventsConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.emailEventHashMap = null;
    }
    

    function jinit_UserEmailEventsConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventsConfiguration();
        this.init_0();
        return this;
    }
    

    function jinit_UserEmailEventsConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventsConfiguration();
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.emailEventHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, " Constructor");
        }
    }
    

    function getEventConfigurationHashMap_0() {
        return this.emailEventHashMap;
    }
    

    function addUserEmailEventConfiguration_1(userEmailEventConfigurationInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(("Adding: " + userEmailEventConfigurationInterface.log_0()), this, "addUserEmailEventConfiguration");
        }
        this.emailEventHashMap.put_2(::jcall(userEmailEventConfigurationInterface, "getName_0"), userEmailEventConfigurationInterface);
    }
    

    function getEventListener_3(abeClientInformation, userEmailEventNameData, userInterface) {
        local userEmailEventConfigurationInterface = this.emailEventHashMap.get_1(::jcall(userEmailEventNameData, "toString_0"));
        return ::UserEmailEventListenerFactory.getInstance_3(abeClientInformation, userEmailEventConfigurationInterface, userInterface);
    }
}


