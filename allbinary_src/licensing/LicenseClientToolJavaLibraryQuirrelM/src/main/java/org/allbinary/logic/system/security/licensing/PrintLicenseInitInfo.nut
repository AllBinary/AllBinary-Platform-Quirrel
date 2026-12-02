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

::PrintLicenseInitInfo <- class(::JObject) {
    static jclassname = "PrintLicenseInitInfo";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";

    function initFields_PrintLicenseInitInfo() {
    }
    function staticGet_PATH() {
        if (!("PrintLicenseInitInfo.PATH" in ::jstatic)) {
            ::jstatic["PrintLicenseInitInfo.PATH"] <- null;
            ::jstatic["PrintLicenseInitInfo.PATH"] <- "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";
        }
        return ::jstatic["PrintLicenseInitInfo.PATH"];
    }
    function staticSet_PATH(value) {
        ::jstatic["PrintLicenseInitInfo.PATH"] <- value;
        return value;
    };
    

    function jinit_PrintLicenseInitInfo_1(options) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PrintLicenseInitInfo();
        ::LicenseInitInfoUtil.getInstance_0().setFilePath_1((::PrintLicenseInitInfo.staticGet_PATH() + ::PATH_GLOBALS.getInstance_0().INIT_PATH));
        return this;
    }
    

    function getLicenseInitInfo_0() {
        local licenseInitInfoUtil = ::LicenseInitInfoUtil.getInstance_0();
        if (::FileFactory.getInstance_0().isFile_1(licenseInitInfoUtil.getFilePath_0())) {
            return licenseInitInfoUtil.read_0();
        } else {
            ::System.staticGet_out().println_1(("No Licence File at: " + licenseInitInfoUtil.getFilePath_0()));
            return ::LicenseInitInfo().jinit_LicenseInitInfo_0();
        }
    }
    

    function printInitInfo_0() {
        try {
            local licenseInitInfo = this.getLicenseInitInfo_0();
            ::System.staticGet_out().println_1(("License ID: " + licenseInitInfo.getLicenseId_0()));
            local list = licenseInitInfo.getServerList_0();
            local size = list.size_0();
            for (local index = 0; (index < size); index++) {
                ::System.staticGet_out().println_1(("Lic Serv: " + ::jstr(list.get_1(index))));
            }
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
        local initInfo = ::PrintLicenseInitInfo().jinit_PrintLicenseInitInfo_1(args);
        initInfo.printInitInfo_0();
    }
}


