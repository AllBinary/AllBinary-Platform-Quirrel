/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::SimpleFileUtil <- class(::JObject) {
    static jclassname = "SimpleFileUtil";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "SimpleFileUtil"];
    logUtil = null;
    NULL_WRITER = null;
    NULL_READER = null;
    commonStrings = null;
    nullUtil = null;
    streamUtil = null;

    function initFields_SimpleFileUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.NULL_WRITER = ::SimpleFileUtil.nullWriter_0();
        this.NULL_READER = ::SimpleFileUtil.nullReader_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.streamUtil = ::StreamUtil.getInstance_0();
    }

    function jinit_SimpleFileUtil_0() {
        if (::SimpleFileUtil.jclinitstate[0] != 3) ::jclinit(::SimpleFileUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimpleFileUtil();
        return this;
    }
    function staticGet_instance() {
        if (::SimpleFileUtil.jclinitstate[0] != 3) {
            ::jclinit(::SimpleFileUtil);
            if (!("SimpleFileUtil.instance" in ::jstatic)) {
                ::jstatic["SimpleFileUtil.instance"] <- null;
                ::jstatic["SimpleFileUtil.instance"] <- ::SimpleFileUtil().jinit_SimpleFileUtil_0();
            }
        }
        return ::jstatic["SimpleFileUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::SimpleFileUtil.jclinitstate[0] != 3) ::jclinit(::SimpleFileUtil);
        ::jstatic["SimpleFileUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SimpleFileUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SimpleFileUtil.staticGet_instance();
    }
    

    function nullOutputStream_0() {
        if (::SimpleFileUtil.jclinitstate[0] != 3) ::jclinit(::SimpleFileUtil);
        return ::NullOutputStream.staticGet_NULL_OUTPUT_STREAM();
    }
    

    function nullWriter_0() {
        if (::SimpleFileUtil.jclinitstate[0] != 3) ::jclinit(::SimpleFileUtil);
        return ::NullWriter.staticGet_NULL_WRITER();
    }
    

    function nullReader_0() {
        if (::SimpleFileUtil.jclinitstate[0] != 3) ::jclinit(::SimpleFileUtil);
        return ::NullReader.staticGet_NULL_READER();
    }
    

    function loadFileAsList_3(inputStream, max, byteArray1) {
        return this.loadFileAsListReturnLine_4(inputStream, max, byteArray1, 0);
    }
    

    function loadFileAsListReturnLine_4(inputStream, max, byteArray1, includeReturnLine) {
        local stringList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        if ((inputStream == null)) {
            return stringList;
        }
        local byteArray = this.nullUtil.NULL_BYTE_ARRAY;
        try {
            local outputStream2 = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_1(max);
            byteArray = this.streamUtil.getByteArray_3(inputStream, outputStream2, byteArray1);
            this.streamUtil.close_1(inputStream);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.streamUtil.close_1(inputStream);
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            } else {
                throw jcaught0;
            }
        }
        if ((byteArray == null)) {
            return stringList;
        }
        local size = byteArray.len();
        local index = 0;
        local startIndex = 0;
        local returnLine = 0;
        while ((index < size)) {
            startIndex = index;
            while (((index < ::jint(size - 1)) && (byteArray[index] != ::jbyte('\n')))) {
                index += (index != 2147483647 ? 1 : -4294967295);
            }
            if ((includeReturnLine == 0)) {
                if (((index > 0) && (byteArray[::jint(index - 1)] == ::jbyte('\r')))) {
                    returnLine = 1;
                } else {
                    returnLine = 0;
                }
            }
            local s = ::jnewstring(byteArray, startIndex, (::jint(::jint(::jint(index + includeReturnLine) - returnLine) - startIndex)));
            stringList.add_1(s);
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return stringList;
    }
    

    function createStringFromArrayOfStrings_1(stringArray) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local size = stringArray.len();
        for (local index = 0; (index < size); index++) {
            stringMaker.append_1(stringArray[index]);
        }
        return ::jcall(stringMaker, "toString_0");
    }
}


