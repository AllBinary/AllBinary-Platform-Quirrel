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

::NullOutputStream <- class(::OutputStream) {
    static jclassname = "NullOutputStream";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullOutputStream"];

    function initFields_NullOutputStream() {
    }

    function jinit_NullOutputStream_0() {
        if (::NullOutputStream.jclinitstate[0] != 3) ::jclinit(::NullOutputStream);
        ::OutputStream.jinit_OutputStream_0.call(this);
        this.initFields_NullOutputStream();
        return this;
    }
    function staticGet_NULL_OUTPUT_STREAM() {
        if (::NullOutputStream.jclinitstate[0] != 3) {
            ::jclinit(::NullOutputStream);
            if (!("NullOutputStream.NULL_OUTPUT_STREAM" in ::jstatic)) {
                ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"] <- null;
                ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"] <- ::NullOutputStream().jinit_NullOutputStream_0();
            }
        }
        return ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"];
    }
    function staticSet_NULL_OUTPUT_STREAM(value) {
        if (::NullOutputStream.jclinitstate[0] != 3) ::jclinit(::NullOutputStream);
        ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullOutputStream, ["NULL_OUTPUT_STREAM"]);
    }
    

    function write_1(b) {
    }
    

    function write_3(b, off, len) {
    }
    

    function close_0() {
    }
}


