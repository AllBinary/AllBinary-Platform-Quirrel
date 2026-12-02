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
// package org.allbinary.logic.io.file

//Used to correct user input for paths
::FilePathUtil <- class(::JObject) {
    static jclassname = "FilePathUtil";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";

    function initFields_FilePathUtil() {
    }
    

    function jinit_FilePathUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FilePathUtil();
        return this;
    }
    

    function adjust_1(path) {
        local abPathData = ::AbPathData.getInstance_0();
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        local filePathData = ::FilePathData.getInstance_0();
        if (::jcall(stringValidationUtil, "isEmpty_1", path)) {
            return filePathData.PATH_START;
        }
        path = ::jcall(path, "replace_2", abPathData.SEPARATORCHAR, filePathData.SEPARATORCHAR);
        return path;
    }
}


