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
// package org.allbinary.logic.system.security.licensing

::SetLicenseInitInfo <- class(::JObject) {
    static jclassname = "SetLicenseInitInfo";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "SetLicenseInitInfo"];
    vector = null;

    function initFields_SetLicenseInitInfo() {
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_stdinput() {
        if (::SetLicenseInitInfo.jclinitstate[0] != 3) {
            ::jclinit(::SetLicenseInitInfo);
            if (!("SetLicenseInitInfo.stdinput" in ::jstatic)) {
                ::jstatic["SetLicenseInitInfo.stdinput"] <- null;
                ::jstatic["SetLicenseInitInfo.stdinput"] <- ::BufferedReader().jinit_BufferedReader_1(::InputStreamReader().jinit_InputStreamReader_1(::System.staticGet_in()));
            }
        }
        return ::jstatic["SetLicenseInitInfo.stdinput"];
    }
    function staticSet_stdinput(value) {
        if (::SetLicenseInitInfo.jclinitstate[0] != 3) ::jclinit(::SetLicenseInitInfo);
        ::jstatic["SetLicenseInitInfo.stdinput"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SetLicenseInitInfo, ["stdinput"]);
    }
    

    function jinit_SetLicenseInitInfo_1(options) {
        if (::SetLicenseInitInfo.jclinitstate[0] != 3) ::jclinit(::SetLicenseInitInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SetLicenseInitInfo();
        ::LicenseInitInfoUtil.getInstance_0().setFilePath_1((::PrintLicenseInitInfo.staticGet_PATH() + ::PATH_GLOBALS.getInstance_0().INIT_PATH));
        for (local index = 1; (index < options.len()); index++) {
            this.vector.add_1(options[index]);
        }
        return this;
    }
    

    function getLicenseInitInfo_0() {
        local licenseInitInfoUtil = ::LicenseInitInfoUtil.getInstance_0();
        if (::FileFactory.getInstance_0().isFile_1(licenseInitInfoUtil.INITFILENAME)) {
            return licenseInitInfoUtil.read_0();
        } else {
            return ::LicenseInitInfo().jinit_LicenseInitInfo_0();
        }
    }
    

    function createNewLicenseInitInfo_1(licenceServerVector) {
        try {
            if ((licenceServerVector == null)) {
                throw ::Exception().jinit_Exception_1("null BasicArrayList Passed - Just Make Empty if you want");
            }
            local licenseInitInfo = this.getLicenseInitInfo_0();
            ::System.staticGet_out().println_1("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php");
            licenseInitInfo.clearServers_0();
            local file = ::File().jinit_File_1((::PrintLicenseInitInfo.staticGet_PATH() + "licenseservers.txt"));
            local reader = ::FileReader().jinit_FileReader_1(file);
            local lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(reader);
            while (lineNumberReader.ready_0()) {
                licenseInitInfo.addServer_1(lineNumberReader.readLine_0());
            }
            ::LicenseInitInfoUtil.getInstance_0().write_1(licenseInitInfo);
            ::LicenseInitInfoUtil.getInstance_0().read_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::System.staticGet_out().print_1(("Error: " + ::jstr(e)));
            e.printStackTrace_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function main_1(args) {
        if (::SetLicenseInitInfo.jclinitstate[0] != 3) ::jclinit(::SetLicenseInitInfo);
        local initInfo = ::SetLicenseInitInfo().jinit_SetLicenseInitInfo_1(args);
        initInfo.createNewLicenseInitInfo_1(::BasicArrayListD().jinit_BasicArrayListD_0());
    }
}


