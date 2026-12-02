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
// package org.allbinary.business.init.db

::DbInitInfo <- class(::DbConnectionInfo) {
    static jclassname = "DbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";
    commonStrings = null;
    directory = null;
    httpData = null;
    GET_URL = null;
    PACKAGE = null;
    initFileName = null;
    hasRead = false;

    function initFields_DbInitInfo() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.directory = ::Directory.getInstance_0();
        this.httpData = ::HttpData.getInstance_0();
        this.GET_URL = "getUrl";
        this.PACKAGE = ::FREEBLISKET_PATH_GLOBALS.getInstance_0().DBINITPATH;
        ;
        this.hasRead = false;
    }
    

    function jinit_DbInitInfo_2(initFileName, read) {
        ::DbConnectionInfo.jinit_DbConnectionInfo_0.call(this);
        this.initFields_DbInitInfo();
        this.initFileName = initFileName;
        if (read) {
            this.updateIfNeeded_0();
        } else {
            this.setHasRead_1(true);
        }
        return this;
    }
    

    function getUrl_0() {
        local url = ::DbConnectionInfo.getUrl_0.call(this);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
            ::PreLogUtil.put_3((this.httpData.URL_LABEL + url), this, this.GET_URL);
        }
        return url;
    }
    

    function write_0() {
        local PATH = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getWebappPath_0() + this.PACKAGE), ::StringUtil.getInstance_0().EMPTY_STRING);
        this.directory.create_1(PATH);
        local FILEABPATH = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getWebappPath_0() + this.PACKAGE), this.initFileName);
        try {
            local newFile = ::AbFile.createAbFileFromAbPath_1(FILEABPATH);
            newFile.createNewFile_0();
            local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(newFile);
            local jthrown1 = null;
            try {
                try {
                local cryptedJdbcDriver = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(1).encrypt_1(this.getJdbcDriver_0()), "getBytes_0");
                local cryptedName = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(2).encrypt_1(this.getName_0()), "getBytes_0");
                local cryptedUserName = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(3).encrypt_1(this.getUserName_0()), "getBytes_0");
                local cryptedPassword = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(4).encrypt_1(this.getPassword_0()), "getBytes_0");
                local cryptedSchema = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(5).encrypt_1(this.getSchema_0()), "getBytes_0");
                local cryptedServer = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(6).encrypt_1(this.getServer_0()), "getBytes_0");
                local cryptedPort = ::jcall(::WeakCrypt().jinit_WeakCrypt_1(7).encrypt_1(this.getPort_0()), "getBytes_0");
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedJdbcDriver));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedName));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedUserName));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedPassword));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedSchema));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedServer));
                dataOutputStream.writeUTF_1(::DatabaseEncoder.encode_1(cryptedPort));
                this.hasRead = false;
            } catch (jcaught1) {
                throw jcaught1;
            }
            } catch (jfinally1) {
                jthrown1 = jfinally1;
            }
                ::StreamUtil.getInstance_0().close_1(dataOutputStream);
            if (jthrown1 != null) throw jthrown1;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4(("Failed Write: " + ::jcall(FILEABPATH, "toString_0")), this, "write", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function load_0() {
        local FILEABPATH = ::AbPath().jinit_AbPath_2((::URLGLOBALS.getWebappPath_0() + this.PACKAGE), this.initFileName);
        try {
            local file = ::AbFile.createAbFileFromAbPath_1(FILEABPATH);
            if (file.isFile_0()) {
                local iFile = ::AbFileInputStream.createFromAbFile_1(file);
                local iData = ::AbDataInputStream().jinit_AbDataInputStream_1(iFile);
                local jthrown3 = null;
                try {
                    try {
                    local decryptedJdbcDriver = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    local decryptedName = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    local decryptedUserName = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    local decryptedPassword = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    local decryptedSchema = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    local decryptedServer = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    local decryptedPort = ::jnewstring(::DatabaseEncoder.decode_1(iData.readUTF_0()));
                    this.setJdbcDriver_1(::WeakCrypt().jinit_WeakCrypt_1(1).decrypt_1(decryptedJdbcDriver));
                    this.setName_1(::WeakCrypt().jinit_WeakCrypt_1(2).decrypt_1(decryptedName));
                    this.setUserName_1(::WeakCrypt().jinit_WeakCrypt_1(3).decrypt_1(decryptedUserName));
                    this.setPassword_1(::WeakCrypt().jinit_WeakCrypt_1(4).decrypt_1(decryptedPassword));
                    this.setSchema_1(::WeakCrypt().jinit_WeakCrypt_1(5).decrypt_1(decryptedSchema));
                    this.setServer_1(::WeakCrypt().jinit_WeakCrypt_1(6).decrypt_1(decryptedServer));
                    this.setPort_1(::WeakCrypt().jinit_WeakCrypt_1(7).decrypt_1(decryptedPort));
                    local stringUtil = ::StringUtil.getInstance_0();
                } catch (jcaught3) {
                    throw jcaught3;
                }
                } catch (jfinally3) {
                    jthrown3 = jfinally3;
                }
                    ::StreamUtil.getInstance_0().close_1(iData);
                if (jthrown3 != null) throw jthrown3;
            } else {
                this.hasRead = false;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    ::PreLogUtil.put_3(("Not a File - Failed Loading: " + ::jcall(FILEABPATH, "toString_0")), this, this.commonStrings.LOAD);
                }
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4(("Failed Loading: " + ::jcall(FILEABPATH, "toString_0")), this, this.commonStrings.LOAD, e);
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function setHasRead_1(value) {
        this.hasRead = value;
    }
    

    function updateIfNeeded_0() {
        try {
            if (!this.hasRead) {
                this.hasRead = true;
                this.load_0();
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, "updateIfNeeded", e);
            }
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getName_0() {
        this.updateIfNeeded_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
            ::PreLogUtil.put_3(("Name: " + ::DbConnectionInfo.getName_0.call(this)), this, "getName");
        }
        return ::DbConnectionInfo.getName_0.call(this);
    }
    

    function getUserName_0() {
        this.updateIfNeeded_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
            ::PreLogUtil.put_3(("Name: " + ::jstr(::DbConnectionInfo.getUserName_0.call(this))), this, "getUserName");
        }
        return ::DbConnectionInfo.getUserName_0.call(this);
    }
    

    function getPassword_0() {
        this.updateIfNeeded_0();
        return ::DbConnectionInfo.getPassword_0.call(this);
    }
    

    function getSchema_0() {
        this.updateIfNeeded_0();
        return ::DbConnectionInfo.getSchema_0.call(this);
    }
    

    function getServer_0() {
        this.updateIfNeeded_0();
        return ::DbConnectionInfo.getServer_0.call(this);
    }
    

    function getPort_0() {
        this.updateIfNeeded_0();
        return ::DbConnectionInfo.getPort_0.call(this);
    }
}


