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
// package org.allbinary.logic.io.file

::FilePathData <- class(::JObject) {
    static jclassname = "FilePathData";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FilePathData"];
    SEPARATORCHAR = 0;
    PATH_START = null;

    function initFields_FilePathData() {
        this.SEPARATORCHAR = ::File.staticGet_separatorChar();
        this.PATH_START = ::File.staticGet_separator();
    }
    function staticGet_instance() {
        if (::FilePathData.jclinitstate[0] != 3) {
            ::jclinit(::FilePathData);
            if (!("FilePathData.instance" in ::jstatic)) {
                ::jstatic["FilePathData.instance"] <- null;
                ::jstatic["FilePathData.instance"] <- ::FilePathData().jinit_FilePathData_0();
            }
        }
        return ::jstatic["FilePathData.instance"];
    }
    function staticSet_instance(value) {
        if (::FilePathData.jclinitstate[0] != 3) ::jclinit(::FilePathData);
        ::jstatic["FilePathData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FilePathData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FilePathData.staticGet_instance();
    }
    

    function jinit_FilePathData_0() {
        if (::FilePathData.jclinitstate[0] != 3) ::jclinit(::FilePathData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FilePathData();
        if ((::File.staticGet_separatorChar() == '\\')) {
            this.PATH_START = (::File.staticGet_separator() + ::File.staticGet_separator());
        }
        return this;
    }
}


