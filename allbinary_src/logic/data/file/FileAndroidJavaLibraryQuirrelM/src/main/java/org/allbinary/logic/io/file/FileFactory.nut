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
    context = null;

    function initFields_FileFactory() {
        ;
    }
    function staticGet_SINGLETON() {
        if (::FileFactory.jclinitstate[0] != 3) {
            ::jclinit(::FileFactory);
            if (!("FileFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["FileFactory.SINGLETON"] <- null;
                ::jstatic["FileFactory.SINGLETON"] <- ::FileFactory().jinit_FileFactory_1(::ResourceUtil.getInstance_0().getContext_0());
            }
        }
        return ::jstatic["FileFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::FileFactory.jclinitstate[0] != 3) ::jclinit(::FileFactory);
        ::jstatic["FileFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileFactory, ["SINGLETON"]);
    }
    

    function jinit_FileFactory_1(context) {
        if (::FileFactory.jclinitstate[0] != 3) ::jclinit(::FileFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileFactory();
        this.context = context;
        return this;
    }
    

    function getInstance_0() {
        return ::FileFactory.staticGet_SINGLETON();
    }
    

    function isFile_1(path) {
        try {
            this.context.openFileInput_1(path);
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "FileNotFoundException")) {
                local e = jcaught0;
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getContext_0() {
        return this.context;
    }
    

    function getFile_1(filePath) {
        return ::AbFile.createAbFileFromRawPath_1(filePath);
    }
    

    function getInstance_2(file, childFilePath) {
        return ::AbFile.createAbFileWithChild_2(file, childFilePath);
    }
}


