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
// package org.allbinary.thread

::ThreadUtil <- class(::JObject) {
    static jclassname = "ThreadUtil";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    logUtil = null;
    JOIN = null;

    function initFields_ThreadUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.JOIN = "join";
    }

    function jinit_ThreadUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("ThreadUtil.instance" in ::jstatic)) {
            ::jstatic["ThreadUtil.instance"] <- null;
            ::jstatic["ThreadUtil.instance"] <- ::ThreadUtil().jinit_ThreadUtil_0();
        }
        return ::jstatic["ThreadUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ThreadUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ThreadUtil.staticGet_instance();
    }
    

    function isRunning_1(thread) {
        if (((thread != null) && thread.isAlive_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function join_1(thread) {
        if (::ThreadUtil.getInstance_0().isRunning_1(thread)) {
            this.logUtil.putF_3("Waiting for Thread To Join/End", this, this.JOIN);
            thread.join_0();
        }
    }
}


