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

    function initFields_NullOutputStream() {
    }

    function jinit_NullOutputStream_0() {
        ::OutputStream.jinit_OutputStream_0.call(this);
        this.initFields_NullOutputStream();
        return this;
    }
    function staticGet_NULL_OUTPUT_STREAM() {
        if (!("NullOutputStream.NULL_OUTPUT_STREAM" in ::jstatic)) {
            ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"] <- null;
            ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"] <- ::NullOutputStream().jinit_NullOutputStream_0();
        }
        return ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"];
    }
    function staticSet_NULL_OUTPUT_STREAM(value) {
        ::jstatic["NullOutputStream.NULL_OUTPUT_STREAM"] <- value;
        return value;
    };
    

    function write_1(b) {
    }
    

    function write_3(b, off, len) {
    }
    

    function close_0() {
    }
}


