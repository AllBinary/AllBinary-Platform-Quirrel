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

::CaptureWorkerUtil <- class(::JObject) {
    static jclassname = "CaptureWorkerUtil";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_CaptureWorkerUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_CaptureWorkerUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CaptureWorkerUtil();
        return this;
    }
    

    function processProfileActionConditions_2(vector, frame) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonStrings.START, "CaptureWorkerUtil", "processProfileActionConditions");
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local profileActionConditionInterface = vector.get_1(index);
            if (profileActionConditionInterface.shouldProcess_1(frame)) {
                profileActionConditionInterface.process_1(frame);
            } else {
            }
        }
    }
}


