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
::PreLogUtil <- class(::JObject) {
    static jclassname = "PreLogUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";

    function initFields_PreLogUtil() {
    }
    function staticGet_LOG_SUCCESS() {
        if (!("PreLogUtil.LOG_SUCCESS" in ::jstatic)) {
            ::jstatic["PreLogUtil.LOG_SUCCESS"] <- null;
            ::jstatic["PreLogUtil.LOG_SUCCESS"] <- "org.allbinary: ";
        }
        return ::jstatic["PreLogUtil.LOG_SUCCESS"];
    }
    function staticSet_LOG_SUCCESS(value) {
        ::jstatic["PreLogUtil.LOG_SUCCESS"] <- value;
        return value;
    };
    

    function jinit_PreLogUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PreLogUtil();
        return this;
    }
    

    function put_3(specialMessage, anyType, functionName) {
        local className = ::PreLogUtil.getClassName_1(anyType);
        if ((className == null)) {
            className = ::CommonStrings.getInstance_0().EMPTY;
        }
        className = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(className).append_1(::CommonSeps.getInstance_0().FORWARD_SLASH).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", anyType)), "toString_0");
        local message = ::LogFormatUtil.getInstance_0().getS_3(className, functionName, specialMessage);
        ::PlayN.getInstance_0().log_0().debug_1((::PreLogUtil.staticGet_LOG_SUCCESS() + message));
    }
    

    function putOE_4(specialMessage, anyType, functionName, exception) {
        local className = ::PreLogUtil.getClassName_1(anyType);
        if ((className == null)) {
            className = ::CommonStrings.getInstance_0().EMPTY;
        }
        className = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(className).append_1(::CommonSeps.getInstance_0().FORWARD_SLASH).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", anyType)), "toString_0");
        local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
        ::PlayN.getInstance_0().log_0().error_2((::PreLogUtil.staticGet_LOG_SUCCESS() + message), exception);
    }
    

    function putS_3(specialMessage, className, functionName) {
        local message = ::LogFormatUtil.getInstance_0().getS_3(className, functionName, specialMessage);
        ::PlayN.getInstance_0().log_0().debug_1((::PreLogUtil.staticGet_LOG_SUCCESS() + message));
    }
    

    function putSE_4(specialMessage, className, functionName, exception) {
        local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
        ::PlayN.getInstance_0().log_0().error_2((::PreLogUtil.staticGet_LOG_SUCCESS() + message), exception);
    }
    

    function getClassName_1(anyType) {
        throw ::UnsupportedOperationException().jinit_UnsupportedOperationException_1("native method getClassName");
    }
}


