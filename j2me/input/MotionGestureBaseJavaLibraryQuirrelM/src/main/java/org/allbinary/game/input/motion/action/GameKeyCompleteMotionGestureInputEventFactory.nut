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

::GameKeyCompleteMotionGestureInputEventFactory <- class(::JObject) {
    static jclassname = "GameKeyCompleteMotionGestureInputEventFactory";
    static jpackage = "org.allbinary.game.input.motion.action";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyCompleteMotionGestureInputEventFactory"];
    logUtil = null;
    eventList = null;

    function initFields_GameKeyCompleteMotionGestureInputEventFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.eventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_GameKeyCompleteMotionGestureInputEventFactory_0() {
        if (::GameKeyCompleteMotionGestureInputEventFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyCompleteMotionGestureInputEventFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameKeyCompleteMotionGestureInputEventFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::GameKeyCompleteMotionGestureInputEventFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyCompleteMotionGestureInputEventFactory);
            if (!("GameKeyCompleteMotionGestureInputEventFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["GameKeyCompleteMotionGestureInputEventFactory.SINGLETON"] <- null;
                ::jstatic["GameKeyCompleteMotionGestureInputEventFactory.SINGLETON"] <- ::GameKeyCompleteMotionGestureInputEventFactory().jinit_GameKeyCompleteMotionGestureInputEventFactory_0();
            }
        }
        return ::jstatic["GameKeyCompleteMotionGestureInputEventFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GameKeyCompleteMotionGestureInputEventFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyCompleteMotionGestureInputEventFactory);
        ::jstatic["GameKeyCompleteMotionGestureInputEventFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyCompleteMotionGestureInputEventFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GameKeyCompleteMotionGestureInputEventFactory.staticGet_SINGLETON();
    }
    

    function add_1(gameKeyCompleteMotionGestureInputEvent) {
        this.eventList.add_1(gameKeyCompleteMotionGestureInputEvent);
    }
    

    function updateAll_0() {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).appendint_1(this.eventList.size_0()), "toString_0"), this, "updateAll");
        for (local index = ::jint(this.eventList.size_0() - 1); (index >= 0); index--) {
            local gameKeyCompleteMotionGestureInputEvent = this.eventList.objectArray[index];
            gameKeyCompleteMotionGestureInputEvent.update_0();
        }
    }
}


