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

::AbDataInputStream <- class(::DataInputStream) {
    static jclassname = "AbDataInputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_AbDataInputStream() {
    }
    

    function jinit_AbDataInputStream_1(out) {
        ::DataInputStream.jinit_DataInputStream_1.call(this, out);
        this.initFields_AbDataInputStream();
        return this;
    }
}


