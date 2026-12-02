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

::AbFileInputStream <- class(::FileInputStream) {
    static jclassname = "AbFileInputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_AbFileInputStream() {
    }
    

    function jinit_AbFileInputStream_1(name) {
        ::FileInputStream.jinit_FileInputStream_1.call(this, name);
        this.initFields_AbFileInputStream();
        return this;
    }
    

    function createFromAbFile_1(file) {
        return ::AbFileInputStream().jinit_AbFileInputStream_1(::AbFileNativeUtil.get_1(file).getPath_0());
    }
    

    function createFromFile_1(file) {
        return ::AbFileInputStream().jinit_AbFileInputStream_1(file.getPath_0());
    }
}


