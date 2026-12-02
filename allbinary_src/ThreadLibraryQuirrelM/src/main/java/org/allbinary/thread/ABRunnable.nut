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
// package org.allbinary.thread

::ABRunnable <- class(::JObject) {
    static jclassname = "ABRunnable";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " RunnableInterface ";
    running = false;

    function initFields_ABRunnable() {
        this.running = false;
    }

    function jinit_ABRunnable_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ABRunnable();
        return this;
    }
    

    function setThread_1(thread) {
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function run_0() {
    }
    

    function getType_0() {
        return ::jint(-1);
    }
}


