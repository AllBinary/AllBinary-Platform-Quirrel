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

::AbDataOutputStream <- class(::DataOutputStream) {
    static jclassname = "AbDataOutputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_AbDataOutputStream() {
    }
    

    function jinit_AbDataOutputStream_1(out) {
        ::DataOutputStream.jinit_DataOutputStream_1.call(this, out);
        this.initFields_AbDataOutputStream();
        return this;
    }
}


