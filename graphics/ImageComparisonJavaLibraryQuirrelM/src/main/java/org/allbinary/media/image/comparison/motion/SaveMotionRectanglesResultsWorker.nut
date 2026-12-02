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

::SaveMotionRectanglesResultsWorker <- class(::JObject) {
    static jclassname = "SaveMotionRectanglesResultsWorker";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " MotionRectanglesResultsListener ";
    logUtil = null;
    commonStrings = null;
    running = false;
    motionRectanglesVector = null;

    function initFields_SaveMotionRectanglesResultsWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.running = false;
        ;
    }
    

    function jinit_SaveMotionRectanglesResultsWorker_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SaveMotionRectanglesResultsWorker();
        this.motionRectanglesVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function getMotionRectanglesVector_0() {
        return this.motionRectanglesVector;
    }
    

    function onMotionRectanglesImageComparisonResultsEvent_1(motionRectanglesResultsEvent) {
        this.getMotionRectanglesVector_0().add_1(motionRectanglesResultsEvent);
        this.run_0();
    }
    

    function onEvent_1(allBinaryEventObject) {
        this.onMotionRectanglesImageComparisonResultsEvent_1(allBinaryEventObject);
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
            local motionRectanglesResultsEvent = this.getMotionRectanglesVector_0().get_1(0);
            local motionRectangles = motionRectanglesResultsEvent.getMotionRectangles_0();
            ::MotionRectanglesImageInputOutput().jinit_MotionRectanglesImageInputOutput_0().save_2(motionRectangles, motionRectanglesResultsEvent.getFrame_0());
            this.getMotionRectanglesVector_0().remove_1(motionRectangles);
            this.logUtil.putF_3((::CommonLabels.getInstance_0().ELAPSED + ::jstr(timeHelper.getElapsedTNT_0())), this, this.commonStrings.RUN);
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


