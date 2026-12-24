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
// package org.allbinary.logic.communication.log

//ActualPlatform
::LogUtil <- class(::JObject) {
    static jclassname = "LogUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogUtil"];
    logFormatUtil = null;

    function initFields_LogUtil() {
        this.logFormatUtil = ::LogFormatUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::LogUtil.jclinitstate[0] != 3) {
            ::jclinit(::LogUtil);
            if (!("LogUtil.instance" in ::jstatic)) {
                ::jstatic["LogUtil.instance"] <- null;
                ::jstatic["LogUtil.instance"] <- ::LogUtil().jinit_LogUtil_0();
            }
        }
        return ::jstatic["LogUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LogUtil.jclinitstate[0] != 3) ::jclinit(::LogUtil);
        ::jstatic["LogUtil.instance"] <- value;
        return value;
    };
    function staticGet_LOG_SUCCESS() {
        if (!("LogUtil.LOG_SUCCESS" in ::jstatic)) ::jstatic["LogUtil.LOG_SUCCESS"] <- "org.allbinary: ";
        return ::jstatic["LogUtil.LOG_SUCCESS"];
    }
    function staticSet_LOG_SUCCESS(value) {
        if (::LogUtil.jclinitstate[0] != 3) ::jclinit(::LogUtil);
        ::jstatic["LogUtil.LOG_SUCCESS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogUtil, ["instance", "LOG_SUCCESS"]);
    }
    

    function getInstance_0() {
        return ::LogUtil.staticGet_instance();
    }
    

    function jinit_LogUtil_0() {
        if (::LogUtil.jclinitstate[0] != 3) ::jclinit(::LogUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogUtil();
        return this;
    }
    

    function putL_1(log) {
        local specialMessage = log.getSpecialMessage_0();
        local anyType = log.getObject_0();
        local functionName = log.getFunctionName_0();
        local exception = log.getThrowable_0();
        this.put_4(specialMessage, anyType, functionName, exception);
    }
    

    function putF_3(specialMessage, anyType, functionName) {
        local className = ::CommonStrings.getInstance_0().EMPTY;
        if ((::jcall(::jgetclass(anyType), "getName_0") != null)) {
            className = ::jnewstring(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::jgetclass(anyType), "getName_0")).append_1(::CommonSeps.getInstance_0().COLON).append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", anyType))), "toString_0"));
        }
        local message = this.logFormatUtil.getS_3(className, functionName, specialMessage);
        ::System.staticGet_out().print_1(::LogUtil.staticGet_LOG_SUCCESS());
        ::System.staticGet_out().println_1(message);
    }
    

    function putFS_3(specialMessage, className, functionName) {
        className = ::jnewstring(::jcall(::StringMaker().jinit_StringMaker_0().append_1(className).append_1(::CommonSeps.getInstance_0().COLON).append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this.anyType))), "toString_0"));
        local message = this.logFormatUtil.getS_3(className, functionName, specialMessage);
        ::System.staticGet_out().print_1(::LogUtil.staticGet_LOG_SUCCESS());
        ::System.staticGet_out().println_1(message);
    }
    

    function put_4(specialMessage, anyType, functionName, exception) {
        local className = ::CommonStrings.getInstance_0().EMPTY;
        if ((::jcall(::jgetclass(anyType), "getName_0") != null)) {
            className = ::jnewstring(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::jgetclass(anyType), "getName_0")).append_1(::CommonSeps.getInstance_0().COLON).append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", anyType))), "toString_0"));
        }
        local message = this.logFormatUtil.get_4(className, functionName, specialMessage, exception);
        ::System.staticGet_out().print_1(::LogUtil.staticGet_LOG_SUCCESS());
        ::System.staticGet_out().println_1(message);
    }
}


