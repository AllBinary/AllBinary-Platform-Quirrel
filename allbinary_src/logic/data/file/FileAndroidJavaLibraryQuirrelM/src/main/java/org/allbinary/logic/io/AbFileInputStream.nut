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

::AbFileInputStream <- class(::InputStream) {
    static jclassname = "AbFileInputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    fileInputStream = null;

    function initFields_AbFileInputStream() {
        ;
    }
    

    function jinit_AbFileInputStream_1(fileInputStream) {
        ::InputStream.jinit_InputStream_0.call(this);
        this.initFields_AbFileInputStream();
        this.fileInputStream = fileInputStream;
        return this;
    }
    

    function mark_1(readlimit) {
        this.fileInputStream.mark_1(readlimit);
    }
    

    function markSupported_0() {
        return this.fileInputStream.markSupported_0();
    }
    

    function reset_0() {
        this.fileInputStream.reset_0();
    }
    

    function available_0() {
        return this.fileInputStream.available_0();
    }
    

    function close_0() {
        this.fileInputStream.close_0();
    }
    

    function getChannel_0() {
        return this.fileInputStream.getChannel_0();
    }
    

    function read_0() {
        return this.fileInputStream.read_0();
    }
    

    function read_1(b) {
        return this.fileInputStream.read_1(b);
    }
    

    function read_3(buffer, offset, count) {
        return this.fileInputStream.read_3(buffer, offset, count);
    }
    

    function skip_1(n) {
        return this.fileInputStream.skip_1(n);
    }
}


