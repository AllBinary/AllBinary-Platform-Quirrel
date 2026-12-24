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
// package org.allbinary.logic.io.file.zip

::ZipFileUtil <- class(::JObject) {
    static jclassname = "ZipFileUtil";
    static jpackage = "org.allbinary.logic.io.file.zip";
    static jinterfaces = " ";
    static jclinitstate = [0, "ZipFileUtil"];
    logUtil = null;
    commonStrings = null;

    function initFields_ZipFileUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_ZipFileUtil_0() {
        if (::ZipFileUtil.jclinitstate[0] != 3) ::jclinit(::ZipFileUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ZipFileUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ZipFileUtil.jclinitstate[0] != 3) {
            ::jclinit(::ZipFileUtil);
            if (!("ZipFileUtil.instance" in ::jstatic)) {
                ::jstatic["ZipFileUtil.instance"] <- null;
                ::jstatic["ZipFileUtil.instance"] <- ::ZipFileUtil().jinit_ZipFileUtil_0();
            }
        }
        return ::jstatic["ZipFileUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ZipFileUtil.jclinitstate[0] != 3) ::jclinit(::ZipFileUtil);
        ::jstatic["ZipFileUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ZipFileUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ZipFileUtil.staticGet_instance();
    }
    

    function create_2(outFilename, fileBasicArrayList) {
        try {
            local zipFile = ::AbFile.createAbFile_1(outFilename);
            if (zipFile.exists_0()) {
                zipFile.delete_0();
            }
            zipFile.createNewFile_0();
            local outputStream = ::ZipOutputStream().jinit_ZipOutputStream_1(::AbFileOutputStream.createFromAbFile_1(zipFile));
            local streamUtil = ::StreamUtil.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local byteArray = ::jnewarray(16384, 0);
            local fileInputStream = null;
            local size = fileBasicArrayList.size_0();
            local current = 0;
            for (local i = 0; (i < size); i++) {
                local file = fileBasicArrayList.get_1(i);
                if (file.isDirectory_0()) {
                } else if (file.isFile_0()) {
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.appendint_1(current);
                    stringBuffer.append_1(" Creating Zip File Entry: ");
                    stringBuffer.append_1(file.getPath_0());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "create()");
                    try {
                        fileInputStream = ::AbFileInputStream.createFromAbFile_1(file);
                        outputStream.putNextEntry_1(::ZipEntry().jinit_ZipEntry_1(file.getPath_0()));
                        streamUtil.get_3(fileInputStream, outputStream, byteArray);
                        outputStream.closeEntry_0();
                        streamUtil.close_1(fileInputStream);
                    } catch (jcaught1v) {
                        local jcaught1 = ::jcatch(jcaught1v);
                        if (::jinstanceof(jcaught1, "Exception")) {
                            local e = jcaught1;
                        this.logUtil.putF_3(("Skipping File (Probably Local): " + file.getPath_0()), this, "create()");
                        } else {
                            throw jcaught1;
                        }
                    }
                }
                current += (current != 2147483647 ? 1 : -4294967295);
            }
            streamUtil.close_1(outputStream);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function unzip_3(path, zipFile, fileName) {
        local buffer = ::jnewarray(16384, 0);
        local inputStream = null;
        local jthrown2 = null;
        try {
            try {
            inputStream = ::ZipInputStream().jinit_ZipInputStream_1(::AbFileInputStream.createFromAbFile_1(zipFile));
            local zipEntry = null;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local fileUtil = ::FileUtil.getInstance_0();
            while (true) {
                let jloopTestN73660 = (((function() { local jassign = inputStream.getNextEntry_0(); zipEntry = jassign; return jassign; }).call(this)) != null);
                if (!jloopTestN73660) break;
                local entryName = ::jcall(zipEntry, "getName_0");
                if (zipEntry.isDirectory_0()) {
                } else {
                    local entryFile = ::AbFile.createAbFile_1((path + entryName));
                    stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                    stringBuffer.append_1("ZipEntry Name: ");
                    stringBuffer.append_1(entryName);
                    stringBuffer.append_1(" isFile: ");
                    stringBuffer.appendboolean_1(entryFile.isFile_0());
                    stringBuffer.append_1(" isDirectory: ");
                    stringBuffer.appendboolean_1(entryFile.isDirectory_0());
                    stringBuffer.append_1(" getParent: ");
                    stringBuffer.append_1(entryFile.getParent_0());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "unzip");
                    local dataOutputStream = ::DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(entryFile);
                    fileUtil.write_3(inputStream, dataOutputStream, buffer);
                }
                inputStream.closeEntry_0();
            }
        } catch (jcaught2) {
            throw jcaught2;
        }
        } catch (jfinally2) {
            jthrown2 = jfinally2;
        }
            ::StreamUtil.getInstance_0().close_1(inputStream);
        if (jthrown2 != null) throw jthrown2;
    }
}


