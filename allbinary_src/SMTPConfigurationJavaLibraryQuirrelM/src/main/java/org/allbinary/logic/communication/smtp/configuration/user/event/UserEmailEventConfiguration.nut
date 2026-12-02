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

::UserEmailEventConfiguration <- class(::JObject) {
    static jclassname = "UserEmailEventConfiguration";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " UserEmailEventConfigurationInterface ";
    logUtil = null;
    name = null;
    eventListenerClassPath = null;

    function initFields_UserEmailEventConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.name = null;
        this.eventListenerClassPath = null;
    }
    

    function jinit_UserEmailEventConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventConfiguration();
        this.setName_1(::StringUtil.getInstance_0().EMPTY_STRING);
        this.setEventListenerClassPath_1(::StringUtil.getInstance_0().EMPTY_STRING);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3("New", this, " Constructor");
        }
        return this;
    }
    

    function jinit_UserEmailEventConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventConfiguration();
        this.setName_1(hashMap.get_1(::UserEmailEventConfigurationData.staticGet_NAME()));
        this.setEventListenerClassPath_1(hashMap.get_1(::UserEmailEventConfigurationData.staticGet_LISTENER_CLASSPATH()));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(("Log: " + ::jstr(this.log_0())), this, " Constructor");
        }
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getEventListenerClassPath_0() {
        return this.eventListenerClassPath;
    }
    

    function setEventListenerClassPath_1(eventListenerClassPath) {
        this.eventListenerClassPath = eventListenerClassPath;
    }
    

    function log_0() {
        return (((("\nUser Email Event Log Info:" + "\nName: ") + this.getName_0()) + "\nEventListenerClassPath: ") + ::jstr(this.getEventListenerClassPath_0()));
    }
}


