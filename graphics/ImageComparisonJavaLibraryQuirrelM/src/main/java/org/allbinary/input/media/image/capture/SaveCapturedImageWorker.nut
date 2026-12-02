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
// package org.allbinary.input.media.image.capture

::SaveCapturedImageWorker <- class(::BasicEventHandler) {
    static jclassname = "SaveCapturedImageWorker";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " CapturedImageWorkerResultsListener ";
    logUtil = null;
    commonStrings = null;
    running = false;
    capturedImageWorkerResultsEventVector = null;

    function initFields_SaveCapturedImageWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.running = false;
        this.capturedImageWorkerResultsEventVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_SaveCapturedImageWorker_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_SaveCapturedImageWorker();
        return this;
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function onCaptureEvent_1(capturedImageEvent) {
        this.capturedImageWorkerResultsEventVector.add_1(capturedImageEvent);
        this.run_0();
    }
    

    function onEvent_1(allBinaryEventObject) {
        this.onCaptureEvent_1(allBinaryEventObject);
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning_1(true);
            local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT_0();
            local capturedImageWorkerResultsEvent = (this.capturedImageWorkerResultsEventVector.get_1(0));
            local screenBufferedImage = capturedImageWorkerResultsEvent.getBufferedImage_0();
            ::CapturedImageInputOutput().jinit_CapturedImageInputOutput_0().save_2(screenBufferedImage, capturedImageWorkerResultsEvent.getFrame_0());
            this.capturedImageWorkerResultsEventVector.remove_1(capturedImageWorkerResultsEvent);
            this.logUtil.putF_3((::CommonLabels.getInstance_0().ELAPSED + ::jstr(timeHelper.getElapsedTNT_0())), this, this.commonStrings.RUN);
            this.setRunning_1(false);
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
}


