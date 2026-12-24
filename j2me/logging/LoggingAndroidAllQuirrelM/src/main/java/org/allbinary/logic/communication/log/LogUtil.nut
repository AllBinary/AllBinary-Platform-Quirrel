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
    commonSeps = null;
    logFormatUtil = null;
    LABEL = null;

    function initFields_LogUtil() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.logFormatUtil = ::LogFormatUtil.getInstance_0();
        this.LABEL = "org.allbinary";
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

    function jstaticinit() {
        ::jstaticfields(::LogUtil, ["instance"]);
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
        this.put_4(specialMessage, anyType, functionName, ::NullUtil.getInstance_0().NULL_OBJECT);
    }
    

    function putFS_3(specialMessage, string, functionName) {
        this.putS_4(specialMessage, string, functionName, ::NullUtil.getInstance_0().NULL_OBJECT);
    }
    

    function put_4(specialMessage, anyType, functionName, exception) {
        local className = this.LABEL;
        className = ::jnewstring(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::jgetclass(anyType), "getName_0")).append_1(this.commonSeps.COLON).append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", anyType))), "toString_0"));
        local message = this.logFormatUtil.get_4(className, functionName, specialMessage, exception);
        ::android.staticGet_util().Log.i_2(this.LABEL, message);
    }
    

    function putS_4(specialMessage, string, functionName, exception) {
        local className = this.LABEL;
        className = ::jnewstring(::jcall(::StringMaker().jinit_StringMaker_0().append_1(string).append_1(this.commonSeps.COLON).append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", string))), "toString_0"));
        local message = this.logFormatUtil.get_4(className, functionName, specialMessage, exception);
        ::android.staticGet_util().Log.i_2(this.LABEL, message);
    }
}


