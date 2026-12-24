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

//This is mainly for network communications.
::SecondaryThreadPool <- class(::ThreadPool) {
    static jclassname = "SecondaryThreadPool";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "SecondaryThreadPool"];

    function initFields_SecondaryThreadPool() {
    }
    function staticGet_instance() {
        if (::SecondaryThreadPool.jclinitstate[0] != 3) {
            ::jclinit(::SecondaryThreadPool);
            if (!("SecondaryThreadPool.instance" in ::jstatic)) {
                ::jstatic["SecondaryThreadPool.instance"] <- null;
                ::jstatic["SecondaryThreadPool.instance"] <- ::SecondaryThreadPool().jinit_SecondaryThreadPool_3("Secondary", 1, ::ThreadPool.staticGet_NORMAL_PRIORITY());
            }
        }
        return ::jstatic["SecondaryThreadPool.instance"];
    }
    function staticSet_instance(value) {
        if (::SecondaryThreadPool.jclinitstate[0] != 3) ::jclinit(::SecondaryThreadPool);
        ::jstatic["SecondaryThreadPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SecondaryThreadPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SecondaryThreadPool.staticGet_instance();
    }
    

    function jinit_SecondaryThreadPool_3(poolName, numThreads, priority) {
        if (::SecondaryThreadPool.jclinitstate[0] != 3) ::jclinit(::SecondaryThreadPool);
        ::ThreadPool.jinit_ThreadPool_3.call(this, poolName, numThreads, priority);
        this.initFields_SecondaryThreadPool();
        return this;
    }
    

    function runTask_1(task) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task)).appendlong_1(::System.currentTimeMillis_0()), "toString_0"), this, this.threadPoolStrings.ADD_TASK);
        ::ThreadPool.runTask_1.call(this, task);
    }
    

    function startTask_1(task) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.threadPoolStrings.START_TASK).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task)).appendlong_1(::System.currentTimeMillis_0()), "toString_0"), this, this.commonStrings.RUN);
    }
    

    function completedTask_1(task) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.threadPoolStrings.COMPLETE_TASK).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task)).appendlong_1(::System.currentTimeMillis_0()), "toString_0"), this, this.commonStrings.RUN);
    }
}


