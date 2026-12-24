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

::PrimaryThreadPool <- class(::ThreadPool) {
    static jclassname = "PrimaryThreadPool";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "PrimaryThreadPool"];

    function initFields_PrimaryThreadPool() {
    }
    function staticGet_THREAD_POOL() {
        if (::PrimaryThreadPool.jclinitstate[0] != 3) {
            ::jclinit(::PrimaryThreadPool);
            if (!("PrimaryThreadPool.THREAD_POOL" in ::jstatic)) {
                ::jstatic["PrimaryThreadPool.THREAD_POOL"] <- null;
                ::jstatic["PrimaryThreadPool.THREAD_POOL"] <- ::ThreadPool().jinit_ThreadPool_3("Primary", 1, ::ThreadPool.staticGet_NORMAL_PRIORITY());
            }
        }
        return ::jstatic["PrimaryThreadPool.THREAD_POOL"];
    }
    function staticSet_THREAD_POOL(value) {
        if (::PrimaryThreadPool.jclinitstate[0] != 3) ::jclinit(::PrimaryThreadPool);
        ::jstatic["PrimaryThreadPool.THREAD_POOL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PrimaryThreadPool, ["THREAD_POOL"]);
    }
    

    function getInstance_0() {
        return ::PrimaryThreadPool.staticGet_THREAD_POOL();
    }
    

    function jinit_PrimaryThreadPool_3(poolName, numThreads, priority) {
        if (::PrimaryThreadPool.jclinitstate[0] != 3) ::jclinit(::PrimaryThreadPool);
        ::ThreadPool.jinit_ThreadPool_3.call(this, poolName, numThreads, priority);
        this.initFields_PrimaryThreadPool();
        return this;
    }
    

    function runTask_1(task) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task)).appendlong_1(::System.currentTimeMillis_0()), "toString_0"), this, this.threadPoolStrings.ADD_TASK);
        ::ThreadPool.runTask_1.call(this, task);
    }
    

    function startTask_1(task) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.threadPoolStrings.START_TASK).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task)), "toString_0"), this, this.commonStrings.RUN);
    }
    

    function completedTask_1(task) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.threadPoolStrings.COMPLETE_TASK).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task)), "toString_0"), this, this.commonStrings.RUN);
    }
}


