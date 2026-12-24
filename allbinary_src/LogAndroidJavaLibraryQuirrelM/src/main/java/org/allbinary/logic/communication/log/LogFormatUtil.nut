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
::LogFormatUtil <- class(::JObject) {
    static jclassname = "LogFormatUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogFormatUtil"];
    timeStampUtil = null;
    commonSeps = null;
    NONE = null;
    LOG_ERROR = null;
    EMPTY = null;
    STACK_TRACE = null;
    TIME = null;
    CLASS_NAME = null;
    FUNCTION_CALL = null;
    SPECIAL_MESSAGE = null;
    stringUtil = null;
    exceptionUtil = null;
    nullUtil = null;

    function initFields_LogFormatUtil() {
        this.timeStampUtil = ::TimeStampUtil.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.NONE = "None";
        this.LOG_ERROR = "\nLog-Error: ";
        this.EMPTY = "Empty";
        this.STACK_TRACE = "\nStack Trace: ";
        this.TIME = "Time: ";
        this.CLASS_NAME = this.commonSeps.SPACE;
        this.FUNCTION_CALL = ::CommonLabels.getInstance_0().COLON_SEP;
        this.SPECIAL_MESSAGE = "> ";
        this.stringUtil = ::StringUtil.getInstance_0();
        this.exceptionUtil = ::ExceptionUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::LogFormatUtil.jclinitstate[0] != 3) {
            ::jclinit(::LogFormatUtil);
            if (!("LogFormatUtil.instance" in ::jstatic)) {
                ::jstatic["LogFormatUtil.instance"] <- null;
                ::jstatic["LogFormatUtil.instance"] <- ::LogFormatUtil().jinit_LogFormatUtil_0();
            }
        }
        return ::jstatic["LogFormatUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LogFormatUtil.jclinitstate[0] != 3) ::jclinit(::LogFormatUtil);
        ::jstatic["LogFormatUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogFormatUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LogFormatUtil.staticGet_instance();
    }
    

    function jinit_LogFormatUtil_0() {
        if (::LogFormatUtil.jclinitstate[0] != 3) ::jclinit(::LogFormatUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogFormatUtil();
        return this;
    }
    

    function get_4(className, functionName, specialMessage, exception) {
        local stringBuffer = this.getF_2(className, functionName);
        stringBuffer.append_1(this.getO_1(exception));
        stringBuffer.append_1(this.SPECIAL_MESSAGE);
        stringBuffer.append_1(specialMessage);
        stringBuffer.append_1(this.commonSeps.NEW_LINE);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getS_3(className, functionName, specialMessage) {
        local stringBuffer = this.getF_2(className, functionName);
        stringBuffer.append_1(this.SPECIAL_MESSAGE);
        stringBuffer.append_1(specialMessage);
        stringBuffer.append_1(this.commonSeps.NEW_LINE);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getF_2(className, functionName) {
        if ((functionName == null)) {
            functionName = this.NONE;
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.TIME);
        stringBuffer.append_1(this.timeStampUtil.getAsString_0());
        stringBuffer.append_1(this.CLASS_NAME);
        stringBuffer.append_1(className);
        stringBuffer.append_1(this.FUNCTION_CALL);
        stringBuffer.append_1(functionName);
        return stringBuffer;
    }
    

    function getO_1(exception) {
        if ((exception != this.nullUtil.NULL_OBJECT)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.LOG_ERROR);
            local exceptionAsString = ::jcall(exception, "toString_0");
            if ((exceptionAsString != null)) {
                stringBuffer.append_1(exceptionAsString);
            } else {
                stringBuffer.append_1(this.EMPTY);
            }
            stringBuffer.append_1(this.STACK_TRACE);
            if ((exception != this.nullUtil.NULL_OBJECT)) {
                stringBuffer.append_1(this.exceptionUtil.getStackTrace_1(exception));
            } else {
                stringBuffer.append_1(this.stringUtil.NULL_STRING);
            }
            return ::jcall(stringBuffer, "toString_0");
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
}


