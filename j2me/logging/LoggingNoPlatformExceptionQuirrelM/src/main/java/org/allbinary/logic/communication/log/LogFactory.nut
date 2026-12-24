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
::LogFactory <- class(::JObject) {
    static jclassname = "LogFactory";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogFactory"];

    function initFields_LogFactory() {
    }

    function jinit_LogFactory_0() {
        if (::LogFactory.jclinitstate[0] != 3) ::jclinit(::LogFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogFactory();
        return this;
    }
    function staticGet_LOG() {
        if (::LogFactory.jclinitstate[0] != 3) {
            ::jclinit(::LogFactory);
            if (!("LogFactory.LOG" in ::jstatic)) {
                ::jstatic["LogFactory.LOG"] <- null;
                ::jstatic["LogFactory.LOG"] <- ::Log().jinit_Log_4(::StringUtil.getInstance_0().EMPTY_STRING, ::NullUtil.getInstance_0().NULL_OBJECT, ::StringUtil.getInstance_0().EMPTY_STRING, ::NullUtil.getInstance_0().NULL_OBJECT);
            }
        }
        return ::jstatic["LogFactory.LOG"];
    }
    function staticSet_LOG(value) {
        if (::LogFactory.jclinitstate[0] != 3) ::jclinit(::LogFactory);
        ::jstatic["LogFactory.LOG"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogFactory, ["LOG"]);
    }
    

    function getInstance_4(specialMessage, anyType, functionName, exception) {
        if (::LogFactory.jclinitstate[0] != 3) ::jclinit(::LogFactory);
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getInstanceF_3(specialMessage, anyType, functionName) {
        if (::LogFactory.jclinitstate[0] != 3) ::jclinit(::LogFactory);
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


