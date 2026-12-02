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

::UserEmailEventsConfigurationMapping <- class(::JObject) {
    static jclassname = "UserEmailEventsConfigurationMapping";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " TableMappingInterface ";
    userEmailEventsConfigurationInterface = null;

    function initFields_UserEmailEventsConfigurationMapping() {
        ;
    }
    

    function jinit_UserEmailEventsConfigurationMapping_1(userEmailEventsConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventsConfigurationMapping();
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        return hashMap;
    }
    

    function getKey_0() {
        return ::UserEmailEventsConfigurationData.staticGet_NAME();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return vector;
    }
}


