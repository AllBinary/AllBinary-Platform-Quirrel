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
// package org.allbinary.debug

::AndroidDebug <- class(::JObject) {
    static jclassname = "AndroidDebug";
    static jpackage = "org.allbinary.debug";
    static jinterfaces = " DebugInterface ";
    startTime = 0;
    running = false;
    bufferSize = 0;

    function initFields_AndroidDebug() {
        this.startTime = ::Long.staticGet_MAX_VALUE();
        this.running = false;
        this.bufferSize = ::jint(::jint(32 * 1024) * 1024);
    }

    function jinit_AndroidDebug_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AndroidDebug();
        return this;
    }
    

    function start_0() {
        this.setStartTime_1(::System.currentTimeMillis_0());
        ::Debug.startMethodTracing_2("trace", this.bufferSize);
        this.setRunning_1(true);
    }
    

    function stop_0() {
        this.startTime = ::Long.staticGet_MAX_VALUE();
        ::Debug.stopMethodTracing_0();
        this.setRunning_1(false);
    }
    

    function getMaxTime_0() {
        return 120000;
    }
    

    function setStartTime_1(startTime) {
        this.startTime = startTime;
    }
    

    function getStartTime_0() {
        return this.startTime;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function isRunning_0() {
        return this.running;
    }
}


