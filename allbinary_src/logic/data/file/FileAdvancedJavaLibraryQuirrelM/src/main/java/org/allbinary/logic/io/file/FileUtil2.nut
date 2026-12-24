/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::FileUtil2 <- class(::JObject) {
    static jclassname = "FileUtil2";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileUtil2"];
    logUtil = null;
    commonStrings = null;
    streamUtil = null;

    function initFields_FileUtil2() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.streamUtil = ::StreamUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::FileUtil2.jclinitstate[0] != 3) {
            ::jclinit(::FileUtil2);
            if (!("FileUtil2.instance" in ::jstatic)) {
                ::jstatic["FileUtil2.instance"] <- null;
                ::jstatic["FileUtil2.instance"] <- ::FileUtil2().jinit_FileUtil2_0();
            }
        }
        return ::jstatic["FileUtil2.instance"];
    }
    function staticSet_instance(value) {
        if (::FileUtil2.jclinitstate[0] != 3) ::jclinit(::FileUtil2);
        ::jstatic["FileUtil2.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileUtil2, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileUtil2.staticGet_instance();
    }
    

    function jinit_FileUtil2_0() {
        if (::FileUtil2.jclinitstate[0] != 3) ::jclinit(::FileUtil2);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileUtil2();
        return this;
    }
    

    function loadFileAsList_3(file, max, byteArray1) {
        local inputStream = null;
        try {
            inputStream = ::AbFileInputStream.createFromAbFile_1(file);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
            } else {
                throw jcaught0;
            }
        }
        return ::SimpleFileUtil.getInstance_0().loadFileAsList_3(inputStream, max, byteArray1);
    }
}


