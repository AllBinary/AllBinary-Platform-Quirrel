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
// package org.allbinary.game.input.motion.action

::NoCompleteMotionGestureInputEventListener <- class(::CompleteMotionGestureInputEventListener) {
    static jclassname = "NoCompleteMotionGestureInputEventListener";
    static jpackage = "org.allbinary.game.input.motion.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoCompleteMotionGestureInputEventListener"];

    function initFields_NoCompleteMotionGestureInputEventListener() {
    }
    function staticGet_instance() {
        if (::NoCompleteMotionGestureInputEventListener.jclinitstate[0] != 3) {
            ::jclinit(::NoCompleteMotionGestureInputEventListener);
            if (!("NoCompleteMotionGestureInputEventListener.instance" in ::jstatic)) {
                ::jstatic["NoCompleteMotionGestureInputEventListener.instance"] <- null;
                ::jstatic["NoCompleteMotionGestureInputEventListener.instance"] <- ::NoCompleteMotionGestureInputEventListener().jinit_NoCompleteMotionGestureInputEventListener_0();
            }
        }
        return ::jstatic["NoCompleteMotionGestureInputEventListener.instance"];
    }
    function staticSet_instance(value) {
        if (::NoCompleteMotionGestureInputEventListener.jclinitstate[0] != 3) ::jclinit(::NoCompleteMotionGestureInputEventListener);
        ::jstatic["NoCompleteMotionGestureInputEventListener.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoCompleteMotionGestureInputEventListener, ["instance"]);
    }
    

    function jinit_NoCompleteMotionGestureInputEventListener_0() {
        if (::NoCompleteMotionGestureInputEventListener.jclinitstate[0] != 3) ::jclinit(::NoCompleteMotionGestureInputEventListener);
        ::CompleteMotionGestureInputEventListener.jinit_CompleteMotionGestureInputEventListener_0.call(this);
        this.initFields_NoCompleteMotionGestureInputEventListener();
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onCompleteMotionGestureInputEvent_1(completeMotionGestureInputEvent) {
    }
    

    function getInstance_0() {
        return ::NoCompleteMotionGestureInputEventListener.staticGet_instance();
    }
}


