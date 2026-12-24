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
    MESSAGE = null;
    isFirstException = false;
    timeDelayHelper = null;
    abeClientInformation = null;
    stringBuffer = null;

    function initFields_LogUtil() {
        this.MESSAGE = "message";
        this.isFirstException = true;
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(200000);
        ;
        this.stringBuffer = ::StringMaker().jinit_StringMaker_0();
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
    }
    

    function putFS_3(specialMessage, className, functionName) {
    }
    

    function put_4(specialMessage, anyType, functionName, exception) {
        if ((exception != null)) {
            if ((::jcall(::jcall(::jgetclass(exception), "getName_0"), "compareTo_1", ::jcall("org.apache.xmlrpc.XmlRpcException", "getName_0")) == 0)) {
                return;
            }
            if ((::jcall(::jcall(::jgetclass(exception), "getName_0"), "compareTo_1", ::jcall("java.io.IOException", "getName_0")) == 0)) {
                return;
            }
            if ((this.isFirstException || this.timeDelayHelper.isTimeTNT_0())) {
                local className = ::CommonStrings.getInstance_0().EMPTY;
                this.isFirstException = false;
                if (((anyType != null) && (::jcall(::jgetclass(anyType), "getName_0") != null))) {
                    className = ::jnewstring(::jcall(::jgetclass(anyType), "getName_0"));
                }
                local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
                try {
                    ::System.staticGet_out().println_1("Eeeek");
                    if ((this.abeClientInformation == null)) {
                        throw ::RuntimeException().jinit_RuntimeException_0();
                    }
                    local hashtable = this.abeClientInformation.toHashtable_0();
                    this.stringBuffer.delete_2(0, ::jcall(this.stringBuffer, "length_0"));
                    this.stringBuffer.append_1(message);
                    this.stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
                    this.stringBuffer.append_1(::SpecialMessageUtil.getInstance_0().get_0());
                    hashtable.put_2(this.MESSAGE, ::jcall(this.stringBuffer, "toString_0"));
                    ::XmlRpcRemoteLogClient().jinit_XmlRpcRemoteLogClient_1(this.abeClientInformation).get_1(hashtable);
                } catch (jcaught0v) {
                    local jcaught0 = ::jcatch(jcaught0v);
                    if (true) {
                        local e = jcaught0;
                    ::System.staticGet_out().println_1("Exception");
                    e.printStackTrace_0();
                    } else {
                        throw jcaught0;
                    }
                }
            }
        }
    }
}


