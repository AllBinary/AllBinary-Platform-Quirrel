/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.thread

::NullThread <- class(::JObject) {
    static jclassname = "NullThread";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";

    function initFields_NullThread() {
    }

    function jinit_NullThread_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullThread();
        return this;
    }
    function staticGet_NULL_THREAD() {
        if (!("NullThread.NULL_THREAD" in ::jstatic)) {
            ::jstatic["NullThread.NULL_THREAD"] <- null;
            ::jstatic["NullThread.NULL_THREAD"] <- ::Thread().jinit_Thread_2(::NullRunnable.getInstance_0(), ::StringUtil.getInstance_0().EMPTY_STRING);
        }
        return ::jstatic["NullThread.NULL_THREAD"];
    }
    function staticSet_NULL_THREAD(value) {
        ::jstatic["NullThread.NULL_THREAD"] <- value;
        return value;
    };
}


