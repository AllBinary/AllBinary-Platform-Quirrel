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
// package org.allbinary.input.automation.module

::AbstractInputAutomationWorker <- class(::JObject) {
    static jclassname = "AbstractInputAutomationWorker";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " RunnableInterface ";
    logUtil = null;
    commonStrings = null;
    index = 0;
    running = false;
    inputAutomationActionInterface = null;
    captureWorkerInterface = null;
    imageComparisonWorker = null;
    motionRectanglesWorker = null;
    captureThread = null;

    function initFields_AbstractInputAutomationWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.index = 0;
        this.running = false;
        this.inputAutomationActionInterface = null;
        this.captureWorkerInterface = null;
        this.imageComparisonWorker = null;
        this.motionRectanglesWorker = null;
        this.captureThread = null;
    }
    

    function jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbstractInputAutomationWorker();
        return this;
    }
    

    function setThread_1(thread) {
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function isAnyDataWorkerRunning_0() {
        if (((this.captureThread != null) && ((((this.captureThread.isAlive_0() || this.getCaptureWorker_0().isRunning_0()) || this.getMotionRectanglesWorker_0().isRunning_0()) || this.getImageComparisonWorker_0().isRunning_0())))) {
            return true;
        }
        return false;
    }
    

    function startDataWorkers_0() {
        if (!this.isAnyDataWorkerRunning_0()) {
            this.captureThread = ::Thread().jinit_Thread_1(this.getCaptureWorker_0());
            this.logUtil.putF_3(("Starting CaptureWorkers - Need more images - Thread State: " + ::jcall(this.captureThread.getState_0(), "toString_0")), this, "startCaptureWorkers");
            this.captureThread.start_0();
        }
    }
    

    function waitForDataWorkers_0() {
        while (this.isAnyDataWorkerRunning_0()) {
            this.logUtil.putF_3("Waiting", this, this.commonStrings.RUN);
            ::Thread.sleep_1(250);
        }
    }
    

    function stopDataWorkers_0() {
        this.getCaptureWorker_0().setRunning_1(false);
    }
    

    function process_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning_1(true);
            local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1000);
            while (this.isRunning_0()) {
                timeHelper.setStartTimeTNT_0();
                this.process_0();
                this.index++;
                this.logUtil.putF_3((((::CommonLabels.getInstance_0().ELAPSED + ::jstr(timeHelper.getElapsedTNT_0())) + " Index: ") + ::jstr(this.index)), this, this.commonStrings.RUN);
            }
            this.stopDataWorkers_0();
            this.waitForDataWorkers_0();
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInputAutomationActionInterface_0() {
        return this.inputAutomationActionInterface;
    }
    

    function setInputAutomationActionInterface_1(inputAutomationActionInterface) {
        this.inputAutomationActionInterface = inputAutomationActionInterface;
    }
    

    function getCaptureWorker_0() {
        return this.captureWorkerInterface;
    }
    

    function setCaptureWorker_1(captureWorkerInterface) {
        this.captureWorkerInterface = captureWorkerInterface;
    }
    

    function getImageComparisonWorker_0() {
        return this.imageComparisonWorker;
    }
    

    function setImageComparisonWorker_1(imageComparisonWorker) {
        this.imageComparisonWorker = imageComparisonWorker;
    }
    

    function getMotionRectanglesWorker_0() {
        return this.motionRectanglesWorker;
    }
    

    function setMotionRectanglesWorker_1(motionRectanglesWorker) {
        this.motionRectanglesWorker = motionRectanglesWorker;
    }
}


