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
// package org.allbinary.emulator.swt

::SWTRunnableProcessor <- class(::SWTProcessor) {
    static jclassname = "SWTRunnableProcessor";
    static jpackage = "org.allbinary.emulator.swt";
    static jinterfaces = " ";

    function initFields_SWTRunnableProcessor() {
    }
    function staticGet_instanceR() {
        if (!("SWTRunnableProcessor.instanceR" in ::jstatic)) {
            ::jstatic["SWTRunnableProcessor.instanceR"] <- null;
            ::jstatic["SWTRunnableProcessor.instanceR"] <- ::SWTRunnableProcessor().jinit_SWTRunnableProcessor_0();
        }
        return ::jstatic["SWTRunnableProcessor.instanceR"];
    }
    function staticSet_instanceR(value) {
        ::jstatic["SWTRunnableProcessor.instanceR"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::SWTRunnableProcessor.staticGet_instanceR();
    }
    

    function jinit_SWTRunnableProcessor_0() {
        ::SWTProcessor.jinit_SWTProcessor_0.call(this);
        this.initFields_SWTRunnableProcessor();
        return this;
    }
    

    function process_1(display) {
        if (display != null && !::jinstanceof(display, "EclipseDisplay")) return ::SWTProcessor.process_1.call(this, display);
        this.runnable.run_0();
    }
}


