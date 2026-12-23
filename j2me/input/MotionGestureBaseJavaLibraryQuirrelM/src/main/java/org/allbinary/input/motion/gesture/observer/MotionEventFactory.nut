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

::MotionEventFactory <- class(::JObject) {
    static jclassname = "MotionEventFactory";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " AllBinaryEventObjectFactoryInterface ";
    source = null;
    id = 0;

    function initFields_MotionEventFactory() {
        ;
        ;
    }
    function staticGet_index() {
        if (!("MotionEventFactory.index" in ::jstatic)) {
            ::jstatic["MotionEventFactory.index"] <- 0;
            ::jstatic["MotionEventFactory.index"] <- 0;
        }
        return ::jstatic["MotionEventFactory.index"];
    }
    function staticSet_index(value) {
        ::jstatic["MotionEventFactory.index"] <- value;
        return value;
    };
    

    function jinit_MotionEventFactory_2(source, id) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionEventFactory();
        this.source = source;
        this.id = id;
        ::MotionEventFactory.staticSet_index(::TouchMotionGestureFactory.getInstance_0().LAST_MOTION.getId_0());
        return this;
    }
    

    function getInstance_0() {
        local inputFactory = ::InputFactory.getInstance_0();
        local input = inputFactory.getInstanceById_1(::jint(::MotionEventFactory.staticSet_index(::jint(::MotionEventFactory.staticGet_index() + 1)) - 1));
        if ((input == inputFactory.NO_INPUT)) {
            return ::MotionGestureEvent().jinit_MotionGestureEvent_3(this.source, this.id, ::TouchMotionGestureFactory.getInstance_0().NO_MOTION);
        } else {
            return ::MotionGestureEvent().jinit_MotionGestureEvent_3(this.source, this.id, input);
        }
    }
}


