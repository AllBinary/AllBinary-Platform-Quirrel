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
// package org.allbinary.time

::TimeDelayHelper <- class(::JObject) {
    static jclassname = "TimeDelayHelper";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    startTime = 0;
    elapsedTimeAtPause = 0;
    delay = 0;

    function initFields_TimeDelayHelper() {
        this.startTime = ::jint(-1);
        this.elapsedTimeAtPause = ::Long.staticGet_MIN_VALUE();
        ;
    }
    

    function jinit_TimeDelayHelper_1(delay) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeDelayHelper();
        this.delay = delay;
        this.setStartTimeTNT_0();
        return this;
    }
    

    function isTimeTNT_0() {
        local currentTime = ::System.currentTimeMillis_0();
        if (((currentTime - this.startTime) > this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    function isTimeSinceTNT_1(delay) {
        local currentTime = ::System.currentTimeMillis_0();
        if (((currentTime - this.startTime) > delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    function isTime_1(currentTime) {
        if (((currentTime - this.startTime) > this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    function isTimeWithoutReset_1(currentTime) {
        if (((currentTime - this.startTime) > this.delay)) {
            return true;
        }
        return false;
    }
    

    function isTimeSince_2(delay, currentTime) {
        if (((currentTime - this.startTime) > this.delay)) {
            this.startTime = currentTime;
            return true;
        }
        return false;
    }
    

    function getElapsedTNT_0() {
        return (::System.currentTimeMillis_0() - this.startTime);
    }
    

    function getElapsed_1(currentTime) {
        return (currentTime - this.startTime);
    }
    

    function isElapsed_2(currentTime, time) {
        if ((this.getElapsed_1(currentTime) > time)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isElapsedTNT_1(time) {
        if ((this.getElapsedTNT_0() > time)) {
            return true;
        } else {
            return false;
        }
    }
    

    function setStartTime_1(startTime) {
        this.startTime = startTime;
    }
    

    function getStartTime_0() {
        return this.startTime;
    }
    

    function setStartTimeTNT_0() {
        this.startTime = ::System.currentTimeMillis_0();
    }
    

    function pause_0() {
        this.elapsedTimeAtPause = this.getElapsedTNT_0();
        this.startTime = ::Long.staticGet_MAX_VALUE();
    }
    

    function resume_0() {
        if ((this.elapsedTimeAtPause != ::Long.staticGet_MIN_VALUE())) {
            this.startTime = (::System.currentTimeMillis_0() + this.elapsedTimeAtPause);
            this.elapsedTimeAtPause = ::Long.staticGet_MIN_VALUE();
            this.setStartTimeTNT_0();
            return true;
        }
        return false;
    }
    

    function toStringAt_1(currentTime) {
        local elapsed = this.getElapsed_1(currentTime);
        if ((elapsed > 0)) {
            local commonLabels = ::CommonLabels.getInstance_0();
            local elapsedAsString = ::Long.toString_1(elapsed);
            return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonLabels.START).appendlong_1(this.startTime).append_1(commonLabels.CURRENT).appendlong_1(currentTime).append_1(commonLabels.ELAPSED).append_1(elapsedAsString), "toString_0");
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
    

    function toString_0() {
        local currentTime = ::System.currentTimeMillis_0();
        local elapsed = this.getElapsed_1(currentTime);
        if ((elapsed > 0)) {
            local commonLabels = ::CommonLabels.getInstance_0();
            local elapsedAsString = ::Long.toString_1(elapsed);
            return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonLabels.START).appendlong_1(this.startTime).append_1(commonLabels.CURRENT).appendlong_1(currentTime).append_1(commonLabels.ELAPSED).append_1(elapsedAsString), "toString_0");
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
}


