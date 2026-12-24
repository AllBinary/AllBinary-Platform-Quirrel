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
// package org.allbinary.logic.io

::FileStreamFactory <- class(::JObject) {
    static jclassname = "FileStreamFactory";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileStreamFactory"];
    context = null;

    function initFields_FileStreamFactory() {
        ;
    }
    function staticGet_SINGLETON() {
        if (::FileStreamFactory.jclinitstate[0] != 3) {
            ::jclinit(::FileStreamFactory);
            if (!("FileStreamFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["FileStreamFactory.SINGLETON"] <- null;
                ::jstatic["FileStreamFactory.SINGLETON"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["FileStreamFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::FileStreamFactory.jclinitstate[0] != 3) ::jclinit(::FileStreamFactory);
        ::jstatic["FileStreamFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileStreamFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        if (::FileStreamFactory.jclinitstate[0] != 3) ::jclinit(::FileStreamFactory);
        if ((::FileStreamFactory.staticGet_SINGLETON() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::FileStreamFactory.staticSet_SINGLETON(::FileStreamFactory().jinit_FileStreamFactory_1(::ResourceUtil.getInstance_0().getContext_0()));
        }
        return ::FileStreamFactory.staticGet_SINGLETON();
    }
    

    function jinit_FileStreamFactory_1(context) {
        if (::FileStreamFactory.jclinitstate[0] != 3) ::jclinit(::FileStreamFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileStreamFactory();
        this.context = context;
        return this;
    }
    

    function getFileInputStreamInstance_2(path, fileName) {
        return ::AbFileInputStream().jinit_AbFileInputStream_1(this.getContext_0().openFileInput_1(fileName));
    }
    

    function getFileOutputStreamInstance_2(path, fileName) {
        local context = this.getContext_0();
        context.deleteFile_1(fileName);
        return ::AbFileOutputStream().jinit_AbFileOutputStream_1(context.openFileOutput_2(fileName, 0));
    }
    

    function delete_2(path, fileName) {
        this.getContext_0().deleteFile_1(fileName);
    }
    

    function getContext_0() {
        return this.context;
    }
}


