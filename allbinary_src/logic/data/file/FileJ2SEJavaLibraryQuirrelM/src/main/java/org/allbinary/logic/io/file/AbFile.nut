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

::AbFile <- class(::JObject) {
    static jclassname = "AbFile";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " AbFileInterface ";
    static jclinitstate = [0, "AbFile"];
    file = null;

    function initFields_AbFile() {
        ;
    }
    function staticGet_NULL_FILE() {
        if (::AbFile.jclinitstate[0] != 3) {
            ::jclinit(::AbFile);
            if (!("AbFile.NULL_FILE" in ::jstatic)) {
                ::jstatic["AbFile.NULL_FILE"] <- null;
                ::jstatic["AbFile.NULL_FILE"] <- ::AbFile.createAbFileFromRawPath_1(::StringUtil.getInstance_0().EMPTY_STRING);
            }
        }
        return ::jstatic["AbFile.NULL_FILE"];
    }
    function staticSet_NULL_FILE(value) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        ::jstatic["AbFile.NULL_FILE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbFile, ["NULL_FILE"]);
    }
    

    function createAbFileWithChild_2(file, childPathName) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        return ::AbFile().jinit_AbFile_1(::File().jinit_File_2(file.getFile_0(), childPathName));
    }
    

    function createAbFile_1(filePath) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        return ::AbFile().jinit_AbFile_1(::File().jinit_File_1(::AbPath().jinit_AbPath_2(filePath, ::StringUtil.getInstance_0().EMPTY_STRING).toFileSystemString_0()));
    }
    

    function createAbFilePathAndName_2(filePath, fileName) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        return ::AbFile().jinit_AbFile_1(::File().jinit_File_2(::AbPath().jinit_AbPath_2(filePath, ::StringUtil.getInstance_0().EMPTY_STRING).toFileSystemString_0(), fileName));
    }
    

    function createAbFileFromAbPath_1(abPath) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        return ::AbFile().jinit_AbFile_1(::File().jinit_File_1(abPath.toFileSystemString_0()));
    }
    

    function createAbFileFromRawPath_1(filePath) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        return ::AbFile().jinit_AbFile_1(::File().jinit_File_1(filePath));
    }
    

    function jinit_AbFile_1(file) {
        if (::AbFile.jclinitstate[0] != 3) ::jclinit(::AbFile);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbFile();
        this.file = file;
        return this;
    }
    

    function getFile_0() {
        return this.file;
    }
    

    function getName_0() {
        return ::jcall(this.file, "getName_0");
    }
    

    function getParent_0() {
        return this.file.getParent_0();
    }
    

    function getParentFile_0() {
        return this.file.getParentFile_0();
    }
    

    function getPath_0() {
        return this.file.getPath_0();
    }
    

    function isAbsolute_0() {
        return this.file.isAbsolute_0();
    }
    

    function getAbsolutePath_0() {
        return this.file.getAbsolutePath_0();
    }
    

    function getAbsoluteFile_0() {
        return this.file.getAbsoluteFile_0();
    }
    

    function getCanonicalPath_0() {
        return this.file.getCanonicalPath_0();
    }
    

    function getCanonicalFile_0() {
        return this.file.getCanonicalFile_0();
    }
    

    function toURI_0() {
        return this.file.toURI_0();
    }
    

    function canRead_0() {
        return this.file.canRead_0();
    }
    

    function canWrite_0() {
        return this.file.canWrite_0();
    }
    

    function exists_0() {
        return this.file.exists_0();
    }
    

    function isDirectory_0() {
        return this.file.isDirectory_0();
    }
    

    function isFile_0() {
        return this.file.isFile_0();
    }
    

    function isHidden_0() {
        return this.file.isHidden_0();
    }
    

    function lastModified_0() {
        return this.file.lastModified_0();
    }
    

    function length_0() {
        return ::jcall(this.file, "length_0");
    }
    

    function createNewFile_0() {
        return this.file.createNewFile_0();
    }
    

    function delete_0() {
        return this.file.delete_0();
    }
    

    function deleteOnExit_0() {
        this.file.deleteOnExit_0();
    }
    

    function list_0() {
        return this.file.list_0();
    }
    

    function listWithFilter_1(filter) {
        return this.file.list_1(filter);
    }
    

    function listFiles_0() {
        return this.file.listFiles_0();
    }
    

    function listFilesFileNameFilter_1(filter) {
        return this.file.listFiles_1(filter);
    }
    

    function listFilesFileFilter_1(filter) {
        return this.file.listFiles_1(filter);
    }
    

    function mkdir_0() {
        return this.file.mkdir_0();
    }
    

    function mkdirs_0() {
        return this.file.mkdirs_0();
    }
    

    function renameTo_1(dest) {
        return this.file.renameTo_1(dest.getFile_0());
    }
    

    function setLastModified_1(time) {
        return this.file.setLastModified_1(time);
    }
    

    function setReadOnly_0() {
        return this.file.setReadOnly_0();
    }
    

    function setWritable_2(writable, ownerOnly) {
        return this.file.setExecutable_2(writable, ownerOnly);
    }
    

    function setWritable_1(writable) {
        return this.file.setWritable_1(writable);
    }
    

    function setReadable_2(readable, ownerOnly) {
        return this.file.setReadable_2(readable, ownerOnly);
    }
    

    function setReadable_1(readable) {
        return this.file.setReadable_1(readable);
    }
    

    function setExecutable_2(executable, ownerOnly) {
        return this.file.setExecutable_2(executable, ownerOnly);
    }
    

    function setExecutable_1(executable) {
        return this.file.setExecutable_1(executable);
    }
    

    function canExecute_0() {
        return this.file.canExecute_0();
    }
    

    function getTotalSpace_0() {
        return this.file.getTotalSpace_0();
    }
    

    function getFreeSpace_0() {
        return this.file.getFreeSpace_0();
    }
    

    function getUsableSpace_0() {
        return this.file.getUsableSpace_0();
    }
    

    function compareTo_1(pathname) {
        return ::jcall(this.file, "compareTo_1", pathname);
    }
    

    function equals_1(obj) {
        return ::TsUtil.getInstance_0().equalsNotstring_2(this.file, obj);
    }
    

    function hashCode_0() {
        return ::jcall(this.file, "hashCode_0");
    }
    

    function toString_0() {
        return ::jcall(this.file, "toString_0");
    }
}


