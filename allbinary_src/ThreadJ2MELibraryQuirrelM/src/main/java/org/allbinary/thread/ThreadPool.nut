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

::ThreadPool <- class(::JObject) {
    static jclassname = "ThreadPool";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThreadPool"];
    logUtil = null;
    commonStrings = null;
    NULL_RUNNABLE = null;
    threadPoolStrings = null;
    threadObjectUtil = null;
    poolName = null;
    priority = 0;
    isAlive = false;
    taskQueue = null;
    threadID = 0;
    numThreads = 0;
    runningTask = false;

    function initFields_ThreadPool() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.NULL_RUNNABLE = ::NullRunnable.getInstance_0();
        this.threadPoolStrings = ::ThreadPoolStrings.getInstance_0();
        this.threadObjectUtil = ::ThreadObjectUtil.getInstance_0();
        ;
        ;
        this.isAlive = false;
        this.taskQueue = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        ;
        ;
        ;
    }
    function staticGet_ROOT_NAME() {
        if (!("ThreadPool.ROOT_NAME" in ::jstatic)) ::jstatic["ThreadPool.ROOT_NAME"] <- "-PooledThread-";
        return ::jstatic["ThreadPool.ROOT_NAME"];
    }
    function staticSet_ROOT_NAME(value) {
        if (::ThreadPool.jclinitstate[0] != 3) ::jclinit(::ThreadPool);
        ::jstatic["ThreadPool.ROOT_NAME"] <- value;
        return value;
    };
    function staticGet_NORMAL_PRIORITY() {
        if (::ThreadPool.jclinitstate[0] != 3) {
            ::jclinit(::ThreadPool);
            if (!("ThreadPool.NORMAL_PRIORITY" in ::jstatic)) {
                ::jstatic["ThreadPool.NORMAL_PRIORITY"] <- 0;
                ::jstatic["ThreadPool.NORMAL_PRIORITY"] <- ::Thread.staticGet_NORM_PRIORITY();
            }
        }
        return ::jstatic["ThreadPool.NORMAL_PRIORITY"];
    }
    function staticSet_NORMAL_PRIORITY(value) {
        if (::ThreadPool.jclinitstate[0] != 3) ::jclinit(::ThreadPool);
        ::jstatic["ThreadPool.NORMAL_PRIORITY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThreadPool, ["ROOT_NAME", "NORMAL_PRIORITY"]);
    }
    

    function jinit_ThreadPool_3(poolName, numThreads, priority) {
        if (::ThreadPool.jclinitstate[0] != 3) ::jclinit(::ThreadPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadPool();
        this.poolName = poolName;
        this.priority = priority;
        this.numThreads = numThreads;
        return this;
    }
    

    function init_0() {
        if (!this.isAlive) {
            this.isAlive = true;
            this.taskQueue = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local pooledThread = null;
            for (local i = 0; (i < this.numThreads); i++) {
                pooledThread = ::PooledThread().jinit_PooledThread_1(this);
                pooledThread.setPriority_1(this.priority);
                pooledThread.start_0();
            }
        }
    }
    

    function runAPriorityTask_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function runTaskWithPriority_1(task) {
        {
            if (!this.isAlive) {
                this.init_0();
            }
            if ((task != null)) {
                local size = this.taskQueue.size_0();
                local runnable = null;
                local lowerPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
                for (local index = 0; (index < size); index++) {
                    runnable = this.taskQueue.get_1(index);
                    if ((runnable.getPriority_0() > task.getPriority_0())) {
                        lowerPriorityRunnable = runnable;
                        break;
                    }
                }
                if ((lowerPriorityRunnable == this.threadObjectUtil.NULL_PRIORITY_RUNNABLE)) {
                    this.taskQueue.add_1(task);
                } else {
                    local index = ::jcall(this.taskQueue, "indexOf_1", lowerPriorityRunnable);
                    this.taskQueue.addAt_2(index, task);
                }
                this.notify_0();
            }
        }
    }
    

    function runTask_1(task) {
        {
            if (!this.isAlive) {
                this.init_0();
            }
            if ((task != null)) {
                this.taskQueue.add_1(task);
                this.notify_0();
            }
        }
    }
    

    function getTask_0() {
        {
            while ((this.taskQueue.size_0() == 0)) {
                if (!this.isAlive) {
                    return this.NULL_RUNNABLE;
                }
                this.wait_0();
            }
            local runnable = this.taskQueue.removeAt_1(0);
            return runnable;
        }
    }
    

    function clear_0() {
        {
            if (this.isAlive) {
                this.taskQueue.clear_0();
            }
        }
    }
    

    function close_0() {
        {
            if (this.isAlive) {
                this.isAlive = false;
                this.taskQueue.clear_0();
            }
        }
    }
    

    function join_0() {
        {
            this.isAlive = false;
            this.taskQueue.clear_0();
            this.notifyAll_0();
        }
    }
    

    function isBusy_0() {
        if (!this.isAlive) {
            return false;
        }
        if ((this.taskQueue.size_0() > 0)) {
            return true;
        }
        if (this.runningTask) {
            return true;
        }
        return false;
    }
    

    function threadStarted_0() {
    }
    

    function threadStopped_0() {
        if ((this.numThreads == 1)) {
            this.isAlive = false;
            this.taskQueue.clear_0();
        }
    }
    

    function startTask_1(task) {
    }
    

    function completedTask_1(task) {
    }
    

    function createName_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.poolName).append_1(::ThreadPool.staticGet_ROOT_NAME()).appendint_1((this.threadID++ == 2147483647 ? (this.threadID -= 4294967296) + 4294967295 : this.threadID - 1)), "toString_0");
    }
}


