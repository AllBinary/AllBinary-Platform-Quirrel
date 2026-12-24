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
// package org.allbinary.logic.io

::NullCloseable <- class(::JObject) {
    static jclassname = "NullCloseable";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " Closeable ";
    static jclinitstate = [0, "NullCloseable"];

    function initFields_NullCloseable() {
    }

    function jinit_NullCloseable_0() {
        if (::NullCloseable.jclinitstate[0] != 3) ::jclinit(::NullCloseable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullCloseable();
        return this;
    }
    function staticGet_NULL_CLOSEABLE() {
        if (::NullCloseable.jclinitstate[0] != 3) {
            ::jclinit(::NullCloseable);
            if (!("NullCloseable.NULL_CLOSEABLE" in ::jstatic)) {
                ::jstatic["NullCloseable.NULL_CLOSEABLE"] <- null;
                ::jstatic["NullCloseable.NULL_CLOSEABLE"] <- ::NullCloseable().jinit_NullCloseable_0();
            }
        }
        return ::jstatic["NullCloseable.NULL_CLOSEABLE"];
    }
    function staticSet_NULL_CLOSEABLE(value) {
        if (::NullCloseable.jclinitstate[0] != 3) ::jclinit(::NullCloseable);
        ::jstatic["NullCloseable.NULL_CLOSEABLE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullCloseable, ["NULL_CLOSEABLE"]);
    }
    

    function close_0() {
    }
}


