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
// package org.allbinary.init

::Init <- class(::JObject) {
    static jclassname = "Init";
    static jpackage = "org.allbinary.init";
    static jinterfaces = " InitInterface ";
    commonStrings = null;

    function initFields_Init() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_Init_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Init();
        return this;
    }
    

    function init_0() {
    }
}


