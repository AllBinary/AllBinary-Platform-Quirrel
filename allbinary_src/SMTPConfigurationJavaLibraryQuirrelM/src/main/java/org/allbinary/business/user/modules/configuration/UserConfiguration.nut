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

::UserConfiguration <- class(::JObject) {
    static jclassname = "UserConfiguration";
    static jpackage = "org.allbinary.business.user.modules.configuration";
    static jinterfaces = " UserConfigurationInterface ";
    userEmailConfigurationInterface = null;
    timeCreated = null;
    timeLastModified = null;

    function initFields_UserConfiguration() {
        ;
        ;
        ;
    }
    

    function jinit_UserConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfiguration();
        this.userEmailConfigurationInterface = ::UserEmailConfiguration().jinit_UserEmailConfiguration_0();
        this.timeCreated = ::TimeCreated().jinit_TimeCreated_1(0);
        this.timeLastModified = ::TimeLastModified().jinit_TimeLastModified_1(0);
        return this;
    }
    

    function jinit_UserConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserConfiguration();
        this.userEmailConfigurationInterface = ::UserEmailConfiguration().jinit_UserEmailConfiguration_1(hashMap);
        this.timeCreated = ::TimeCreated().jinit_TimeCreated_1(hashMap.get_1(::EntryData.getInstance_0().TIMECREATED));
        this.timeLastModified = ::TimeLastModified().jinit_TimeLastModified_1(hashMap.get_1(::EntryData.getInstance_0().LASTMODIFIED));
        return this;
    }
    

    function getUserEmailConfigurationInterface_0() {
        return this.userEmailConfigurationInterface;
    }
    

    function setUserEmailConfigurationInterface_1(userEmailConfigurationInterface) {
        this.userEmailConfigurationInterface = userEmailConfigurationInterface;
    }
    

    function getTimeCreated_0() {
        return this.timeCreated;
    }
    

    function getTimeLastModified_0() {
        return this.timeLastModified;
    }
    

    function setTimeCreated_1(timeCreated) {
        this.timeCreated = timeCreated;
    }
    

    function setTimeLastModified_1(timeLastModified) {
        this.timeLastModified = timeLastModified;
    }
}


