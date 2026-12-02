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
// package org.allbinary.input.motion.gesture.observer

::MotionEventCircularPool <- class(::JObject) {
    static jclassname = "MotionEventCircularPool";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " ";
    MIN = 0;
    eventPool = null;

    function initFields_MotionEventCircularPool() {
        this.MIN = ::TouchMotionGestureFactory.getInstance_0().LAST_MOTION.getId_0();
        this.eventPool = ::AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(::jint((::jint(::InputFactory.getInstance_0().MAX - 1)) - this.MIN));
    }
    

    function createPool_1(id) {
        return ::MotionEventCircularPool().jinit_MotionEventCircularPool_1(id);
    }
    

    function jinit_MotionEventCircularPool_1(id) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionEventCircularPool();
        this.eventPool.initAllBinaryEventCircularPool_1(::MotionEventFactory().jinit_MotionEventFactory_2(this.eventPool, id));
        return this;
    }
    

    function getInstance_1(motionGestureInput) {
        return this.eventPool.getInstance_1(::jint(motionGestureInput.getId_0() - this.MIN));
    }
}


