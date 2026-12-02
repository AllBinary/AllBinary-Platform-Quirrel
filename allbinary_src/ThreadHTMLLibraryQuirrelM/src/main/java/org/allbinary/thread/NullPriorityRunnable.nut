/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullPriorityRunnable <- class(::JObject) {
    static jclassname = "NullPriorityRunnable";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " PriorityRunnable ";

    function initFields_NullPriorityRunnable() {
    }

    function jinit_NullPriorityRunnable_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullPriorityRunnable();
        return this;
    }
    

    function getPriority_0() {
        return 0;
    }
    

    function isDone_0() {
        return true;
    }
    

    function reset_0() {
    }
    

    function run_0() {
    }
}


