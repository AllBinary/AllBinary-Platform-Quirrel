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
// package org.allbinary.logic.io.path

//Used to correct user input for paths
::PathUtil <- class(::JObject) {
    static jclassname = "PathUtil";
    static jpackage = "org.allbinary.logic.io.path";
    static jinterfaces = " ";
    static jclinitstate = [0, "PathUtil"];
    abPathData = null;
    filePathData = null;

    function initFields_PathUtil() {
        this.abPathData = ::AbPathData.getInstance_0();
        this.filePathData = ::FilePathData.getInstance_0();
    }
    function staticGet_instance() {
        if (::PathUtil.jclinitstate[0] != 3) {
            ::jclinit(::PathUtil);
            if (!("PathUtil.instance" in ::jstatic)) {
                ::jstatic["PathUtil.instance"] <- null;
                ::jstatic["PathUtil.instance"] <- ::PathUtil().jinit_PathUtil_0();
            }
        }
        return ::jstatic["PathUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PathUtil.jclinitstate[0] != 3) ::jclinit(::PathUtil);
        ::jstatic["PathUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PathUtil.staticGet_instance();
    }
    

    function jinit_PathUtil_0() {
        if (::PathUtil.jclinitstate[0] != 3) ::jclinit(::PathUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathUtil();
        return this;
    }
    

    function getExtensionWithAbFilePath_1(abFilePath) {
        return this.abPathData.getExtension_1(::jcall(abFilePath, "toString_0"));
    }
    

    function getExtensionWithAbPath_1(abPath) {
        return this.abPathData.getExtension_1(::jcall(abPath, "toString_0"));
    }
    

    function getWithoutExtensionWithAbFilePath_1(abFilePath) {
        return this.getWithoutExtension_1(::jcall(abFilePath, "toString_0"));
    }
    

    function getWithoutExtensionWithAbPath_1(abPath) {
        return this.getWithoutExtension_1(::jcall(abPath, "toString_0"));
    }
    

    function getWithoutExtension_1(filePath) {
        local indexOfFileExtensionDelmiter = this.abPathData.getExtensionIndex_1(filePath);
        local pathWithoutExtension = filePath;
        if ((indexOfFileExtensionDelmiter >= 0)) {
            pathWithoutExtension = ::jcall(filePath, "substring_2", 0, indexOfFileExtensionDelmiter);
        }
        return pathWithoutExtension;
    }
    

    function isValid_1(path) {
        if (this.isValidStart_1(path)) {
            if (this.isValidEnd_1(path)) {
                return true;
            }
        }
        return false;
    }
    

    function isValidStart_1(path) {
        if (((::jcall(path, "charAt_1", 0) == this.abPathData.SEPARATORCHAR) || (::jcall(path, "charAt_1", 0) == '.'))) {
            return true;
        } else {
            return false;
        }
    }
    

    function isValidEnd_1(path) {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", path)) {
            return false;
        }
        if ((::jcall(path, "charAt_1", ::jint(::jcall(path, "length_0") - 1)) == this.abPathData.SEPARATORCHAR)) {
            return true;
        } else {
            return false;
        }
    }
    

    function adjustStart_1(path) {
        if (!this.isValidStart_1(path)) {
            path = (this.abPathData.SEPARATOR + path);
        }
        return path;
    }
    

    function adjustEnd_1(path) {
        if (!this.isValidEnd_1(path)) {
            path = (path + this.abPathData.SEPARATOR);
        }
        return path;
    }
    

    function adjust_1(path) {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", path)) {
            return this.abPathData.SEPARATOR;
        }
        if ((::jcall(path, "indexOf_1", "\\") >= 0)) {
            path = ::jcall(path, "replace_2", '\\', this.abPathData.SEPARATORCHAR);
        }
        return path;
    }
    

    function removeNameFromPath_1(path) {
        local endIndex = ::jcall(path, "lastIndexOf_1", this.abPathData.SEPARATOR);
        if ((endIndex < 0)) {
            endIndex = ::jcall(path, "lastIndexOf_1", this.filePathData.SEPARATORCHAR);
        }
        if ((endIndex < 0)) {
            return ::AbPath.createAbPath_0();
        }
        if ((::jcall(path, "length_0") == ::jint(endIndex + 1))) {
            return this.removeNameFromPath_1(::jcall(path, "substring_2", 0, ::jint(endIndex - 1)));
        } else {
            local pathWithoutName = ::jcall(path, "substring_2", 0, endIndex);
            return ::AbPath().jinit_AbPath_2(pathWithoutName, ::StringUtil.getInstance_0().EMPTY_STRING);
        }
    }
}


