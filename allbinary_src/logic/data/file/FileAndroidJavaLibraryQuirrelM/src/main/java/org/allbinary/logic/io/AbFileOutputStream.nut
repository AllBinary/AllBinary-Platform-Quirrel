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

::AbFileOutputStream <- class(::OutputStream) {
    static jclassname = "AbFileOutputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    fileOutputStream = null;

    function initFields_AbFileOutputStream() {
        ;
    }
    

    function createFromAbFile_1(file) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_1(::FileOutputStream().jinit_FileOutputStream_1(::AbFileNativeUtil.get_1(file)));
    }
    

    function createFromAbFileAppend_2(file, append) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_1(::FileOutputStream().jinit_FileOutputStream_1(file.getPath_0()));
    }
    

    function createFromFilePath_1(name) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_1(::FileOutputStream().jinit_FileOutputStream_1(name));
    }
    

    function createFromFilePathAppend_2(name, append) {
        return ::AbFileOutputStream().jinit_AbFileOutputStream_1(::FileOutputStream().jinit_FileOutputStream_1(name));
    }
    

    function jinit_AbFileOutputStream_1(fileOutputStream) {
        ::OutputStream.jinit_OutputStream_0.call(this);
        this.initFields_AbFileOutputStream();
        this.fileOutputStream = fileOutputStream;
        return this;
    }
    

    function close_0() {
        this.fileOutputStream.close_0();
    }
    

    function getChannel_0() {
        return this.fileOutputStream.getChannel_0();
    }
    

    // jquirrel overload: []
    function write_1(buffer) {
        this.fileOutputStream.write_1(buffer);
    }
    

    function write_3(buffer, offset, count) {
        this.fileOutputStream.write_3(buffer, offset, count);
    }
    

    // jquirrel overload: int
    // Quirrel: write_1 (b) left out: Java overloads with the same arity and the same body as the write_1 above (Quirrel rejects a duplicate class member)
}


