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

::NullABRunnable <- class(::ABRunnable) {
    static jclassname = "NullABRunnable";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";

    function initFields_NullABRunnable() {
    }

    function jinit_NullABRunnable_0() {
        ::ABRunnable.jinit_ABRunnable_0.call(this);
        this.initFields_NullABRunnable();
        return this;
    }
    function staticGet_instance() {
        if (!("NullABRunnable.instance" in ::jstatic)) {
            ::jstatic["NullABRunnable.instance"] <- null;
            ::jstatic["NullABRunnable.instance"] <- ::NullABRunnable().jinit_NullABRunnable_0();
        }
        return ::jstatic["NullABRunnable.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NullABRunnable.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NullABRunnable.staticGet_instance();
    }
    

    function isRunning_0() {
        return false;
    }
}


