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

::FileWrapperUtil <- class(::JObject) {
    static jclassname = "FileWrapperUtil";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";

    function initFields_FileWrapperUtil() {
    }

    function jinit_FileWrapperUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileWrapperUtil();
        return this;
    }
    

    function wrapFiles_1(files) {
        try {
            local abFileArray = ::jnewarray(files.len(), null);
            for (local index = ::jint(files.len() - 1); (index >= 0); index--) {
                abFileArray[index] = ::AbFile().jinit_AbFile_1(files[index]);
            }
            return abFileArray;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putSE_4("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", e);
            return ::jnewarray(0, null);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function wrapFile_1(file) {
        try {
            return ::AbFile().jinit_AbFile_1(file);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::PreLogUtil.putSE_4("Exception Wrapping File", "FileWrapperUtil", "wrapFile", e);
            return ::AbFile.staticGet_NULL_FILE();
            } else {
                throw jcaught1;
            }
        }
    }
}


