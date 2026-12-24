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
// package org.allbinary.logic.java.exception

//ActualPlatform
::ExceptionUtil <- class(::JObject) {
    static jclassname = "ExceptionUtil";
    static jpackage = "org.allbinary.logic.java.exception";
    static jinterfaces = " ";
    static jclinitstate = [0, "ExceptionUtil"];
    NONE = null;

    function initFields_ExceptionUtil() {
        this.NONE = "No Stack Trace";
    }
    function staticGet_instance() {
        if (::ExceptionUtil.jclinitstate[0] != 3) {
            ::jclinit(::ExceptionUtil);
            if (!("ExceptionUtil.instance" in ::jstatic)) {
                ::jstatic["ExceptionUtil.instance"] <- null;
                ::jstatic["ExceptionUtil.instance"] <- ::ExceptionUtil().jinit_ExceptionUtil_0();
            }
        }
        return ::jstatic["ExceptionUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ExceptionUtil.jclinitstate[0] != 3) ::jclinit(::ExceptionUtil);
        ::jstatic["ExceptionUtil.instance"] <- value;
        return value;
    };
    function staticGet_PRETEND_EXCEPTION() {
        if (::ExceptionUtil.jclinitstate[0] != 3) {
            ::jclinit(::ExceptionUtil);
            if (!("ExceptionUtil.PRETEND_EXCEPTION" in ::jstatic)) {
                ::jstatic["ExceptionUtil.PRETEND_EXCEPTION"] <- null;
                ::jstatic["ExceptionUtil.PRETEND_EXCEPTION"] <- ::Exception().jinit_Exception_1("Not Really An Exception");
            }
        }
        return ::jstatic["ExceptionUtil.PRETEND_EXCEPTION"];
    }
    function staticSet_PRETEND_EXCEPTION(value) {
        if (::ExceptionUtil.jclinitstate[0] != 3) ::jclinit(::ExceptionUtil);
        ::jstatic["ExceptionUtil.PRETEND_EXCEPTION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ExceptionUtil, ["instance", "PRETEND_EXCEPTION"]);
    }
    

    function getInstance_0() {
        return ::ExceptionUtil.staticGet_instance();
    }
    

    function jinit_ExceptionUtil_0() {
        if (::ExceptionUtil.jclinitstate[0] != 3) ::jclinit(::ExceptionUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ExceptionUtil();
        return this;
    }
    

    function getStackTrace_1(e) {
        if ((e != null)) {
            local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local printStream = ::PrintStream().jinit_PrintStream_1(byteArrayOutputStream);
            e.printStackTrace_1(printStream);
            local output = ::jcall(byteArrayOutputStream, "toString_0");
            return ::jnewstring(output);
        }
        return this.NONE;
    }
}


