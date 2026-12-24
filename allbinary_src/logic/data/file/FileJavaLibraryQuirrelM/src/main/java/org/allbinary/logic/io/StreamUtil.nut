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

::StreamUtil <- class(::JObject) {
    static jclassname = "StreamUtil";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "StreamUtil"];
    logUtil = null;

    function initFields_StreamUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::StreamUtil.jclinitstate[0] != 3) {
            ::jclinit(::StreamUtil);
            if (!("StreamUtil.instance" in ::jstatic)) {
                ::jstatic["StreamUtil.instance"] <- null;
                ::jstatic["StreamUtil.instance"] <- ::StreamUtil().jinit_StreamUtil_0();
            }
        }
        return ::jstatic["StreamUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::StreamUtil.jclinitstate[0] != 3) ::jclinit(::StreamUtil);
        ::jstatic["StreamUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StreamUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StreamUtil.staticGet_instance();
    }
    

    function jinit_StreamUtil_0() {
        if (::StreamUtil.jclinitstate[0] != 3) ::jclinit(::StreamUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StreamUtil();
        return this;
    }
    

    function get_3(inputStream, outputStream, buffer) {
        local len = 0;
        while (true) {
            len = inputStream.read_3(buffer, 0, buffer.len());
            if ((len != ::jint(-1))) {
            } else {
                break;
            }
            outputStream.write_3(buffer, 0, len);
        }
        return outputStream;
    }
    

    function getByteArray_3(inputStream, outputStream2, byteArray) {
        local outputStream = outputStream2;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            this.get_3(inputStream, outputStream, byteArray);
            { jret0 = outputStream.toByteArray_0(); jfin0 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            this.close_1(outputStream);
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
    

    function close_1(closeable) {
        try {
            if ((closeable != null)) {
                closeable.close_0();
            }
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CLOSE, e);
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
}


