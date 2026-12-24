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

::NullReader <- class(::Reader) {
    static jclassname = "NullReader";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullReader"];

    function initFields_NullReader() {
    }

    function jinit_NullReader_0() {
        if (::NullReader.jclinitstate[0] != 3) ::jclinit(::NullReader);
        ::Reader.jinit_Reader_0.call(this);
        this.initFields_NullReader();
        return this;
    }
    function staticGet_NULL_READER() {
        if (::NullReader.jclinitstate[0] != 3) {
            ::jclinit(::NullReader);
            if (!("NullReader.NULL_READER" in ::jstatic)) {
                ::jstatic["NullReader.NULL_READER"] <- null;
                ::jstatic["NullReader.NULL_READER"] <- ::NullReader().jinit_NullReader_0();
            }
        }
        return ::jstatic["NullReader.NULL_READER"];
    }
    function staticSet_NULL_READER(value) {
        if (::NullReader.jclinitstate[0] != 3) ::jclinit(::NullReader);
        ::jstatic["NullReader.NULL_READER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullReader, ["NULL_READER"]);
    }
    

    function read_0() {
        return ::jint(-1);
    }
    

    function read_3(cbuf, off, len) {
        return ::jint(-1);
    }
    

    function ready_0() {
        return false;
    }
    

    function skip_1(n) {
        return 0;
    }
    

    function close_0() {
    }
}


