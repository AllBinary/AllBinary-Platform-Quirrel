/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.time

::GameTickTimeDelayHelper <- class(::JObject) {
    static jclassname = "GameTickTimeDelayHelper";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    timeDelta = 0;
    startTime = 0;
    lastStartTime = 0;

    function initFields_GameTickTimeDelayHelper() {
        this.timeDelta = 0;
        ;
        ;
    }
    

    function jinit_GameTickTimeDelayHelper_1(startTime) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameTickTimeDelayHelper();
        this.startTime = startTime;
        this.lastStartTime = 0;
        return this;
    }
    

    function setStartTime_0() {
        this.startTime = ::System.currentTimeMillis_0();
        return this.startTime;
    }
    

    function loop_0() {
        if ((this.lastStartTime == ::Long.staticGet_MIN_VALUE())) {
            this.timeDelta = 0;
        } else {
            this.timeDelta = (::System.currentTimeMillis_0() - this.lastStartTime);
        }
    }
    

    function getTimeFromStart_0() {
        return (this.startTime - this.lastStartTime);
    }
}


