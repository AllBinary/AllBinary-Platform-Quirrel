/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.util

::BasicArrayListS <- class(::BasicArrayList) {
    static jclassname = "BasicArrayListS";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";

    function initFields_BasicArrayListS() {
    }
    

    function jinit_BasicArrayListS_1(size) {
        ::BasicArrayList.jinit_BasicArrayList_1.call(this, ::NullUtil.getInstance_0().NULL_OBJECT_ARRAY);
        this.initFields_BasicArrayListS();
        if ((size < 0)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Init Size Exception: ").appendint_1(size), "toString_0"));
        }
        this.objectArray = ::jnewarray(size, null);
        return this;
    }
}


