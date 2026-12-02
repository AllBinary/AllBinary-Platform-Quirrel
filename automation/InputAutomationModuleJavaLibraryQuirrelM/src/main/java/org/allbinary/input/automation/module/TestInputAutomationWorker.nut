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

::TestInputAutomationWorker <- class(::JObject) {
    static jclassname = "TestInputAutomationWorker";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";
    captureWorker = null;
    imageComparisonWorker = null;
    motionRectanglesWorker = null;
    changedPixelsImageComparisonResultsWorker = null;
    saveMotionRectanglesAsImagesWorker = null;
    moveMouseToFirstMotionRectanglesResultsWorker = null;

    function initFields_TestInputAutomationWorker() {
        ;
        this.imageComparisonWorker = null;
        this.motionRectanglesWorker = null;
        ;
        ;
        ;
    }
    

    function jinit_TestInputAutomationWorker_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TestInputAutomationWorker();
        this.captureWorker = ::ScreenCaptureImagesWorker().jinit_ScreenCaptureImagesWorker_0();
        this.changedPixelsImageComparisonResultsWorker = ::SaveImageComparisonWorker().jinit_SaveImageComparisonWorker_0();
        this.saveMotionRectanglesAsImagesWorker = ::SaveMotionRectanglesResultsWorker().jinit_SaveMotionRectanglesResultsWorker_0();
        this.moveMouseToFirstMotionRectanglesResultsWorker = ::TestInputForMotionRectanglesResultsWorker().jinit_TestInputForMotionRectanglesResultsWorker_0();
        this.motionRectanglesWorker.addListenerInterface_1(this.saveMotionRectanglesAsImagesWorker);
        this.motionRectanglesWorker.addListenerInterface_1(this.moveMouseToFirstMotionRectanglesResultsWorker);
        this.imageComparisonWorker.addListenerInterface_1(this.changedPixelsImageComparisonResultsWorker);
        this.imageComparisonWorker.addListenerInterface_1(this.motionRectanglesWorker);
        this.captureWorker.addListenerInterface_1(this.imageComparisonWorker);
        return this;
    }
}


