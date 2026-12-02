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

::UserEmailEventConfigurationMapping <- class(::JObject) {
    static jclassname = "UserEmailEventConfigurationMapping";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.user.event";
    static jinterfaces = " TableMappingInterface ";
    userEmailEventConfigurationInterface = null;

    function initFields_UserEmailEventConfigurationMapping() {
        ;
    }
    

    function jinit_UserEmailEventConfigurationMapping_1(userEmailEventConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserEmailEventConfigurationMapping();
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::UserEmailEventConfigurationData.staticGet_NAME(), ::jcall(this.userEmailEventConfigurationInterface, "getName_0"));
        hashMap.put_2(::UserEmailEventConfigurationData.staticGet_LISTENER_CLASSPATH(), this.userEmailEventConfigurationInterface.getEventListenerClassPath_0());
        return hashMap;
    }
    

    function getKey_0() {
        return ::UserEmailEventConfigurationData.staticGet_NAME();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(::jcall(this.userEmailEventConfigurationInterface, "getName_0"));
        vector.add_1(this.userEmailEventConfigurationInterface.getEventListenerClassPath_0());
        return vector;
    }
}


