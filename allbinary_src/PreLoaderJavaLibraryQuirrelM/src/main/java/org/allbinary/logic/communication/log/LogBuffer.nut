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
// package org.allbinary.logic.communication.log

::LogBuffer <- class(::JObject) {
    static jclassname = "LogBuffer";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    logUtil = null;
    logEntryVector = null;

    function initFields_LogBuffer() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_LogBuffer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogBuffer();
        this.logEntryVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function add_1(log) {
        this.logEntryVector.add_1(log);
    }
    

    function logAll_0() {
        local size = this.logEntryVector.size_0();
        for (local index = 0; (index < size); index++) {
            local log = this.logEntryVector.get_1(index);
            this.logUtil.putL_1(log);
        }
    }
}


