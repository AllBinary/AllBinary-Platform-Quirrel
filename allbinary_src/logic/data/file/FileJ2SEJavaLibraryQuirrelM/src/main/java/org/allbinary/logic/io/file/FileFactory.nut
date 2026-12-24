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

::FileFactory <- class(::JObject) {
    static jclassname = "FileFactory";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileFactory"];

    function initFields_FileFactory() {
    }

    function jinit_FileFactory_0() {
        if (::FileFactory.jclinitstate[0] != 3) ::jclinit(::FileFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileFactory();
        return this;
    }
    function staticGet_instance() {
        if (::FileFactory.jclinitstate[0] != 3) {
            ::jclinit(::FileFactory);
            if (!("FileFactory.instance" in ::jstatic)) {
                ::jstatic["FileFactory.instance"] <- null;
                ::jstatic["FileFactory.instance"] <- ::FileFactory().jinit_FileFactory_0();
            }
        }
        return ::jstatic["FileFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::FileFactory.jclinitstate[0] != 3) ::jclinit(::FileFactory);
        ::jstatic["FileFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileFactory.staticGet_instance();
    }
    

    function getInstance_1(filePath) {
        return ::AbFile.createAbFileFromRawPath_1(filePath);
    }
    

    function getInstance_2(file, childFilePath) {
        return ::AbFile.createAbFileWithChild_2(file, childFilePath);
    }
    

    function isFile_1(path) {
        local file = ::AbFile.createAbFile_1(path);
        if (file.exists_0()) {
            return true;
        } else {
            return false;
        }
    }
}


