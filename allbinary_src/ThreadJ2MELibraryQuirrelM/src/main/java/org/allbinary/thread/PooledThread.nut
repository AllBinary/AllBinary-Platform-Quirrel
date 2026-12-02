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

::PooledThread <- class(::Thread) {
    static jclassname = "PooledThread";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    threadObjectUtil = null;
    threadPool = null;
    INTERRUPT_EXCEPTION = null;

    function initFields_PooledThread() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.threadObjectUtil = ::ThreadObjectUtil.getInstance_0();
        ;
        this.INTERRUPT_EXCEPTION = "Exit InterruptedException";
    }
    

    function jinit_PooledThread_1(threadPool) {
        ::Thread.jinit_Thread_1.call(this, threadPool.createName_0());
        this.initFields_PooledThread();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        this.threadPool = threadPool;
        return this;
    }
    

    function run_0() {
        this.threadPool.threadStarted_0();
        while (true) {
            local task2 = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
            try {
                task2 = this.threadPool.getTask_0();
                this.threadPool.runningTask = true;
                this.threadPool.startTask_1(task2);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "InterruptedException")) {
                    local ex = jcaught0;
                local logUtil = ::LogUtil.getInstance_0();
                logUtil.putF_3(this.INTERRUPT_EXCEPTION, this, this.commonStrings.RUN);
                break;
                } else {
                    throw jcaught0;
                }
            }
            if ((task2 == this.threadObjectUtil.NULL_PRIORITY_RUNNABLE)) {
                break;
            }
            try {
                task2.run_0();
                this.threadPool.completedTask_1(task2);
                this.threadPool.runningTask = false;
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                local logUtil = ::LogUtil.getInstance_0();
                logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.EXCEPTION_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", task2)), "toString_0"), this, this.commonStrings.RUN, e);
                } else {
                    throw jcaught1;
                }
            }
        }
        this.threadPool.threadStopped_0();
    }
}


