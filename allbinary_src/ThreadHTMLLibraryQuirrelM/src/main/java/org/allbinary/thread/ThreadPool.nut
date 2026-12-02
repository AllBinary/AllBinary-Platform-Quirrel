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
    logUtil = null;
    commonStrings = null;
    NULL_RUNNABLE = null;
    threadPoolStrings = null;
    threadObjectUtil = null;
    isAlive = false;
    taskQueue = null;
    numThreads = 0;
    runningTask = false;
    currentPriorityRunnable = null;

    function initFields_ThreadPool() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.NULL_RUNNABLE = ::NullRunnable.getInstance_0();
        this.threadPoolStrings = ::ThreadPoolStrings.getInstance_0();
        this.threadObjectUtil = ::ThreadObjectUtil.getInstance_0();
        this.isAlive = false;
        this.taskQueue = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.numThreads = 0;
        this.runningTask = false;
        this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
    }
    function staticGet_NORMAL_PRIORITY() {
        if (!("ThreadPool.NORMAL_PRIORITY" in ::jstatic)) {
            ::jstatic["ThreadPool.NORMAL_PRIORITY"] <- 0;
            ::jstatic["ThreadPool.NORMAL_PRIORITY"] <- 5;
        }
        return ::jstatic["ThreadPool.NORMAL_PRIORITY"];
    }
    function staticSet_NORMAL_PRIORITY(value) {
        ::jstatic["ThreadPool.NORMAL_PRIORITY"] <- value;
        return value;
    };
    

    function jinit_ThreadPool_3(poolName, numThreads, priority) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadPool();
        return this;
    }
    

    function runAPriorityTask_0() {
        if (!this.currentPriorityRunnable.isDone_0()) {
            this.currentPriorityRunnable.run_0();
        } else {
            local runnable = this.getTask_0();
            if ((runnable == this.NULL_RUNNABLE)) {
                return;
            }
            this.currentPriorityRunnable = runnable;
            if (!((this.currentPriorityRunnable == this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))) {
                this.currentPriorityRunnable.reset_0();
                this.currentPriorityRunnable.run_0();
            }
        }
    }
    

    function runATask_0() {
        local runnable = this.getTask_0();
        if ((runnable != null)) {
            runnable.run_0();
        }
    }
    

    function init_0() {
        if (!this.isAlive) {
            this.isAlive = true;
            this.taskQueue = ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
    }
    

    function runTaskWithPriority_1(task) {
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
        }
    }
    

    function runTask_1(task) {
        if (!this.isAlive) {
            this.init_0();
        }
        if ((task != null)) {
            this.taskQueue.add_1(task);
        }
    }
    

    function getTask_0() {
        if (::jcall(this.taskQueue, "isEmpty_0")) {
            return this.NULL_RUNNABLE;
        }
        return this.taskQueue.removeAt_1(0);
    }
    

    function clear_0() {
        this.taskQueue.clear_0();
    }
    

    function close_0() {
        if (this.isAlive) {
            this.isAlive = false;
            this.taskQueue.clear_0();
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
    }
    

    function join_0() {
        this.isAlive = false;
        this.taskQueue.clear_0();
        this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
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
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
    }
    

    function startTask_1(task) {
    }
    

    function completedTask_1(task) {
    }
}


