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
// package org.allbinary.business.init

::LicenseInitInfo <- class(::JObject) {
    static jclassname = "LicenseInitInfo";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    id = null;
    serverList = null;

    function initFields_LicenseInitInfo() {
        this.id = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.serverList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_LicenseInitInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseInitInfo();
        return this;
    }
    

    function getLicenseId_0() {
        return this.id;
    }
    

    function getServer_1(index) {
        return this.serverList.get_1(index);
    }
    

    function getNumberOfServers_0() {
        return this.serverList.size_0();
    }
    

    function setLicenseId_1(value) {
        this.id = value;
    }
    

    function clearServers_0() {
        this.serverList.clear_0();
    }
    

    function setServer_2(value, index) {
        this.serverList.addAt_2(index, value);
    }
    

    function addServer_1(value) {
        this.serverList.add_1(value);
    }
    

    function getServerList_0() {
        return this.serverList;
    }
    

    function setServerList_1(servers) {
        if ((::DebugFactory.getInstance_0() == ::NoDebug.getInstance_0())) {
            this.serverList = servers;
        }
    }
}


