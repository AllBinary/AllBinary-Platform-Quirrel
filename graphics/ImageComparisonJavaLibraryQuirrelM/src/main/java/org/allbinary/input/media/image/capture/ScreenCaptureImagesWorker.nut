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

::ScreenCaptureImagesWorker <- class(::BasicEventHandler) {
    static jclassname = "ScreenCaptureImagesWorker";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " CaptureWorkerInterface ";
    logUtil = null;
    commonStrings = null;
    running = false;
    screenScavangerRobot = null;

    function initFields_ScreenCaptureImagesWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.running = false;
        ;
    }
    function staticGet_index() {
        if (!("ScreenCaptureImagesWorker.index" in ::jstatic)) {
            ::jstatic["ScreenCaptureImagesWorker.index"] <- 0;
            ::jstatic["ScreenCaptureImagesWorker.index"] <- 0;
        }
        return ::jstatic["ScreenCaptureImagesWorker.index"];
    }
    function staticSet_index(value) {
        ::jstatic["ScreenCaptureImagesWorker.index"] <- value;
        return value;
    };
    

    function jinit_ScreenCaptureImagesWorker_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_ScreenCaptureImagesWorker();
        this.screenScavangerRobot = ::ScreenScavangerRobot().jinit_ScreenScavangerRobot_0();
        ::ScreenCaptureImagesWorker.staticSet_index(::ProcessingFrameIndexFactory.next_0());
        return this;
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function setThread_1(thread) {
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning_1(true);
            local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1000);
            while (this.isRunning_0()) {
                timeHelper.setStartTimeTNT_0();
                local bufferedImage = this.screenScavangerRobot.getScreenAsBufferedImages_0()[0];
                local frame = ::ScreenCaptureImagesWorker.staticGet_index();
                ::ScreenCaptureImagesWorker.staticSet_index((::ScreenCaptureImagesWorker.staticGet_index() + 1));
                ::CapturedBufferedImagesCacheSingleton.getInstance_0().add_1(::BufferedImageFrameCacheable().jinit_BufferedImageFrameCacheable_2(bufferedImage, frame));
                local capturedImageEvent = ::CapturedImageWorkerResultsEvent().jinit_CapturedImageWorkerResultsEvent_3(this, frame, bufferedImage);
                this.fireEvent_1(capturedImageEvent);
                this.logUtil.putF_3((::CommonLabels.getInstance_0().ELAPSED + ::jstr(timeHelper.getElapsedTNT_0())), this, this.commonStrings.RUN);
                this.setRunning_1(false);
            }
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


