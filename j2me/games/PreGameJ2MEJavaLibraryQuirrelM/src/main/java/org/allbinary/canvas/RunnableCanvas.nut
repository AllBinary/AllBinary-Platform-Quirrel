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
// package org.allbinary.canvas

::RunnableCanvas <- class(::MyCanvas) {
    static jclassname = "RunnableCanvas";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " RunnableInterface ";
    nullUtil = null;
    stdUtil = null;
    systemWrapper = null;
    tsUtil = null;
    thread = null;
    currentThread = null;
    running = false;
    loopTimeHelper = null;
    runnableCanvasRefreshHelper = null;
    commonLabels = null;
    threadObjectUtil = null;
    SET_RUNNING = null;
    IS_RUNNING = null;
    THREAD = null;
    NOT_EQUAL = null;
    PAUSE_SLEEP = null;
    START_PAUSE = null;
    END_PAUSE = null;
    PROCESS_LOOP_SLEEP = null;
    pauseWait = 0;
    notified = false;

    function initFields_RunnableCanvas() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.stdUtil = ::StdUtil.getInstance_0();
        this.systemWrapper = ::ABSystemWrapper.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.thread = ::NullThread.staticGet_NULL_THREAD();
        this.currentThread = ::NullThread.staticGet_NULL_THREAD();
        this.running = false;
        this.loopTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(::NullWaitGameRunnable.getInstance_0().WAIT);
        this.runnableCanvasRefreshHelper = ::Processor.getInstance_0();
        this.commonLabels = ::CommonLabels.getInstance_0();
        this.threadObjectUtil = ::ThreadObjectUtil.getInstance_0();
        this.SET_RUNNING = "setRunning";
        this.IS_RUNNING = "isRunning";
        this.THREAD = "Thread: ";
        this.NOT_EQUAL = " != ";
        this.PAUSE_SLEEP = "pause sleep";
        this.START_PAUSE = "start pause - game thread sleep at: ";
        this.END_PAUSE = "end pause - game thread sleep at: ";
        this.PROCESS_LOOP_SLEEP = "processLoopSleep";
        this.pauseWait = 0;
        this.notified = false;
    }
    

    function jinit_RunnableCanvas_3(commandListener, childNameList, hasParam) {
        ::MyCanvas.jinit_MyCanvas_2.call(this, ::CommonStrings.getInstance_0().UNKNOWN, childNameList);
        this.initFields_RunnableCanvas();
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("RunnableCanvas delay: ").appendint_1(this.loopTimeHelper.delay), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        this.runnableCanvasRefreshHelper = ::RunnableCanvasRefreshHelper().jinit_RunnableCanvasRefreshHelper_1(this);
        if ((commandListener != null)) {
            this.initCommands_1(commandListener);
        } else if (hasParam) {
            this.logUtil.putF_3("commandListener was null", this, "initCommands");
        }
        return this;
    }
    

    function initCommands_1(cmdListener) {
        this.logUtil.putF_3(this.commonStrings.NOT_IMPLEMENTED, this, "initCommands");
    }
    

    function isMainCanvas_0() {
        if ((this.getCustomCommandListener_0() != null)) {
            return true;
        } else {
            return false;
        }
    }
    

    function setThread_1(thread) {
        this.thread = thread;
    }
    

    function setRunning_1(running) {
        this.running = running;
        if (!this.running) {
            this.thread = ::NullThread.staticGet_NULL_THREAD();
            {
                this.threadObjectUtil.notifyObject_1(this);
            }
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.IS_RUNNING).appendboolean_1(this.running), "toString_0"), this, this.SET_RUNNING);
    }
    

    function isRunning_0() {
        if ((this.thread == this.currentThread)) {
            return this.running;
        } else {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.THREAD);
            if ((this.thread != null)) {
                stringBuffer.append_1(::jcall(this.thread, "toString_0"));
            }
            stringBuffer.append_1(this.NOT_EQUAL);
            if ((this.currentThread != null)) {
                stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.currentThread));
            }
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.IS_RUNNING);
            return false;
        }
    }
    

    function getLoopTimeHelperP_0() {
        return this.loopTimeHelper;
    }
    

    function setWait_1(wait) {
        this.loopTimeHelper.delay = wait;
        this.pauseWait = (wait * 3);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("setWait - delay: ").appendint_1(this.loopTimeHelper.delay), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
    }
    

    function getWait_0() {
        return this.loopTimeHelper.delay;
    }
    

    function setCurrentThread_0() {
        this.currentThread = ::Thread.currentThread_0();
    }
    

    function setCurrentThreadFake_0() {
        this.currentThread = this.thread;
    }
    

    function showNotify_0() {
        try {
            this.stopWaiting_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "showNotify", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function stopWaiting_0() {
        this.notified = true;
        {
            this.threadObjectUtil.notifyObject_1(this);
        }
        this.repaint_0();
    }
    

    function waitOnNotify_1(wait) {
        if (!this.notified) {
            if ((wait > 0)) {
                this.threadObjectUtil.waitObjectFor_2(this, wait);
            } else {
                this.threadObjectUtil.waitObject_1(this);
            }
        }
    }
    

    function processSleep_0() {
        ::Thread.sleep_1(this.pauseWait);
    }
    

    function isPausable_0() {
        return false;
    }
    

    function processGameSleep_1(sleep) {
        ::Thread.sleep_1(sleep);
    }
    

    function processLoopSleep_0() {
        this.runnableCanvasRefreshHelper.process_0();
        if (this.isPaused_0()) {
            local stringMaker = ::StringMaker().jinit_StringMaker_0();
            if ((this.isRunning_0() && !this.isSingleThread_0())) {
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                local currentTimeMillis = this.systemWrapper.currentTimeMillis_0();
                this.logUtil.putF_3(::jcall(stringMaker.append_1(this.START_PAUSE).appendlong_1(currentTimeMillis).append_1(this.PAUSE_SLEEP).appendlong_1(this.pauseWait), "toString_0"), this, this.PROCESS_LOOP_SLEEP);
                while (((this.isPaused_0() && this.isRunning_0()) && !this.isSingleThread_0())) {
                    this.processSleep_0();
                    if (!this.isPausable_0()) {
                        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                        this.logUtil.putF_3(::jcall(stringMaker.append_1(this.END_PAUSE).appendlong_1(currentTimeMillis), "toString_0"), this, this.PROCESS_LOOP_SLEEP);
                        return;
                    }
                }
            }
        }
        local elapsedTime = this.loopTimeHelper.getElapsedTNT_0();
        local wait = this.loopTimeHelper.delay;
        if ((elapsedTime > wait)) {
            elapsedTime = wait;
        } else {
            this.processGameSleep_1((wait - elapsedTime));
        }
    }
    

    function isSingleThread_0() {
        return false;
    }
    

    function run_0() {
        this.setCurrentThread_0();
    }
    

    function end2_0() {
    }
    

    function getType_0() {
        return ::jint(-1);
    }
}


