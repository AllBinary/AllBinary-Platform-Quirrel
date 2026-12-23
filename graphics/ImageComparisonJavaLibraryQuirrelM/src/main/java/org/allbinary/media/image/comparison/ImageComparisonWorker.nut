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
// package org.allbinary.media.image.comparison

::ImageComparisonWorker <- class(::BasicEventHandler) {
    static jclassname = "ImageComparisonWorker";
    static jpackage = "org.allbinary.media.image.comparison";
    static jinterfaces = " CapturedImageWorkerResultsListener ";
    logUtil = null;
    commonStrings = null;
    bufferedImageVector = null;
    imageComparatorConstraintsInterface = null;
    imageComparator = null;
    running = false;
    index2 = 0;

    function initFields_ImageComparisonWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.bufferedImageVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        ;
        ;
    }
    

    function jinit_ImageComparisonWorker_1(imageComparatorConstraintsInterface) {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_ImageComparisonWorker();
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
        this.imageComparator = ::ImageComparator().jinit_ImageComparator_1(imageComparatorConstraintsInterface);
        return this;
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function onCaptureEvent_1(capturedImageWorkerResultsEvent) {
        this.bufferedImageVector.add_1(capturedImageWorkerResultsEvent);
        if ((this.bufferedImageVector.size_0() > 1)) {
            this.run_0();
        }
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
            if (this.imageComparatorConstraintsInterface.isFrameAllowed_1(this.index2)) {
                local capturedImageWorkerResultsEvent = ::jnewarray(2, null);
                capturedImageWorkerResultsEvent[0] = this.bufferedImageVector.get_1(0);
                capturedImageWorkerResultsEvent[1] = this.bufferedImageVector.get_1(1);
                if ((this.imageComparatorConstraintsInterface.isImageValid_1(capturedImageWorkerResultsEvent[0].getBufferedImage_0()) && this.imageComparatorConstraintsInterface.isImageValid_1(capturedImageWorkerResultsEvent[1].getBufferedImage_0()))) {
                    local imageComparisonResult = this.imageComparator.compare_5(capturedImageWorkerResultsEvent[0].getBufferedImage_0(), capturedImageWorkerResultsEvent[1].getBufferedImage_0(), capturedImageWorkerResultsEvent[0].getFrame_0(), capturedImageWorkerResultsEvent[1].getFrame_0(), 0);
                    local frame = capturedImageWorkerResultsEvent[1].getFrame_0();
                    local imageComparisonResultFrameCacheable = ::ImageComparisonResultFrameCacheable().jinit_ImageComparisonResultFrameCacheable_2(imageComparisonResult, frame);
                    ::ImageComparisonResultCacheSingleton.getInstance_0().add_1(imageComparisonResultFrameCacheable);
                    this.fireEvent_1(::ImageComparisonResultsEvent().jinit_ImageComparisonResultsEvent_2(this, imageComparisonResult));
                    this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Image Comparison Result: ").append_1(::jcall(imageComparisonResult, "toString_0")).append_1(" for frame: ").appendlong_1(frame), "toString_0"), this, this.commonStrings.RUN);
                } else {
                    this.logUtil.putF_3("An Image Was Not Valid: Image Worker Event Processing terminated", this, this.commonStrings.RUN);
                }
            }
            this.bufferedImageVector.remove_1(0);
            this.index2 += (this.index2 != 2147483647 ? 1 : -4294967295);
            local message = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("Frame: ").appendint_1(this.index2).append_1(::CommonLabels.getInstance_0().ELAPSED).appendlong_1(timeHelper.getElapsedTNT_0()), "toString_0");
            this.logUtil.putF_3(message, this, this.commonStrings.RUN);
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


