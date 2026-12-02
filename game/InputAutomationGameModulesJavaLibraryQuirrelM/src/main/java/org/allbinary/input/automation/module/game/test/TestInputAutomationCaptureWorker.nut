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
// package org.allbinary.input.automation.module.game.test

::TestInputAutomationCaptureWorker <- class(::AbstractInputAutomationWorker) {
    static jclassname = "TestInputAutomationCaptureWorker";
    static jpackage = "org.allbinary.input.automation.module.game.test";
    static jinterfaces = " ";
    logUtil = null;
    genericProfileActions = null;
    MESSAGE = null;
    PROCESS_DATA_WORKER_RESULTS = null;
    IMAGE_AVAILABLE_SO_PROCESSING = null;
    IMAGE_NOT_AVAILABLE = null;

    function initFields_TestInputAutomationCaptureWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.genericProfileActions = null;
        this.MESSAGE = "GenericInputAutomationCaptureWorker";
        this.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults";
        this.IMAGE_AVAILABLE_SO_PROCESSING = "Image Available so processing";
        this.IMAGE_NOT_AVAILABLE = "Image Not Available";
    }
    

    function jinit_TestInputAutomationCaptureWorker_4(inputAutomationActionInterface, genericProfileActions, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface) {
        ::AbstractInputAutomationWorker.jinit_AbstractInputAutomationWorker_1.call(this, inputAutomationActionInterface);
        this.initFields_TestInputAutomationCaptureWorker();
        this.logUtil.putF_3(this.MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        this.setGenericProfileActions_1(genericProfileActions);
        return this;
    }
    

    function processDataWorkerResults_0() {
        local cacheInterface = ::CapturedBufferedImagesCacheSingleton.getInstance_0();
        if ((cacheInterface.keySet_0().size_0() > 0)) {
            this.logUtil.putF_3(this.IMAGE_AVAILABLE_SO_PROCESSING, this, this.PROCESS_DATA_WORKER_RESULTS);
            local anyType = cacheInterface.keySet_0().toArray_0()[0];
            local hashMap = this.getGenericProfileActions_0().getHashMap_0();
            local set = hashMap.keySet_0();
            local actionNameArray = set.toArray_0();
            local size = actionNameArray.len();
            for (local index = 0; (index < size); index++) {
                local actionNameString = actionNameArray[index];
                local genericProfileAction = hashMap.get_1(actionNameString);
                local genericProfileActionScript = genericProfileAction.getGenericProfileActionScript_0();
                local vector = genericProfileActionScript.getProfileActionConditionInterfaceVector_0();
            }
            cacheInterface.get_1(anyType);
        } else {
            this.logUtil.putF_3(this.IMAGE_NOT_AVAILABLE, this, this.PROCESS_DATA_WORKER_RESULTS);
        }
    }
    

    function process_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
        this.startDataWorkers_0();
        this.processDataWorkerResults_0();
    }
    

    function getGenericProfileActions_0() {
        return this.genericProfileActions;
    }
    

    function setGenericProfileActions_1(genericProfileActions) {
        this.genericProfileActions = genericProfileActions;
    }
}


