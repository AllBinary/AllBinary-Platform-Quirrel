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
    logUtil = null;
    stringUtil = null;
    INITFILENAME = null;
    ABOUT = null;
    PRIVACY_POLICY = null;
    filePath = null;

    function initFields_LicenseInitInfoUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.INITFILENAME = "licenseinitdata.dat";
        this.ABOUT = "about";
        this.PRIVACY_POLICY = "privacy_policy";
        this.filePath = this.stringUtil.EMPTY_STRING;
    }

    function jinit_LicenseInitInfoUtil_0() {
        if (::LicenseInitInfoUtil.jclinitstate[0] != 3) ::jclinit(::LicenseInitInfoUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseInitInfoUtil();
        return this;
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
        this.filePath = filePath;
    }
    

    function write_1(initData) {
        if ((this.filePath == this.stringUtil.EMPTY_STRING)) {
            this.filePath = (::URLGLOBALS.getMainPath_0() + ::PATH_GLOBALS.getInstance_0().INIT_PATH);
        }
        try {
            local tsUtil = ::TsUtil.getInstance_0();
            local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstance_2(this.filePath, this.INITFILENAME);
            local licenseIdCrypted = tsUtil.getByteArray_1(::WeakCrypt().jinit_WeakCrypt_1(1).encrypt_1(initData.getLicenseId_0()));
            dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(licenseIdCrypted));
            local numberOfLicenseServers = initData.getNumberOfServers_0();
            dataOutputStream.writeInt_1(numberOfLicenseServers);
            local licenseServerCrypted = null;
            for (local index = 0; (index < numberOfLicenseServers); index++) {
                licenseServerCrypted = tsUtil.getByteArray_1(::WeakCrypt().jinit_WeakCrypt_1(3).encrypt_1(initData.getServer_1(index)));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(licenseServerCrypted));
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(("Command Failed: " + this.INITFILENAME), this, "write", e);
            ::FileStreamFactory.getInstance_0().delete_2(this.filePath, this.INITFILENAME);
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function read_0() {
        return this.readAgain_1(0);
    }
    

    function readAgain_1(initializeCounter) {
        local METHOD_NAME = "readAgain";
        if ((this.filePath == this.stringUtil.EMPTY_STRING)) {
            this.filePath = (::URLGLOBALS.getMainPath_0() + ::PATH_GLOBALS.getInstance_0().INIT_PATH);
        }
        try {
            this.logUtil.putF_3(("LicenseInitInfo File: " + this.INITFILENAME), this, METHOD_NAME);
            local fileStreamFactory = ::FileStreamFactory.getInstance_0();
            local iFile = fileStreamFactory.getFileInputStreamInstance_2(this.filePath, this.INITFILENAME);
            if ((iFile != null)) {
                local iData = ::AbDataInputStream().jinit_AbDataInputStream_1(iFile);
                local initInfo = ::LicenseInitInfo().jinit_LicenseInitInfo_0();
                local decodedByteArray = ::DatabaseEncoder.decode_1(iData.readUTF_0());
                local licenseIdDecoded = ::jnewstring(decodedByteArray);
                initInfo.setLicenseId_1(::WeakCrypt().jinit_WeakCrypt_1(1).decrypt_1(licenseIdDecoded));
                local numberOfLicenseServers = iData.readInt_0();
                local NEXT_FILE = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().NEXT).append_1(" License Server From File: "), "toString_0");
                local licenseServerDecoded = null;
                for (local index = 0; (index < numberOfLicenseServers); index++) {
                    decodedByteArray = ::DatabaseEncoder.decode_1(iData.readUTF_0());
                    licenseServerDecoded = ::jnewstring(decodedByteArray);
                    initInfo.setServer_2(::WeakCrypt().jinit_WeakCrypt_1(3).decrypt_1(licenseServerDecoded), index);
                    this.logUtil.putF_3((NEXT_FILE + initInfo.getServer_1(index)), this, METHOD_NAME);
                }
                return initInfo;
            } else {
                throw ::Exception().jinit_Exception_1(("Could Not Load License InitInfo: " + this.INITFILENAME));
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            try {
                this.logUtil.put_4(("Command Failed: " + this.INITFILENAME), this, METHOD_NAME, e);
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e2 = jcaught2;
                this.logUtil.put_4(("LicenseInitInfo Read Retry: " + this.INITFILENAME), this, "readAgain()", e2);
                } else {
                    throw jcaught2;
                }
            }
            throw ::Exception().jinit_Exception_1(("LicenseInitInfo Read Error: " + this.INITFILENAME));
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getFilePath_0() {
        return this.filePath;
    }
}


