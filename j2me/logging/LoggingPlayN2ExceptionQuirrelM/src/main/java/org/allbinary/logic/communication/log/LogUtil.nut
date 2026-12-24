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
    LOG_SUCCESS = null;

    function initFields_LogUtil() {
        this.logFormatUtil = ::LogFormatUtil.getInstance_0();
        this.LOG_SUCCESS = "org.allbinary: ";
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
        if ((log == null)) {
            return;
        }
        local specialMessage = log.getSpecialMessage_0();
        local anyType = log.getObject_0();
        local functionName = log.getFunctionName_0();
        local exception = log.getThrowable_0();
        this.put_4(specialMessage, anyType, functionName, exception);
    }
    

    function putF_3(specialMessage, anyType, functionName) {
        local className = ::PreLogUtil.getClassName_1(anyType);
        if ((className == null)) {
            className = ::CommonStrings.getInstance_0().EMPTY;
        }
        local message = this.logFormatUtil.getS_3(className, functionName, specialMessage);
        local playN = ::PlayN.getInstance_0();
        playN.log_0().debug_1((this.LOG_SUCCESS + message));
    }
    

    function putFS_3(specialMessage, className, functionName) {
        local message = this.logFormatUtil.getS_3(className, functionName, specialMessage);
        local playN = ::PlayN.getInstance_0();
        playN.log_0().debug_1((this.LOG_SUCCESS + message));
    }
    

    function put_4(specialMessage, anyType, functionName, exception) {
        local className = ::PreLogUtil.getClassName_1(anyType);
        if ((className == null)) {
            className = ::CommonStrings.getInstance_0().EMPTY;
        }
        local message = this.logFormatUtil.get_4(className, functionName, specialMessage, exception);
        local playN = ::PlayN.getInstance_0();
        if ((exception != null)) {
            playN.log_0().error_2((this.LOG_SUCCESS + message), exception);
        } else {
            playN.log_0().debug_1((this.LOG_SUCCESS + message));
        }
    }
}


