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

::HttpFilePermissions <- class(::JObject) {
    static jclassname = "HttpFilePermissions";
    static jpackage = "org.allbinary.logic.communication.http.file.upload";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    file = null;
    userRoles = null;

    function initFields_HttpFilePermissions() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.userRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_HttpFilePermissions_1(fullPath) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HttpFilePermissions();
        this.file = ::AbFile.createAbFileFromAbPath_1(::AbPath().jinit_AbPath_2(fullPath.toFileSystemString_0(), ::FileUploadData.getInstance_0().FILE));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
            this.logUtil.putF_3(("Loading Privileges: " + fullPath.toFileSystemString_0()), this, this.commonStrings.CONSTRUCTOR);
        }
        if (this.isFile_0()) {
            this.userRoles.add_1(::BasicUserRoleFactory.getInstance_0().ADMINISTRATOR);
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
            this.logUtil.putF_3(("User Roles: " + ::jstr(this.userRoles)), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function isFile_0() {
        return this.file.isFile_0();
    }
    

    function getUserRoles_0() {
        return this.userRoles;
    }
}


