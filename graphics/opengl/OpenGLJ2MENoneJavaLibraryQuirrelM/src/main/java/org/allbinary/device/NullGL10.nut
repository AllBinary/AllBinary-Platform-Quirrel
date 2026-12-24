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
// package org.allbinary.device

::NullGL10 <- class(::JObject) {
    static jclassname = "NullGL10";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " GL10 ";
    static jclinitstate = [0, "NullGL10"];

    function initFields_NullGL10() {
    }

    function jinit_NullGL10_0() {
        if (::NullGL10.jclinitstate[0] != 3) ::jclinit(::NullGL10);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullGL10();
        return this;
    }
    function staticGet_NULL_GL10() {
        if (::NullGL10.jclinitstate[0] != 3) {
            ::jclinit(::NullGL10);
            if (!("NullGL10.NULL_GL10" in ::jstatic)) {
                ::jstatic["NullGL10.NULL_GL10"] <- null;
                ::jstatic["NullGL10.NULL_GL10"] <- ::NullGL10().jinit_NullGL10_0();
            }
        }
        return ::jstatic["NullGL10.NULL_GL10"];
    }
    function staticSet_NULL_GL10(value) {
        if (::NullGL10.jclinitstate[0] != 3) ::jclinit(::NullGL10);
        ::jstatic["NullGL10.NULL_GL10"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullGL10, ["NULL_GL10"]);
    }
}


