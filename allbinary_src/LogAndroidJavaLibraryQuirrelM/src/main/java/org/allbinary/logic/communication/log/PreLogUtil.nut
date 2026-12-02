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
    function staticGet_LABEL() {
        if (!("PreLogUtil.LABEL" in ::jstatic)) {
            ::jstatic["PreLogUtil.LABEL"] <- null;
            ::jstatic["PreLogUtil.LABEL"] <- "org.allbinary";
        }
        return ::jstatic["PreLogUtil.LABEL"];
    }
    function staticSet_LABEL(value) {
        ::jstatic["PreLogUtil.LABEL"] <- value;
        return value;
    };
    

    function jinit_PreLogUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PreLogUtil();
        return this;
    }
    

    function put_3(specialMessage, anyType, functionName) {
        ::PreLogUtil.putOE_4(specialMessage, anyType, functionName, ::NullUtil.getInstance_0().NULL_OBJECT);
    }
    

    function putOE_4(specialMessage, anyType, functionName, exception) {
        local className = ::PreLogUtil.staticGet_LABEL();
        local actualClassName = ::jcall(::jgetclass(anyType), "getName_0");
        if ((actualClassName != null)) {
            className = actualClassName;
        }
        local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
        ::android.staticGet_util().Log.i_2(::PreLogUtil.staticGet_LABEL(), message);
    }
    

    function putS_3(specialMessage, className, functionName) {
        ::PreLogUtil.putSE_4(specialMessage, className, functionName, ::NullUtil.getInstance_0().NULL_OBJECT);
    }
    

    function putSE_4(specialMessage, className, functionName, exception) {
        local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
        ::android.staticGet_util().Log.i_2(className, message);
    }
}


