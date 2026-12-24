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

//NoPlatform
::LogFormatUtil <- class(::JObject) {
    static jclassname = "LogFormatUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogFormatUtil"];

    function initFields_LogFormatUtil() {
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
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getS_3(className, functionName, specialMessage) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getO_1(exception) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


