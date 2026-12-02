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
// package org.allbinary.logic.communication.smtp.configuration.server

::EmailServerConfigurationMapping <- class(::JObject) {
    static jclassname = "EmailServerConfigurationMapping";
    static jpackage = "org.allbinary.logic.communication.smtp.configuration.server";
    static jinterfaces = " TableMappingInterface ";
    emailServerConfigurationInterface = null;

    function initFields_EmailServerConfigurationMapping() {
        ;
    }
    

    function jinit_EmailServerConfigurationMapping_1(emailServerConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailServerConfigurationMapping();
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::EmailServerConfigurationData.staticGet_SERVER(), this.emailServerConfigurationInterface.getSmtpServer_0());
        hashMap.put_2(::EmailServerConfigurationData.staticGet_ACCOUNT(), this.emailServerConfigurationInterface.getAccountName_0());
        hashMap.put_2(::EmailServerConfigurationData.staticGet_PASSWORD(), this.emailServerConfigurationInterface.getPassword_0());
        return hashMap;
    }
    

    function getKey_0() {
        return ::EmailServerConfigurationData.staticGet_NAME();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.emailServerConfigurationInterface.getSmtpServer_0());
        return vector;
    }
}


