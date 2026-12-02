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

::AbFileLocalInputStream <- class(::AbFileInputStream) {
    static jclassname = "AbFileLocalInputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_AbFileLocalInputStream() {
    }
    

    function jinit_AbFileLocalInputStream_1(file) {
        ::AbFileInputStream.jinit_AbFileInputStream_1.call(this, ::AbFileNativeUtil.get_1(file).getPath_0());
        this.initFields_AbFileLocalInputStream();
        return this;
    }
}


