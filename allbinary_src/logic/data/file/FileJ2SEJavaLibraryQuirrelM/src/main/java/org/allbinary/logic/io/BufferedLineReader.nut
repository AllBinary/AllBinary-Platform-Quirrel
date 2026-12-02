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

::BufferedLineReader <- class(::JObject) {
    static jclassname = "BufferedLineReader";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    tmpIn = null;

    function initFields_BufferedLineReader() {
        ;
    }
    

    function jinit_BufferedLineReader_1(file) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedLineReader();
        this.tmpIn = ::BufferedReader().jinit_BufferedReader_1(::FileReader().jinit_FileReader_1(::AbFileNativeUtil.get_1(file)));
        return this;
    }
    

    function readUpToLines_1(readAheadIndex) {
    }
    

    function readLine_0() {
        return this.tmpIn.readLine_0();
    }
    

    function ready_0() {
        return this.tmpIn.ready_0();
    }
    

    function getSize_0() {
        return 0;
    }
    

    function getCurrent_0() {
        return 0;
    }
}


