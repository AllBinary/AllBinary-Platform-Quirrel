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

::NullWriter <- class(::Writer) {
    static jclassname = "NullWriter";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullWriter"];

    function initFields_NullWriter() {
    }

    function jinit_NullWriter_0() {
        if (::NullWriter.jclinitstate[0] != 3) ::jclinit(::NullWriter);
        ::Writer.jinit_Writer_0.call(this);
        this.initFields_NullWriter();
        return this;
    }
    function staticGet_NULL_WRITER() {
        if (::NullWriter.jclinitstate[0] != 3) {
            ::jclinit(::NullWriter);
            if (!("NullWriter.NULL_WRITER" in ::jstatic)) {
                ::jstatic["NullWriter.NULL_WRITER"] <- null;
                ::jstatic["NullWriter.NULL_WRITER"] <- ::NullWriter().jinit_NullWriter_0();
            }
        }
        return ::jstatic["NullWriter.NULL_WRITER"];
    }
    function staticSet_NULL_WRITER(value) {
        if (::NullWriter.jclinitstate[0] != 3) ::jclinit(::NullWriter);
        ::jstatic["NullWriter.NULL_WRITER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullWriter, ["NULL_WRITER"]);
    }
    

    // jquirrel overload: int
    function write_1(c) {
    }
    

    // jquirrel overload: [] int int
    function write_3(cbuf, off, len) {
    }
    

    // jquirrel overload: String
    // Quirrel: write_1 (str) left out: Java overloads with the same arity and the same body as the write_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String int int
    // Quirrel: write_3 (str, off, len) left out: Java overloads with the same arity and the same body as the write_3 above (Quirrel rejects a duplicate class member)
    

    function flush_0() {
    }
    

    function close_0() {
    }
}


