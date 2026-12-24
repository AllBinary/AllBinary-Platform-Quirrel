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

::InstallerInfo <- class(::JObject) {
    static jclassname = "InstallerInfo";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "InstallerInfo"];
    logUtil = null;

    function initFields_InstallerInfo() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::InstallerInfo.jclinitstate[0] != 3) {
            ::jclinit(::InstallerInfo);
            if (!("InstallerInfo.instance" in ::jstatic)) {
                ::jstatic["InstallerInfo.instance"] <- null;
                ::jstatic["InstallerInfo.instance"] <- ::InstallerInfo().jinit_InstallerInfo_0();
            }
        }
        return ::jstatic["InstallerInfo.instance"];
    }
    function staticSet_instance(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::jstatic["InstallerInfo.instance"] <- value;
        return value;
    };
    function staticGet_INITFILENAME() {
        if (!("InstallerInfo.INITFILENAME" in ::jstatic)) ::jstatic["InstallerInfo.INITFILENAME"] <- "installerdata.dat";
        return ::jstatic["InstallerInfo.INITFILENAME"];
    }
    function staticSet_INITFILENAME(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::jstatic["InstallerInfo.INITFILENAME"] <- value;
        return value;
    };
    function staticGet_PACKAGE() {
        if (::InstallerInfo.jclinitstate[0] != 3) {
            ::jclinit(::InstallerInfo);
            if (!("InstallerInfo.PACKAGE" in ::jstatic)) {
                ::jstatic["InstallerInfo.PACKAGE"] <- null;
                ::jstatic["InstallerInfo.PACKAGE"] <- ::PATH_GLOBALS.getInstance_0().INIT_PATH;
            }
        }
        return ::jstatic["InstallerInfo.PACKAGE"];
    }
    function staticSet_PACKAGE(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::jstatic["InstallerInfo.PACKAGE"] <- value;
        return value;
    };
    function staticGet_userName() {
        if (::InstallerInfo.jclinitstate[0] != 3) {
            ::jclinit(::InstallerInfo);
            if (!("InstallerInfo.userName" in ::jstatic)) {
                ::jstatic["InstallerInfo.userName"] <- null;
                ::jstatic["InstallerInfo.userName"] <- ::StringUtil.getInstance_0().EMPTY_STRING;
            }
        }
        return ::jstatic["InstallerInfo.userName"];
    }
    function staticSet_userName(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::jstatic["InstallerInfo.userName"] <- value;
        return value;
    };
    function staticGet_password() {
        if (::InstallerInfo.jclinitstate[0] != 3) {
            ::jclinit(::InstallerInfo);
            if (!("InstallerInfo.password" in ::jstatic)) {
                ::jstatic["InstallerInfo.password"] <- null;
                ::jstatic["InstallerInfo.password"] <- ::StringUtil.getInstance_0().EMPTY_STRING;
            }
        }
        return ::jstatic["InstallerInfo.password"];
    }
    function staticSet_password(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::jstatic["InstallerInfo.password"] <- value;
        return value;
    };
    function staticGet_hasRead() {
        if (::InstallerInfo.jclinitstate[0] != 3) {
            ::jclinit(::InstallerInfo);
            if (!("InstallerInfo.hasRead" in ::jstatic)) {
                ::jstatic["InstallerInfo.hasRead"] <- false;
                ::jstatic["InstallerInfo.hasRead"] <- false;
            }
        }
        return ::jstatic["InstallerInfo.hasRead"];
    }
    function staticSet_hasRead(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::jstatic["InstallerInfo.hasRead"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InstallerInfo, ["instance", "INITFILENAME", "PACKAGE", "userName", "password", "hasRead"]);
    }
    

    function jinit_InstallerInfo_0() {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InstallerInfo();
        return this;
    }
    

    function write_0() {
        local FILEABPATH = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::InstallerInfo.staticGet_PACKAGE()), ::InstallerInfo.staticGet_INITFILENAME());
        try {
            local newFile = ::AbFile.createAbFileFromAbPath_1(FILEABPATH);
            newFile.createNewFile_0();
            local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(newFile);
            local cryptedUserName = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(1).encrypt_1(this.getUserName_0()), "getBytes_0");
            local cryptedPassword = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(2).encrypt_1(this.getPassword_0()), "getBytes_0");
            dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedUserName));
            dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedPassword));
            ::InstallerInfo.staticSet_hasRead(false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                this.logUtil.putF_3("Failed", this, "write");
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function read_0() {
        local FILEABPATH = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getMainPath_0() + ::InstallerInfo.staticGet_PACKAGE()), ::InstallerInfo.staticGet_INITFILENAME());
        try {
            local file = ::AbFile.createAbFileFromAbPath_1(FILEABPATH);
            if (file.isFile_0()) {
                local iFile = ::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(file);
                local iData = ::AbDataInputStream().jinit_AbDataInputStream_1(iFile);
                local decryptedUserName = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                local decryptedPassword = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                this.setUserName_1(::WeakCrypt().jinit_WeakCrypt_1(1).decrypt_1(decryptedUserName));
                this.setPassword_1(::WeakCrypt().jinit_WeakCrypt_1(2).decrypt_1(decryptedPassword));
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    this.logUtil.putF_3(("Not a File - Failed Loading: " + ::jcall(FILEABPATH, "toString_0")), this, "read");
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                this.logUtil.putF_3("Failed", this, "read");
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function setHasRead_1(value) {
        if (::InstallerInfo.jclinitstate[0] != 3) ::jclinit(::InstallerInfo);
        ::InstallerInfo.staticSet_hasRead(value);
    }
    

    function setUserName_1(userName) {
        ::InstallerInfo.staticSet_userName(userName);
    }
    

    function setPassword_1(password) {
        ::InstallerInfo.staticSet_password(password);
    }
    

    function updateIfNeeded_0() {
        if (!::InstallerInfo.staticGet_hasRead()) {
            ::InstallerInfo.staticSet_hasRead(true);
            this.read_0();
            if (((::InstallerInfo.staticGet_userName() == null) || (::InstallerInfo.staticGet_password() == null))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    this.logUtil.putF_3("Failed", this, "updateIfNeeded");
                }
            }
        }
    }
    

    function getUserName_0() {
        this.updateIfNeeded_0();
        return ::InstallerInfo.staticGet_userName();
    }
    

    function getPassword_0() {
        this.updateIfNeeded_0();
        return ::InstallerInfo.staticGet_password();
    }
    

    function isValid_2(userName, password) {
        this.updateIfNeeded_0();
        if (((((::InstallerInfo.staticGet_userName() != null) && (::jcall(::InstallerInfo.staticGet_userName(), "compareTo_1", userName) == 0)) && (::InstallerInfo.staticGet_password() != null)) && (::jcall(::InstallerInfo.staticGet_password(), "compareTo_1", password) == 0))) {
            return true;
        }
        return false;
    }
}


