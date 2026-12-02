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
// package org.allbinary.logic.util.cache

::BaseBasicArrayListCache <- class(::JObject) {
    static jclassname = "BaseBasicArrayListCache";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    list = null;

    function initFields_BaseBasicArrayListCache() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_BaseBasicArrayListCache_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseBasicArrayListCache();
        return this;
    }
    

    function log_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("S: ");
        stringBuffer.appendint_1(this.list.size_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


