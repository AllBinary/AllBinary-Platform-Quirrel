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

::TestInputAutomationActionWorker <- class(::AbstractInputAutomationWorker) {
    static jclassname = "TestInputAutomationActionWorker";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ";
    logUtil = null;
    sleep = 0;

    function initFields_TestInputAutomationActionWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_TestInputAutomationActionWorker_4(sleep, inputAutomationActionInterface, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface) {
        ::AbstractInputAutomationWorker.jinit_AbstractInputAutomationWorker_1.call(this, inputAutomationActionInterface);
        this.initFields_TestInputAutomationActionWorker();
        this.logUtil.putF_3("BasicTestAttackWorder", this, this.commonStrings.CONSTRUCTOR);
        this.sleep = sleep;
        return this;
    }
    

    function processBetweenWorkers_0() {
        ::Thread.sleep_1(2000);
    }
    

    function process_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
        local hashtable = ::InputRobotFactory.getInstance_0().get_0();
        local set = hashtable.keySet_0();
        local inputTypeNameArray = set.toArray_0();
        local size = inputTypeNameArray.len();
        for (local index = 0; (index < size); index++) {
            local inputTypeNameString = inputTypeNameArray[index];
            local robot = hashtable.get_1(inputTypeNameString);
            if ((this.sleep > 0)) {
                ::Thread.sleep_1(this.sleep);
            }
        }
    }
}


