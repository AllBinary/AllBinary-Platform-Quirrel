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

::TestInputForMotionRectanglesResultsWorker <- class(::JObject) {
    static jclassname = "TestInputForMotionRectanglesResultsWorker";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " MotionRectanglesResultsListener ";
    logUtil = null;
    commonStrings = null;
    index = 0;
    running = false;
    motionRectanglesVector = null;

    function initFields_TestInputForMotionRectanglesResultsWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.index = 0;
        this.running = false;
        ;
    }
    

    function jinit_TestInputForMotionRectanglesResultsWorker_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TestInputForMotionRectanglesResultsWorker();
        this.motionRectanglesVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function getMotionRectanglesVector_0() {
        return this.motionRectanglesVector;
    }
    

    function onMotionRectanglesImageComparisonResultsEvent_1(motionRectanglesImageComparisonResultsEvent) {
        this.getMotionRectanglesVector_0().add_1(motionRectanglesImageComparisonResultsEvent.getMotionRectangles_0());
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
            local motionRectangles = this.getMotionRectanglesVector_0().get_1(0);
            local motionRectangleVector = motionRectangles.getVector_0();
            if ((motionRectangleVector.size_0() > 0)) {
                local rectangle = motionRectangleVector.get_1(0);
                local robotHashtable = ::InputRobotFactory.getInstance_0().get_0();
                local inputTypeNameArray = robotHashtable.keySet_0().toArray_0();
                local size = inputTypeNameArray.len();
                for (local index = 0; (index < size); index++) {
                    local inputTypeNameString = inputTypeNameArray[index];
                    local inputRobotInterface = robotHashtable.get_1(inputTypeNameString);
                    inputRobotInterface.mouseMoveToTarget_1(rectangle);
                    if ((::jcall(::jcall(inputRobotInterface, "getName_0"), "compareTo_1", ::TempInputRobotNames.staticGet_DX_NAME()) == 0)) {
                        inputRobotInterface.mousePress_1(::InputEvent.staticGet_BUTTON1_MASK());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.mouseRelease_1(::InputEvent.staticGet_BUTTON1_MASK());
                        inputRobotInterface.mousePress_1(::InputEvent.staticGet_BUTTON2_MASK());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.mouseRelease_1(::InputEvent.staticGet_BUTTON2_MASK());
                        inputRobotInterface.mousePress_1(::InputEvent.staticGet_BUTTON3_MASK());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.mouseRelease_1(::InputEvent.staticGet_BUTTON3_MASK());
                        inputRobotInterface.keyPress_1(::KeyEvent.staticGet_VK_1());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.keyRelease_1(::KeyEvent.staticGet_VK_1());
                        inputRobotInterface.keyPress_1(::KeyEvent.staticGet_VK_2());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.keyRelease_1(::KeyEvent.staticGet_VK_2());
                        inputRobotInterface.keyPress_1(::KeyEvent.staticGet_VK_3());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.keyRelease_1(::KeyEvent.staticGet_VK_3());
                        inputRobotInterface.keyPress_1(::KeyEvent.staticGet_VK_4());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.keyRelease_1(::KeyEvent.staticGet_VK_4());
                        inputRobotInterface.keyPress_1(::KeyEvent.staticGet_VK_F1());
                        ::Thread.sleep_1(300);
                        inputRobotInterface.keyRelease_1(::KeyEvent.staticGet_VK_F1());
                    }
                }
            }
            this.index++;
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


