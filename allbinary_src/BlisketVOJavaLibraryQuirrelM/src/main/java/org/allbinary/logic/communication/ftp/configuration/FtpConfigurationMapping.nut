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
// package org.allbinary.logic.communication.ftp.configuration

::FtpConfigurationMapping <- class(::JObject) {
    static jclassname = "FtpConfigurationMapping";
    static jpackage = "org.allbinary.logic.communication.ftp.configuration";
    static jinterfaces = " TableMappingInterface ";
    ftpConfigurationInterface = null;

    function initFields_FtpConfigurationMapping() {
        ;
    }
    

    function jinit_FtpConfigurationMapping_1(ftpConfigurationInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FtpConfigurationMapping();
        this.ftpConfigurationInterface = ftpConfigurationInterface;
        return this;
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(::FtpConfigurationData.staticGet_SERVER(), this.ftpConfigurationInterface.getServer_0());
        hashMap.put_2(::FtpConfigurationData.staticGet_USERNAME(), this.ftpConfigurationInterface.getUserName_0());
        hashMap.put_2(::FtpConfigurationData.staticGet_PASSWORD(), this.ftpConfigurationInterface.getPassword_0());
        hashMap.put_2(::FtpConfigurationData.staticGet_PATH(), this.ftpConfigurationInterface.getPath_0());
        return hashMap;
    }
    

    function getKey_0() {
        return ::FtpConfigurationData.staticGet_NAME();
    }
    

    function toVector_0() {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        vector.add_1(this.ftpConfigurationInterface.getServer_0());
        vector.add_1(this.ftpConfigurationInterface.getUserName_0());
        vector.add_1(this.ftpConfigurationInterface.getPassword_0());
        vector.add_1(this.ftpConfigurationInterface.getPath_0());
        return vector;
    }
}


