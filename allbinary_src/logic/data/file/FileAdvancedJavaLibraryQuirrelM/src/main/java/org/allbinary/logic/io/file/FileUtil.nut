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

//data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
::FileUtil <- class(::JObject) {
    static jclassname = "FileUtil";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileUtil"];
    logUtil = null;
    directory = null;
    logConfigTypeFactory = null;
    commonStrings = null;
    streamUtil = null;
    WRITE_LABEL = null;
    DATA_LABEL = null;
    WRITE_METHOD = null;

    function initFields_FileUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.directory = ::Directory.getInstance_0();
        this.logConfigTypeFactory = ::LogConfigTypeFactory.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.streamUtil = ::StreamUtil.getInstance_0();
        this.WRITE_LABEL = "Write file: ";
        this.DATA_LABEL = " data: ";
        this.WRITE_METHOD = "write";
    }
    function staticGet_instance() {
        if (::FileUtil.jclinitstate[0] != 3) {
            ::jclinit(::FileUtil);
            if (!("FileUtil.instance" in ::jstatic)) {
                ::jstatic["FileUtil.instance"] <- null;
                ::jstatic["FileUtil.instance"] <- ::FileUtil().jinit_FileUtil_0();
            }
        }
        return ::jstatic["FileUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FileUtil.jclinitstate[0] != 3) ::jclinit(::FileUtil);
        ::jstatic["FileUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileUtil.staticGet_instance();
    }
    

    function jinit_FileUtil_0() {
        if (::FileUtil.jclinitstate[0] != 3) ::jclinit(::FileUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileUtil();
        return this;
    }
    

    // jquirrel overload: InputStream AbFile
    function write_2_jo1(inputStream, file) {
        local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(file);
        this.write_2(inputStream, dataOutputStream);
    }
    

    // jquirrel overload: InputStream AbDataOutputStream
    function write_2_jo2(inputStream, dataOutputStream) {
        local jthrown0 = null;
        try {
            try {
            dataOutputStream = ::StreamUtil.getInstance_0().get_3(inputStream, dataOutputStream, ::jnewarray(16384, 0));
            dataOutputStream.flush_0();
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            ::StreamUtil.getInstance_0().close_1(dataOutputStream);
        if (jthrown0 != null) throw jthrown0;
    }
    

    function write_3(inputStream, dataOutputStream, buffer) {
        local jthrown1 = null;
        try {
            try {
            dataOutputStream = ::StreamUtil.getInstance_0().get_3(inputStream, dataOutputStream, buffer);
            dataOutputStream.flush_0();
        } catch (jcaught1) {
            throw jcaught1;
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            ::StreamUtil.getInstance_0().close_1(dataOutputStream);
        if (jthrown1 != null) throw jthrown1;
    }
    

    // jquirrel overload: AbFileInputStream AbDataOutputStream
    function copy_2_jo1(dataInputStream, dataOutputStream) {
        local jthrown2 = null;
        try {
            try {
            dataOutputStream = ::StreamUtil.getInstance_0().get_3(dataInputStream, dataOutputStream, ::jnewarray(16384, 0));
            dataOutputStream.flush_0();
        } catch (jcaught2) {
            throw jcaught2;
        }
        } catch (jfinally2) {
            jthrown2 = jfinally2;
        }
            ::StreamUtil.getInstance_0().close_1(dataOutputStream);
            ::StreamUtil.getInstance_0().close_1(dataInputStream);
        if (jthrown2 != null) throw jthrown2;
    }
    

    function fixPath_4(file, path, realPath, cloud) {
        local beginIndex = ::jint(::jcall(file.getPath_0(), "indexOf_1", cloud) + ::jcall(cloud, "length_0"));
        local endIndex = ::jcall(file.getPath_0(), "indexOf_1", ::jcall(file, "getName_0"));
        local fixedPathString = (realPath.toFileSystemString_0() + ::jcall(file.getPath_0(), "substring_2", beginIndex, endIndex));
        local fixedPath = ::AbPath().jinit_AbPath_2(fixedPathString, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.directory.create_1(fixedPath);
        local string = fixedPath.toFileSystemString_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
            this.logUtil.putF_3(string, this, "fixPath");
        }
        local outPath = ::AbPath().jinit_AbPath_2(string, ::jcall(file, "getName_0"));
        return outPath;
    }
    

    // jquirrel overload: AbFile AbPath AbPath String
    function copyToCloud_4_jo1(file, path, realPath, cloud) {
        this.copyToCloud_6(file, path, realPath, cloud, false, false);
    }
    

    function copyToCloud_6(file, path, realPath, cloud, overwriteNewer, overwriteAll) {
        try {
            local outPath = this.fixPath_4(file, path, realPath, cloud);
            local outFile = ::AbFile.createAbFileFromAbPath_1(outPath);
            if (!this.copyPrepare_4(file, outFile, overwriteNewer, overwriteAll)) {
                return;
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Out File: ");
                    stringBuffer.append_1(outFile.getPath_0());
                    stringBuffer.append_1(" In File: ");
                    stringBuffer.append_1(file.getPath_0());
                    stringBuffer.append_1(" to cloud.");
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyToCloud");
                }
            }
            local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(outFile);
            local fileInputStream = ::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(file);
            this.copy_2(fileInputStream, dataOutputStream);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILEERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Error Copying File File: ");
                stringBuffer.append_1(::jcall(file, "toString_0"));
                stringBuffer.append_1(" to cloud.");
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyToCloud", e);
            }
            throw e;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function copyToCloud_2(file, outFile) {
        this.copyToCloud_4(file, outFile, false, false);
    }
    

    // jquirrel overload: AbFile AbFile boolean boolean
    function copyToCloud_4_jo2(file, outFile, overwriteNewer, overwriteAll) {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if (!this.copyPrepare_4(file, outFile, overwriteNewer, overwriteAll)) {
                return;
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1("Out File: ");
                    stringBuffer.append_1(outFile.getPath_0());
                    stringBuffer.append_1(" In File: ");
                    stringBuffer.append_1(file.getPath_0());
                    stringBuffer.append_1(" to cloud.");
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyToCloud");
                }
            }
            local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(outFile);
            local fileInputStream = ::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(file);
            this.copy_2(fileInputStream, dataOutputStream);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILEERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Error Copying File File: ");
                stringBuffer.append_1(::jcall(file, "toString_0"));
                stringBuffer.append_1(" to cloud.");
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyToCloud", e);
            }
            throw e;
            } else {
                throw jcaught4;
            }
        }
    }

    // Quirrel: Java overloads of copyToCloud_4 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function copyToCloud_4(jarg0, jarg1, jarg2, jarg3) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "AbFile AbPath AbPath String")) return this.copyToCloud_4_jo1(jarg0, jarg1, jarg2, jarg3);
        return this.copyToCloud_4_jo2(jarg0, jarg1, jarg2, jarg3);
    }
    

    function copyPrepare_4(fromFile, toFile, overwriteNewer, overwriteAll) {
        if (toFile.exists_0()) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if (overwriteAll) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1("Overwriting File: ");
                    stringBuffer.append_1(toFile.getPath_0());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyFile");
                }
                toFile.delete_0();
                toFile.createNewFile_0();
            } else if (((toFile.lastModified_0() < fromFile.lastModified_0()) && overwriteNewer)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1("Newer by: ");
                    stringBuffer.appendlong_1((fromFile.lastModified_0() - toFile.lastModified_0()));
                    stringBuffer.append_1("ms ");
                    stringBuffer.append_1("Copying File: ");
                    stringBuffer.append_1(toFile.getPath_0());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyFile");
                }
                toFile.delete_0();
                toFile.createNewFile_0();
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1("File Already Exists");
                    if (overwriteNewer) {
                        stringBuffer.append_1(" And Is Not Older");
                    } else {
                        stringBuffer.append_1(" And Not A In Overwrite Mode");
                    }
                    stringBuffer.append_1(::CommonLabels.getInstance_0().COLON_SEP);
                    stringBuffer.append_1(toFile.getPath_0());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyFile");
                }
                return false;
            }
        } else {
            toFile.createNewFile_0();
        }
        return true;
    }
    

    function copyFile_2(fromFile, toFile) {
        this.copyFile_4(fromFile, toFile, false, false);
    }
    

    function copyFile_4(fromFile, toFile, overwriteNewer, overwriteAll) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Copying ");
                stringBuffer.appendlong_1(::jcall(fromFile, "length_0"));
                stringBuffer.append_1(" bytes from File: ");
                stringBuffer.append_1(fromFile.getPath_0());
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(toFile.getPath_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyFile");
            }
            if (!this.copyPrepare_4(fromFile, toFile, overwriteNewer, overwriteAll)) {
                return;
            }
            local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(toFile);
            local fileInputStream = ::AbFileInputStream.createFromAbFile_1(fromFile);
            this.copy_2(fileInputStream, dataOutputStream);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILEERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Error Copying File fromFile: ");
                stringBuffer.append_1(::jcall(fromFile, "toString_0"));
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(::jcall(toFile, "toString_0"));
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyFile", e);
            }
            throw e;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function getNewDirectory_1(fromFile) {
        if (::FileUtil.jclinitstate[0] != 3) ::jclinit(::FileUtil);
        local newDirectory = fromFile.getPath_0();
        local separatorChar = ::FilePathData.getInstance_0().PATH_START;
        if (::AbIOSystem.getInstance_0().isType_1("com.vobject.appengine.java.io")) {
            separatorChar = ::AbPathData.getInstance_0().SEPARATOR;
        }
        local lastIndex = ::jcall(newDirectory, "lastIndexOf_1", separatorChar);
        if ((lastIndex >= ::jcall(newDirectory, "length_0"))) {
            newDirectory = ::jcall(newDirectory, "substring_2", 0, ::jint(::jcall(newDirectory, "length_0") - 1));
            lastIndex = ::jcall(newDirectory, "lastIndexOf_1", separatorChar);
        }
        return ::jcall(newDirectory, "substring_2", lastIndex, ::jcall(newDirectory, "length_0"));
    }
    

    function copyDirectoryPortion_6(fromDirectoryAbPath, toDirectoryAbPath, overwriteNewer, overwriteAll, current, total) {
        local file = ::AbFile.createAbFileFromAbPath_1(fromDirectoryAbPath);
        if (!file.isDirectory_0()) {
            throw ::Exception().jinit_Exception_1(("Not a directory: " + file.getPath_0()));
        }
        local fileList = this.directory.search_2(file, true);
        local size = fileList.size_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Searched: ");
        stringBuffer.append_1(file.getPath_0());
        stringBuffer.append_1(" Total: ");
        stringBuffer.appendint_1(size);
        local portion = ::jint(::jint(size / total) + 1);
        local start = ::jint(portion * current);
        local end = ::jint(start + portion);
        if ((end > size)) {
            end = size;
        }
        stringBuffer.append_1(" Section: ");
        stringBuffer.appendint_1(start);
        stringBuffer.append_1(" - ");
        stringBuffer.appendint_1(end);
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copySomeFilesToDirectory()");
        }
        local nextFile = null;
        for (local index = start; (index < end); index++) {
            nextFile = fileList.get_1(index);
            if (nextFile.isDirectory_0()) {
            } else {
                local path = ::AbPath().jinit_AbPath_2(nextFile.getPath_0(), ::StringUtil.getInstance_0().EMPTY_STRING).getPath_0();
                local beginIndex = ::jcall(fromDirectoryAbPath.getPath_0(), "length_0");
                if ((::jcall(path, "indexOf_1", ::URLGLOBALS.getWebappPath_0()) < 0)) {
                    beginIndex = ::jint(beginIndex - ::jcall(::AbPath().jinit_AbPath_2(::URLGLOBALS.getWebappPath_0(), ::StringUtil.getInstance_0().EMPTY_STRING).getPath_0(), "length_0"));
                }
                local newPath = (toDirectoryAbPath.toFileSystemString_0() + ::jcall(path, "substring_1", beginIndex));
                local toFile = ::AbFile.createAbFileFromAbPath_1(::AbPath().jinit_AbPath_2(newPath, ::StringUtil.getInstance_0().EMPTY_STRING));
                this.copyFile_4(nextFile, toFile, overwriteNewer, overwriteAll);
            }
        }
    }
    

    function copyDirectory_2(fromFile, to) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Copying Directory from: ");
                stringBuffer.append_1(fromFile.getPath_0());
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(to.getPath_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyDirectory");
            }
            local newDirectory = ::FileUtil.getNewDirectory_1(fromFile);
            local newDirectoryAbPath = ::AbPath().jinit_AbPath_2(((to.getPath_0() + ::AbPathData.getInstance_0().SEPARATOR) + newDirectory), ::StringUtil.getInstance_0().EMPTY_STRING);
            if (!this.directory.create_1(newDirectoryAbPath)) {
                throw ::Exception().jinit_Exception_1(("Failed to create directory: " + ::jstr(newDirectoryAbPath)));
            }
            local fileArray = ::FileWrapperUtil.wrapFiles_1(fromFile.listFiles_0());
            local size = fileArray.len();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Copying ");
                stringBuffer.appendint_1(size);
                stringBuffer.append_1(" files from: ");
                stringBuffer.append_1(fromFile.getPath_0());
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(to.getPath_0());
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyDirectory");
            }
            local file = null;
            for (local index = 0; (index < size); index++) {
                file = fileArray[index];
                if (file.isFile_0()) {
                    this.copyFile_2(file, ::AbFile.createAbFilePathAndName_2(::jcall(newDirectoryAbPath, "toString_0"), ::jcall(file, "getName_0")));
                } else if (file.isDirectory_0()) {
                    this.copyDirectory_2(file, ::AbFile.createAbFileFromAbPath_1(newDirectoryAbPath));
                } else {
                    throw ::Exception().jinit_Exception_1("File Copy Error");
                }
            }
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILEERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Error Copying Directory fromFile: ");
                stringBuffer.append_1(::jcall(fromFile, "toString_0"));
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(::jcall(to, "toString_0"));
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), "copyDirectory", e);
            }
            throw e;
            } else {
                throw jcaught6;
            }
        }
    }
    

    // jquirrel overload: AbPath AbPath
    function copy_2_jo2(fromAbPath, to) {
        local COPY = "copy";
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Copying AbPaths from: ");
                stringBuffer.append_1(::jcall(fromAbPath, "toString_0"));
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(::jcall(to, "toString_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), COPY);
            }
            if ((fromAbPath == null)) {
                throw ::Exception().jinit_Exception_1("Cannot Copy From A Null Location");
            }
            if ((to == null)) {
                throw ::Exception().jinit_Exception_1("Cannot Copy To A Null Location");
            }
            local fromLocationFile = ::AbFile.createAbFileFromAbPath_1(fromAbPath);
            local toLocationFile = ::AbFile.createAbFileFromAbPath_1(to);
            if (fromLocationFile.isFile_0()) {
                if (toLocationFile.isDirectory_0()) {
                    local file = ::AbFile.createAbFileWithChild_2(toLocationFile, ::jcall(fromLocationFile, "getName_0"));
                    this.copyFile_2(fromLocationFile, file);
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("Copied file=");
                        stringBuffer.append_1(::jcall(fromLocationFile, "getName_0"));
                        stringBuffer.append_1(" from: ");
                        stringBuffer.append_1(fromLocationFile.getPath_0());
                        stringBuffer.append_1(" to: ");
                        stringBuffer.append_1(toLocationFile.getPath_0());
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), COPY);
                    }
                } else {
                    this.copyFile_2(fromLocationFile, toLocationFile);
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("Copied file with new name ");
                        stringBuffer.append_1(" from: ");
                        stringBuffer.append_1(fromLocationFile.getPath_0());
                        stringBuffer.append_1(" to: ");
                        stringBuffer.append_1(toLocationFile.getPath_0());
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), COPY);
                    }
                }
            } else if ((fromLocationFile.isDirectory_0() && toLocationFile.isDirectory_0())) {
                if ((::jcall(fromAbPath.toFileSystemString_0(), "charAt_1", ::jint(::jcall(fromAbPath.toFileSystemString_0(), "length_0") - 1)) == ::File.staticGet_separatorChar())) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                        this.logUtil.putF_3("Copying subdirectories", ::FileUtil.getInstance_0(), COPY);
                    }
                    local fileArray = ::FileWrapperUtil.wrapFiles_1(fromLocationFile.listFiles_0());
                    for (local index = 0; (index < fileArray.len()); index++) {
                        local file = fileArray[index];
                        if (file.isFile_0()) {
                            local aFile = ::AbFile.createAbFileWithChild_2(toLocationFile, ::jcall(file, "getName_0"));
                            this.copyFile_2(file, aFile);
                        } else if (file.isDirectory_0()) {
                            this.copyDirectory_2(file, toLocationFile);
                        } else {
                            throw ::Exception().jinit_Exception_1("File Copy Error");
                        }
                    }
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                        this.logUtil.putF_3("Copied subdirectories", ::FileUtil.getInstance_0(), COPY);
                    }
                } else {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                        this.logUtil.putF_3("Copyinhg directory", ::FileUtil.getInstance_0(), COPY);
                    }
                    this.copyDirectory_2(fromLocationFile, toLocationFile);
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILE)) {
                        this.logUtil.putF_3("Copied directory", ::FileUtil.getInstance_0(), COPY);
                    }
                }
            }
            return true;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", this.logConfigTypeFactory.FILEERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Error Copying fromAbPath: ");
                stringBuffer.append_1(::jcall(fromAbPath, "toString_0"));
                stringBuffer.append_1(" to: ");
                stringBuffer.append_1(::jcall(to, "toString_0"));
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), ::FileUtil.getInstance_0(), COPY, e);
            }
            throw e;
            } else {
                throw jcaught7;
            }
        }
    }

    // Quirrel: Java overloads of copy_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function copy_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "AbFileInputStream AbDataOutputStream")) return this.copy_2_jo1(jarg0, jarg1);
        return this.copy_2_jo2(jarg0, jarg1);
    }
    

    function shouldSkip_2(file, skipFiles) {
        local size = skipFiles.len();
        local skipFile = null;
        for (local index = 0; (index < size); index++) {
            skipFile = skipFiles[index];
            if ((::jcall(file.getPath_0(), "compareTo_1", skipFile) == 0)) {
                return true;
            }
        }
        return false;
    }
    

    // jquirrel overload: String String
    function write_2_jo3(filePath, string) {
        local dataOutputStream = null;
        local jthrown8 = null;
        try {
            try {
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.WRITE_LABEL).append_1(filePath).append_1(this.DATA_LABEL).append_1(string), "toString_0"), this, this.WRITE_METHOD);
            local fileInputStreamFactory = ::FileStreamFactory.getInstance_0();
            local fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, filePath);
            dataOutputStream = ::AbDataOutputStream().jinit_AbDataOutputStream_1(fileOutputStream);
            dataOutputStream.write_3(::jcall(string, "getBytes_0"), 0, ::jcall(string, "length_0"));
            dataOutputStream.flush_0();
        } catch (jcaught8) {
            throw jcaught8;
        }
        } catch (jfinally8) {
            jthrown8 = jfinally8;
        }
            ::StreamUtil.getInstance_0().close_1(dataOutputStream);
        if (jthrown8 != null) throw jthrown8;
    }

    // Quirrel: Java overloads of write_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function write_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "InputStream AbFile")) return this.write_2_jo1(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "InputStream AbDataOutputStream")) return this.write_2_jo2(jarg0, jarg1);
        return this.write_2_jo3(jarg0, jarg1);
    }
    

    function loadFileAsList_3(file, max, byteArray1) {
        return ::FileUtil2.getInstance_0().loadFileAsList_3(file, max, byteArray1);
    }
}


