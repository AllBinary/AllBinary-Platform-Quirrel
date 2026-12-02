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
// package org.allbinary.logic.communication.http.file.upload

::HttpFilePermissionsUtil <- class(::JObject) {
    static jclassname = "HttpFilePermissionsUtil";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " ";

    function initFields_HttpFilePermissionsUtil() {
    }

    function jinit_HttpFilePermissionsUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HttpFilePermissionsUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("HttpFilePermissionsUtil.instance" in ::jstatic)) {
            ::jstatic["HttpFilePermissionsUtil.instance"] <- null;
            ::jstatic["HttpFilePermissionsUtil.instance"] <- ::HttpFilePermissionsUtil().jinit_HttpFilePermissionsUtil_0();
        }
        return ::jstatic["HttpFilePermissionsUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["HttpFilePermissionsUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::HttpFilePermissionsUtil.staticGet_instance();
    }
    

    function create_1(path) {
        local file = ::AbFile.createAbFileFromAbPath_1(path);
        if (!file.isFile_0()) {
            file.createNewFile_0();
        }
    }
}


