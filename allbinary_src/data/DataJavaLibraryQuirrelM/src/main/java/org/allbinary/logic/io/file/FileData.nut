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

::FileData <- class(::JObject) {
    static jclassname = "FileData";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileData"];
    NAME = null;
    ISFILE = null;
    ISDIRECTORY = null;
    ISHIDDEN = null;
    ISABSOLUTE = null;
    ROOT_NAME = null;
    PATH = null;
    ABSOLUTE_PATH = null;
    CANONICAL_PATH = null;
    PARENT = null;
    MINLEN = 0;
    MAXLEN = 0;
    MAXIMAGEFILESIZE = 0;
    MINIMAGEFILESIZE = 0;
    MAXDOWNLOADABLEFILESIZE = 0;
    MINDOWNLOADABLEFILESIZE = 0;

    function initFields_FileData() {
        this.NAME = "FILE_NAME";
        this.ISFILE = "FILE_ISFILE";
        this.ISDIRECTORY = "FILE_ISDIRECTORY";
        this.ISHIDDEN = "FILE_ISHIDDEN";
        this.ISABSOLUTE = "FILE_ISABSOLUTE";
        this.ROOT_NAME = "FILE_ROOT_NAME";
        this.PATH = "FILE_PATH";
        this.ABSOLUTE_PATH = "FILE_ABSOLUTE_PATH";
        this.CANONICAL_PATH = "FILE_CANONICAL_PATH";
        this.PARENT = "FILE_PARENT";
        this.MINLEN = 1;
        this.MAXLEN = 120;
        this.MAXIMAGEFILESIZE = 1048576;
        this.MINIMAGEFILESIZE = 32;
        this.MAXDOWNLOADABLEFILESIZE = ::jint(1048576 * 20);
        this.MINDOWNLOADABLEFILESIZE = 1;
    }
    function staticGet_instance() {
        if (::FileData.jclinitstate[0] != 3) {
            ::jclinit(::FileData);
            if (!("FileData.instance" in ::jstatic)) {
                ::jstatic["FileData.instance"] <- null;
                ::jstatic["FileData.instance"] <- ::FileData().jinit_FileData_0();
            }
        }
        return ::jstatic["FileData.instance"];
    }
    function staticSet_instance(value) {
        if (::FileData.jclinitstate[0] != 3) ::jclinit(::FileData);
        ::jstatic["FileData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileData.staticGet_instance();
    }
    

    function jinit_FileData_0() {
        if (::FileData.jclinitstate[0] != 3) ::jclinit(::FileData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileData();
        return this;
    }
}


