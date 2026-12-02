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
// package org.allbinary.logic.io

::AbFileOutputStream <- class(::FileOutputStream) {
    static jclassname = "AbFileOutputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_AbFileOutputStream() {
    }
    

    function createFromAbFile_1(file) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_2(file.getPath_0(), false);
    }
    

    function createFromAbFileAppend_2(file, append) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_2(file.getPath_0(), append);
    }
    

    function createFromFilePath_1(name) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_2(name, false);
    }
    

    function createFromFilePathAppend_2(name, append) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_2(name, append);
    }
    

    function jinit_AbFileOutputStream_2(name, append) {
        ::FileOutputStream.jinit_FileOutputStream_2.call(this, name, append);
        this.initFields_AbFileOutputStream();
        return this;
    }
}


