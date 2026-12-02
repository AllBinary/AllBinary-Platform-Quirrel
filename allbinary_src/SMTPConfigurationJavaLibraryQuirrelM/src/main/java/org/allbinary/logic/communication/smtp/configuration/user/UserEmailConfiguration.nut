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

::UserEmailConfiguration <- class(::JObject) {
    static jclassname = "UserEmailConfiguration";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user";
    static jinterfaces = " UserEmailConfigurationInterface ";
    logUtil = null;
    commonStrings = null;
    userEmailEventsConfigurationInterface = null;

    function initFields_UserEmailConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.userEmailEventsConfigurationInterface = null;
    }
    

    function jinit_UserEmailConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailConfiguration();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface_1(::UserEmailEventsConfiguration().jinit_UserEmailEventsConfiguration_0());
        return this;
    }
    

    function jinit_UserEmailConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailConfiguration();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface_1(::UserEmailEventsConfiguration().jinit_UserEmailEventsConfiguration_1(hashMap));
        return this;
    }
    

    function getUserEmailEventsConfigurationInterface_0() {
        return this.userEmailEventsConfigurationInterface;
    }
    

    function setUserEmailEventsConfigurationInterface_1(userEmailEventsConfigurationInterface) {
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
    }
}


