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
// package org.allbinary.logic.communication.log.config

::LoggingInitInfo <- class(::JObject) {
    static jclassname = "LoggingInitInfo";
    static jpackage = "org.allbinary.logic.communication.log.config";
    static jinterfaces = " ";
    static jclinitstate = [0, "LoggingInitInfo"];

    function initFields_LoggingInitInfo() {
    }
    function staticGet_INITFILENAME() {
        if (!("LoggingInitInfo.INITFILENAME" in ::jstatic)) ::jstatic["LoggingInitInfo.INITFILENAME"] <- "logConfig.xml";
        return ::jstatic["LoggingInitInfo.INITFILENAME"];
    }
    function staticSet_INITFILENAME(value) {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::jstatic["LoggingInitInfo.INITFILENAME"] <- value;
        return value;
    };
    function staticGet_PACKAGE() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) {
            ::jclinit(::LoggingInitInfo);
            if (!("LoggingInitInfo.PACKAGE" in ::jstatic)) {
                ::jstatic["LoggingInitInfo.PACKAGE"] <- null;
                ::jstatic["LoggingInitInfo.PACKAGE"] <- ::PATH_GLOBALS.getInstance_0().INIT_PATH;
            }
        }
        return ::jstatic["LoggingInitInfo.PACKAGE"];
    }
    function staticSet_PACKAGE(value) {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::jstatic["LoggingInitInfo.PACKAGE"] <- value;
        return value;
    };
    function staticGet_logConfigInfoList() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) {
            ::jclinit(::LoggingInitInfo);
            if (!("LoggingInitInfo.logConfigInfoList" in ::jstatic)) {
                ::jstatic["LoggingInitInfo.logConfigInfoList"] <- null;
                ::jstatic["LoggingInitInfo.logConfigInfoList"] <- null;
            }
        }
        return ::jstatic["LoggingInitInfo.logConfigInfoList"];
    }
    function staticSet_logConfigInfoList(value) {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::jstatic["LoggingInitInfo.logConfigInfoList"] <- value;
        return value;
    };
    function staticGet_hasRead() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) {
            ::jclinit(::LoggingInitInfo);
            if (!("LoggingInitInfo.hasRead" in ::jstatic)) {
                ::jstatic["LoggingInitInfo.hasRead"] <- false;
                ::jstatic["LoggingInitInfo.hasRead"] <- false;
            }
        }
        return ::jstatic["LoggingInitInfo.hasRead"];
    }
    function staticSet_hasRead(value) {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::jstatic["LoggingInitInfo.hasRead"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LoggingInitInfo, ["INITFILENAME", "PACKAGE", "logConfigInfoList", "hasRead"]);
    }
    

    function jinit_LoggingInitInfo_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LoggingInitInfo();
        return this;
    }
    

    function getDoc_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        local path = (::URLGLOBALS.getWebappPath_0() + ::LoggingInitInfo.staticGet_PACKAGE());
        local FILEABPATH = ::AbPath().jinit_AbPath_2(path, ::LoggingInitInfo.staticGet_INITFILENAME());
        local file = ::AbFile.createAbFileFromAbPath_1(FILEABPATH);
        local document = ::DomDocumentHelper.create_1(::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(file));
        return document;
    }
    

    function write_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        try {
            ::LoggingInitInfo.staticSet_hasRead(false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function read_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        try {
            local document = ::LoggingInitInfo.getDoc_0();
            local logConfigsNodeList = document.getElementsByTagName_1(::LogConfigsData.getInstance_0().NAME);
            local logConfigsNode = logConfigsNodeList.item_1(0);
            local logConfigNodeVector = ::DomSearchHelper.getAllNodes_2(::LogConfigData.getInstance_0().NAME, logConfigsNode.getChildNodes_0());
            ::LoggingInitInfo.staticSet_logConfigInfoList(::BasicArrayListD().jinit_BasicArrayListD_0());
            local size = logConfigNodeVector.size_0();
            for (local i = 0; (i < size); i++) {
                local node = logConfigNodeVector.get_1(i);
                local logConfigInfo = ::LogConfig().jinit_LogConfig_1(node);
                ::LoggingInitInfo.staticGet_logConfigInfoList().add_1(logConfigInfo);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function setHasRead_1(value) {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::LoggingInitInfo.staticSet_hasRead(value);
    }
    

    function updateIfNeeded_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        if (!::LoggingInitInfo.staticGet_hasRead()) {
            ::LoggingInitInfo.read_0();
            ::LoggingInitInfo.staticSet_hasRead(true);
            if ((::LoggingInitInfo.staticGet_logConfigInfoList() == null)) {
                throw ::Exception().jinit_Exception_1("Read Failed");
            }
        }
    }
    

    function isValid_0() {
        try {
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function set_1(logConfigInfoVector) {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::LoggingInitInfo.staticSet_logConfigInfoList(logConfigInfoVector);
    }
    

    function get_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::LoggingInitInfo.updateIfNeeded_0();
        return ::LoggingInitInfo.staticGet_logConfigInfoList();
    }
    

    function getTypeNameList_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::LoggingInitInfo.updateIfNeeded_0();
        local allLogTypeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = ::LoggingInitInfo.staticGet_logConfigInfoList().size_0();
        for (local index = 0; (index < size); index++) {
            local logConfigInfo = ::LoggingInitInfo.staticGet_logConfigInfoList().objectArray[index];
            local logTypeVector = logConfigInfo.getTypeVector_0();
            if (logConfigInfo.isEnabled_0()) {
                allLogTypeVector.addAllList_1(logTypeVector);
            }
        }
        return allLogTypeVector;
    }
    

    function getTypeList_0() {
        if (::LoggingInitInfo.jclinitstate[0] != 3) ::jclinit(::LoggingInitInfo);
        ::LoggingInitInfo.updateIfNeeded_0();
        local allLogTypeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = ::LoggingInitInfo.staticGet_logConfigInfoList().size_0();
        for (local index = 0; (index < size); index++) {
            local logConfigInfo = ::LoggingInitInfo.staticGet_logConfigInfoList().objectArray[index];
            local logTypeVector = logConfigInfo.getTypeVector_0();
            if (logConfigInfo.isEnabled_0()) {
                allLogTypeVector.addAllList_1(logTypeVector);
            }
        }
        return allLogTypeVector;
    }
    

    function getNumberOfLogConfigs_0() {
        return ::LoggingInitInfo.staticGet_logConfigInfoList().size_0();
    }
    

    function toString_0() {
        try {
            local document = ::LoggingInitInfo.getDoc_0();
            return ::XmlDocumentHelper.toString_1(document);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            return "Error";
            } else {
                throw jcaught3;
            }
        }
    }
}


