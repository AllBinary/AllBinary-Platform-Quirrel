/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

//J2SEForJ2ME
::AbFileSystem <- class(::JObject) {
    static jclassname = "AbFileSystem";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbFileSystem"];
    logUtil = null;
    commonStrings = null;

    function initFields_AbFileSystem() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_AbFileSystem_0() {
        if (::AbFileSystem.jclinitstate[0] != 3) ::jclinit(::AbFileSystem);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbFileSystem();
        return this;
    }
    function staticGet_instance() {
        if (::AbFileSystem.jclinitstate[0] != 3) {
            ::jclinit(::AbFileSystem);
            if (!("AbFileSystem.instance" in ::jstatic)) {
                ::jstatic["AbFileSystem.instance"] <- null;
                ::jstatic["AbFileSystem.instance"] <- ::AbFileSystem().jinit_AbFileSystem_0();
            }
        }
        return ::jstatic["AbFileSystem.instance"];
    }
    function staticSet_instance(value) {
        if (::AbFileSystem.jclinitstate[0] != 3) ::jclinit(::AbFileSystem);
        ::jstatic["AbFileSystem.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbFileSystem, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbFileSystem.staticGet_instance();
    }
    

    function isDirectoryOrFile_1(path) {
        local file = ::File().jinit_File_1(path);
        return (file.isDirectory_0() || file.isFile_0());
    }
    

    function isDirectory_1(path) {
        return ::File().jinit_File_1(path).isDirectory_0();
    }
    

    function getFilesAsStringArrayForPath_1(currentDirPath) {
        local file = ::File().jinit_File_1(currentDirPath);
        if (file.exists_0()) {
            return file.list_0();
        } else {
            return ::StringUtil.getInstance_0().getArrayInstance_0();
        }
    }
    

    function readAsString_1(fileName) {
        local bytes = ::jnewarray(1000000, 0);
        return this.readAsString_2(fileName, bytes);
    }
    

    function readAsString_2(fileName, bytes) {
        local closeable = ::NullUtil.getInstance_0().NULL_OBJECT;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            local idFile = ::FileInputStream().jinit_FileInputStream_1(fileName);
            closeable = idFile;
            local size = idFile.read_1(bytes);
            if ((size > 0)) {
                { jret0 = ::jnewstring(bytes, 0, size); jfin0 = "r:"; throw ::jfinallyjump; }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "readAsString", e);
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            this.close_1(closeable);
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function close_1(closeable) {
        try {
            if ((closeable != null)) {
                local inputStream = (closeable);
                inputStream.close_0();
            }
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function main_1(args) {
        if (::AbFileSystem.jclinitstate[0] != 3) ::jclinit(::AbFileSystem);
        local isDirectory = ::AbFileSystem.getInstance_0().isDirectory_1("c:");
        ::System.staticGet_out().println_1(("isDirectory: " + ::jstr(isDirectory)));
    }
}


