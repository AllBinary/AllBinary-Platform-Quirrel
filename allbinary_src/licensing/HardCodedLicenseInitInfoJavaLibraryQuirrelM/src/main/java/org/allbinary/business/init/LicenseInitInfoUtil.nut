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

::LicenseInitInfoUtil <- class(::JObject) {
    static jclassname = "LicenseInitInfoUtil";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "LicenseInitInfoUtil"];
    INITFILENAME = null;
    ABOUT = null;
    PRIVACY_POLICY = null;
    OFFICIAL_ALLBINARY_SERVICES_SERVER = null;

    function initFields_LicenseInitInfoUtil() {
        this.INITFILENAME = "licenseinitdata.dat";
        this.ABOUT = "about";
        this.PRIVACY_POLICY = "privacy_policy";
        this.OFFICIAL_ALLBINARY_SERVICES_SERVER = "https://services.allbinary.com/LicServ/serverssl.php";
    }
    function staticGet_instance() {
        if (::LicenseInitInfoUtil.jclinitstate[0] != 3) {
            ::jclinit(::LicenseInitInfoUtil);
            if (!("LicenseInitInfoUtil.instance" in ::jstatic)) {
                ::jstatic["LicenseInitInfoUtil.instance"] <- null;
                ::jstatic["LicenseInitInfoUtil.instance"] <- ::LicenseInitInfoUtil().jinit_LicenseInitInfoUtil_0();
            }
        }
        return ::jstatic["LicenseInitInfoUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LicenseInitInfoUtil.jclinitstate[0] != 3) ::jclinit(::LicenseInitInfoUtil);
        ::jstatic["LicenseInitInfoUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LicenseInitInfoUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LicenseInitInfoUtil.staticGet_instance();
    }
    

    function setFilePath_1(filePath) {
    }
    

    function jinit_LicenseInitInfoUtil_0() {
        if (::LicenseInitInfoUtil.jclinitstate[0] != 3) ::jclinit(::LicenseInitInfoUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseInitInfoUtil();
        return this;
    }
    

    function write_1(initData) {
    }
    

    function read_0() {
        return this.readAgain_1(0);
    }
    

    function readAgain_1(initializeCounter) {
        local licenseInitInfo = ::LicenseInitInfo().jinit_LicenseInitInfo_0();
        licenseInitInfo.clearServers_0();
        licenseInitInfo.addServer_1(this.OFFICIAL_ALLBINARY_SERVICES_SERVER);
        return licenseInitInfo;
    }
}


