/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion

::NoMotionEventProcessor <- class(::MotionEventProcessor) {
    static jclassname = "NoMotionEventProcessor";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoMotionEventProcessor"];

    function initFields_NoMotionEventProcessor() {
    }

    function jinit_NoMotionEventProcessor_0() {
        if (::NoMotionEventProcessor.jclinitstate[0] != 3) ::jclinit(::NoMotionEventProcessor);
        ::MotionEventProcessor.jinit_MotionEventProcessor_0.call(this);
        this.initFields_NoMotionEventProcessor();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::NoMotionEventProcessor.jclinitstate[0] != 3) {
            ::jclinit(::NoMotionEventProcessor);
            if (!("NoMotionEventProcessor.SINGLETON" in ::jstatic)) {
                ::jstatic["NoMotionEventProcessor.SINGLETON"] <- null;
                ::jstatic["NoMotionEventProcessor.SINGLETON"] <- ::MotionEventProcessor().jinit_MotionEventProcessor_0();
            }
        }
        return ::jstatic["NoMotionEventProcessor.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NoMotionEventProcessor.jclinitstate[0] != 3) ::jclinit(::NoMotionEventProcessor);
        ::jstatic["NoMotionEventProcessor.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoMotionEventProcessor, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NoMotionEventProcessor.staticGet_SINGLETON();
    }
}


