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
    logger = null;
    logFormatUtil = null;

    function initFields_LogUtil() {
        this.logger = ::Logger.getLogger_1(::jcall("org.allbinary.logic.communication.log.LogUtil", "getName_0"));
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
    

    function putFS_3(specialMessage, className, functionName) {
        this.putS_4(specialMessage, className, functionName, ::NullUtil.getInstance_0().NULL_OBJECT);
    }
    

    function put_4(specialMessage, anyType, functionName, exception) {
        try {
            local className = ::CommonStrings.getInstance_0().EMPTY;
            local clazz = ::jgetclass(anyType);
            if ((::jcall(clazz, "getName_0") != null)) {
                className = ::jcall(clazz, "getName_0");
            }
            local message = this.logFormatUtil.getS_3(className, functionName, specialMessage);
            if ((exception != null)) {
                this.logger.log_3(::Level.staticGet_SEVERE(), message, exception);
            } else {
                this.logger.log_2(::Level.staticGet_INFO(), message);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function putS_4(specialMessage, className, functionName, exception) {
        try {
            local message = this.logFormatUtil.getS_3(className, functionName, specialMessage);
            if ((exception != null)) {
                this.logger.log_3(::Level.staticGet_SEVERE(), message, exception);
            } else {
                this.logger.log_2(::Level.staticGet_INFO(), message);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            } else {
                throw jcaught1;
            }
        }
    }
}


