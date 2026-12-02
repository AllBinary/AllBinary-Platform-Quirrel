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

::LicenseClientAndServerTest <- class(::JObject) {
    static jclassname = "LicenseClientAndServerTest";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    logUtil = null;
    vector = null;

    function initFields_LicenseClientAndServerTest() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_LicenseClientAndServerTest_1(options) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseClientAndServerTest();
        ::LicenseInitInfoUtil.getInstance_0().setFilePath_1((::PrintLicenseInitInfo.staticGet_PATH() + ::PATH_GLOBALS.getInstance_0().INIT_PATH));
        for (local index = 1; (index < options.len()); index++) {
            this.vector.add_1(options[index]);
        }
        if ((options.len() < 2)) {
            local file = ::File().jinit_File_1((::PrintLicenseInitInfo.staticGet_PATH() + "testlicenseservers.txt"));
            local reader = ::FileReader().jinit_FileReader_1(file);
            local lineNumberReader = ::LineNumberReader().jinit_LineNumberReader_1(reader);
            while (lineNumberReader.ready_0()) {
                this.vector.add_1(lineNumberReader.readLine_0());
            }
        }
        return this;
    }
    

    function test_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        try {
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local TESTING = "Testing with new licence:<br/>";
            local PROCESSING = "Processing: <br/>";
            local END = "<br/>End<br/>";
            local RESULT = "Test Result: ";
            local size = this.vector.size_0();
            for (local index = 0; (index < size); index++) {
                stringBuffer.append_1(TESTING);
                local serverName = this.vector.get_1(index);
                try {
                    local licenseInitInfo = ::LicenseInitInfo().jinit_LicenseInitInfo_0();
                    licenseInitInfo.addServer_1(serverName);
                    ::LicenseInitInfoUtil.getInstance_0().write_1(licenseInitInfo);
                    local abeClientInformation = ::AbeClientInformationInterfaceFactory.getInstance_0();
                    local xmlRpcAbeLicenseClient = ::XmlRpcAbeLicenseRetrievalClient().jinit_XmlRpcAbeLicenseRetrievalClient_1(abeClientInformation);
                    local abeLicenseInterface = xmlRpcAbeLicenseClient.get_1(null);
                    if ((abeLicenseInterface != null)) {
                        stringBuffer.append_1(PROCESSING);
                        stringBuffer.append_1(::jcall(abeLicenseInterface, "toString_0"));
                    }
                    stringBuffer.append_1(END);
                    this.logUtil.putF_3((RESULT + ::jcall(stringBuffer, "toString_0")), this, "test");
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                } catch (jcaught1v) {
                    local jcaught1 = ::jcatch(jcaught1v);
                    if (::jinstanceof(jcaught1, "Exception")) {
                        local e = jcaught1;
                    list.add_1(serverName);
                    this.logUtil.put_4(("Test Error: " + ::jcall(stringBuffer, "toString_0")), this, "test", e);
                    } else {
                        throw jcaught1;
                    }
                }
            }
            this.logUtil.putF_3(((("Total Servers Failed: " + ::jstr(list.size_0())) + " Failed Servers: ") + ::jcall(list, "toString_0")), this, "test");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(("Test Error: " + ::jcall(stringBuffer, "toString_0")), this, "test", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function main_1(args) {
        try {
            local licensingTest = ::LicenseClientAndServerTest().jinit_LicenseClientAndServerTest_1(args);
            licensingTest.test_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.put_4(::CommonStrings.getInstance_0().EXCEPTION, "main()", "main()", e);
            } else {
                throw jcaught2;
            }
        }
    }
}


