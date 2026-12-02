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
// package org.allbinary.input.automation.module.generic

::GenericInputAutomationWorker <- class(::AbstractInputAutomationWorker) {
    static jclassname = "GenericInputAutomationWorker";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " ";
    logUtil = null;
    PROCESS_DATA_WORKER_RESULTS = null;
    lastFrame = null;
    frame = null;
    genericProfile = null;

    function initFields_GenericInputAutomationWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults";
        this.lastFrame = ::jint(-1);
        this.frame = null;
        this.genericProfile = null;
    }
    

    function jinit_GenericInputAutomationWorker_4(inputAutomationActionInterface, genericProfile, motionRectangleConstraintsInterface, imageComparatorConstraintsInterface) {
        ::AbstractInputAutomationWorker.jinit_AbstractInputAutomationWorker_1.call(this, inputAutomationActionInterface);
        this.initFields_GenericInputAutomationWorker();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.setCaptureWorker_1(::GenericProfileCaptureWorkerFactory.getInstance_1(genericProfile));
        this.setInputAutomationActionInterface_1(inputAutomationActionInterface);
        this.setImageComparisonWorker_1(::ImageComparisonWorker().jinit_ImageComparisonWorker_1(imageComparatorConstraintsInterface));
        this.setMotionRectanglesWorker_1(::MotionRectanglesWorker().jinit_MotionRectanglesWorker_1(motionRectangleConstraintsInterface));
        this.setGenericProfile_1(genericProfile);
        local vector = this.getGenericProfile_0().getGenericProfileDataWorkerTypeVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local genericProfileDataWorkerType = vector.get_1(index);
            this.logUtil.putF_3(("Adding Listener: " + ::jstr(genericProfileDataWorkerType)), this, this.commonStrings.CONSTRUCTOR);
            if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_COMPARISON())) {
                this.getCaptureWorker_0().addListenerInterface_1(this.getImageComparisonWorker_0());
            } else if ((genericProfileDataWorkerType == ::GenericProfileDataWorkerType.staticGet_MOTION())) {
                this.getImageComparisonWorker_0().addListenerInterface_1(this.getMotionRectanglesWorker_0());
            }
        }
        return this;
    }
    

    function processDataWorkerResults_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.PROCESS_DATA_WORKER_RESULTS);
        this.waitForDataWorkers_0();
        local cacheInterface = ::CapturedBufferedImagesCacheSingleton.getInstance_0();
        local keyArray = cacheInterface.keySet_0().toArray_0();
        if ((keyArray.len() > 0)) {
            this.logUtil.putF_3("Image Available", this, this.PROCESS_DATA_WORKER_RESULTS);
            this.setFrame_1(keyArray[::jint(keyArray.len() - 1)]);
            if ((this.getFrame_0() > this.lastFrame)) {
                this.logUtil.putF_3(("Processing new frame: " + ::jstr(this.getFrame_0())), this, this.PROCESS_DATA_WORKER_RESULTS);
                local hashMap = this.getGenericProfile_0().getGenericProfileActions_0().getHashMap_0();
                local set = hashMap.keySet_0();
                this.logUtil.putF_3((("Processing " + ::jstr(set.size_0())) + "Actions"), this, this.PROCESS_DATA_WORKER_RESULTS);
                local actionNameArray = set.toArray_0();
                local size = actionNameArray.len();
                for (local index = 0; (index < size); index++) {
                    local actionNameString = actionNameArray[index];
                    this.logUtil.putF_3(("Processing Action: " + actionNameString), this, this.PROCESS_DATA_WORKER_RESULTS);
                    local genericProfileAction = hashMap.get_1(actionNameString);
                    local genericProfileActionScript = genericProfileAction.getGenericProfileActionScript_0();
                    local vector = genericProfileActionScript.getProfileActionConditionInterfaceVector_0();
                    ::CaptureWorkerUtil.processProfileActionConditions_2(vector, this.getFrame_0());
                }
                this.lastFrame = this.getFrame_0();
            }
        } else {
            this.logUtil.putF_3("Image Not Available", this, this.PROCESS_DATA_WORKER_RESULTS);
        }
    }
    

    function process_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
        this.startDataWorkers_0();
        this.processDataWorkerResults_0();
    }
    

    function getGenericProfile_0() {
        return this.genericProfile;
    }
    

    function setGenericProfile_1(genericProfile) {
        this.genericProfile = genericProfile;
    }
    

    function getFrame_0() {
        return this.frame;
    }
    

    function setFrame_1(frame) {
        this.frame = frame;
    }
}


