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
// package org.allbinary.media.image.comparison.motion

::MotionRectanglesWorker <- class(::BasicEventHandler) {
    static jclassname = "MotionRectanglesWorker";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ImageComparisonResultsListener ";
    logUtil = null;
    commonStrings = null;
    imageComparisonInfoVector = null;
    motionRectangleConstraintsInterface = null;
    index = 0;
    running = false;

    function initFields_MotionRectanglesWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageComparisonInfoVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        this.index = 0;
        this.running = false;
    }
    

    function jinit_MotionRectanglesWorker_1(motionRectangleConstraintsInterface) {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_MotionRectanglesWorker();
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface;
        return this;
    }
    

    function onImageComparisonResultsEvent_1(imageComparisonResultsEvent) {
        this.imageComparisonInfoVector.add_1(imageComparisonResultsEvent);
        this.run_0();
    }
    

    function onEvent_1(allBinaryEventObject) {
        this.onImageComparisonResultsEvent_1(allBinaryEventObject);
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning_1(true);
            local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1000);
            timeHelper.setStartTimeTNT_0();
            local imageComparisonResultsEvent = this.imageComparisonInfoVector.get_1(0);
            local imageComparisonInfo = imageComparisonResultsEvent.getImageComparisonResult_0();
            this.logUtil.putF_3(::jcall(imageComparisonInfo, "toString_0"), this, this.commonStrings.RUN);
            local allMotionRectangles = ::AllMotionRectangles().jinit_AllMotionRectangles_1(imageComparisonInfo);
            ::AllMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(::MotionRectanglesResultsFrameCacheable().jinit_MotionRectanglesResultsFrameCacheable_2(allMotionRectangles, imageComparisonInfo.getFrameTwo_0()));
            local consolidatedMotionRectangles = ::ConsolidateMotionRectangles().jinit_ConsolidateMotionRectangles_1(allMotionRectangles);
            ::ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(::MotionRectanglesResultsFrameCacheable().jinit_MotionRectanglesResultsFrameCacheable_2(consolidatedMotionRectangles, imageComparisonInfo.getFrameTwo_0()));
            local constrainedMotionRectangles = ::ConstrainedMotionRectangles().jinit_ConstrainedMotionRectangles_2(this.motionRectangleConstraintsInterface, consolidatedMotionRectangles);
            constrainedMotionRectangles.applyMotionRectangleConstraints_1(consolidatedMotionRectangles);
            ::ConstrainedMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(::MotionRectanglesResultsFrameCacheable().jinit_MotionRectanglesResultsFrameCacheable_2(constrainedMotionRectangles, imageComparisonInfo.getFrameTwo_0()));
            this.fireEvent_1(::MotionRectanglesResultsEvent().jinit_MotionRectanglesResultsEvent_3(this, imageComparisonInfo.getFrameTwo_0(), constrainedMotionRectangles));
            this.imageComparisonInfoVector.remove_1(imageComparisonResultsEvent);
            this.index++;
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


