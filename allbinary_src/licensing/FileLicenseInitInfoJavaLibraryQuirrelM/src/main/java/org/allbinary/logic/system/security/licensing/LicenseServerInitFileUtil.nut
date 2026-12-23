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
// package org.allbinary.logic.system.security.licensing

::LicenseServerInitFileUtil <- class(::JObject) {
    static jclassname = "LicenseServerInitFileUtil";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    NULL_OUTPUT_STREAM = null;

    function initFields_LicenseServerInitFileUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.NULL_OUTPUT_STREAM = ::SimpleFileUtil.nullOutputStream_0();
    }

    function jinit_LicenseServerInitFileUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LicenseServerInitFileUtil();
        return this;
    }
    

    function init_0() {
        try {
            local filePath = ::LicenseInitInfoUtil.getInstance_0().INITFILENAME;
            ::LicenseInitInfoUtil.getInstance_0().setFilePath_1(::StringUtil.getInstance_0().EMPTY_STRING);
            if (::FileFactory.getInstance_0().isFile_1(filePath)) {
                this.logUtil.putF_3("Using Existing License File", this, this.commonStrings.INIT);
            } else {
                this.write_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function write_0() {
        local fileOutputStream = this.NULL_OUTPUT_STREAM;
        local jthrown1 = null;
        try {
            try {
            local resourceUtil = ::ResourceUtil.getInstance_0();
            local filePath = ::LicenseInitInfoUtil.getInstance_0().INITFILENAME;
            local inputStream = ::jcall(resourceUtil, "getResourceAsStream_1", filePath);
            this.logUtil.putF_3("Writing Default License File", this, this.commonStrings.INIT);
            local fileStreamFactory = ::FileStreamFactory.getInstance_0();
            fileOutputStream = fileStreamFactory.getFileOutputStreamInstance_2(::StringUtil.getInstance_0().EMPTY_STRING, filePath);
            local b = 0;
            local index = 0;
            while (true) {
                b = inputStream.read_0();
                if ((b == ::jint(-1))) {
                    break;
                }
                fileOutputStream.write_1(b);
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            this.logUtil.putF_3(("Wrote Bytes: " + ::jstr(index)), this, this.commonStrings.INIT);
            fileOutputStream.flush_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            jthrown1 = jfinally1;
        }
            ::StreamUtil.getInstance_0().close_1(fileOutputStream);
        if (jthrown1 != null) throw jthrown1;
    }
}


