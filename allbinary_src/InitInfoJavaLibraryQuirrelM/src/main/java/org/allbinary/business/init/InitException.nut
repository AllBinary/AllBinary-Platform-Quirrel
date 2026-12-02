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
// package org.allbinary.business.init

::InitException <- class(::Exception) {
    static jclassname = "InitException";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";

    function initFields_InitException() {
    }
    

    function jinit_InitException_0() {
        ::Exception.jinit_Exception_0.call(this);
        this.initFields_InitException();
        return this;
    }
    

    function jinit_InitException_1(msg) {
        ::Exception.jinit_Exception_1.call(this, msg);
        this.initFields_InitException();
        return this;
    }
}


