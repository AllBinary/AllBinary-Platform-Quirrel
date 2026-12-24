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
// package org.allbinary.game.input

::CompleteMotionGestureInputEventHandler <- class(::BasicEventHandler) {
    static jclassname = "CompleteMotionGestureInputEventHandler";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "CompleteMotionGestureInputEventHandler"];
    list = null;

    function initFields_CompleteMotionGestureInputEventHandler() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_SINGLETON() {
        if (::CompleteMotionGestureInputEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::CompleteMotionGestureInputEventHandler);
            if (!("CompleteMotionGestureInputEventHandler.SINGLETON" in ::jstatic)) {
                ::jstatic["CompleteMotionGestureInputEventHandler.SINGLETON"] <- null;
                ::jstatic["CompleteMotionGestureInputEventHandler.SINGLETON"] <- ::CompleteMotionGestureInputEventHandler().jinit_CompleteMotionGestureInputEventHandler_0();
            }
        }
        return ::jstatic["CompleteMotionGestureInputEventHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::CompleteMotionGestureInputEventHandler.jclinitstate[0] != 3) ::jclinit(::CompleteMotionGestureInputEventHandler);
        ::jstatic["CompleteMotionGestureInputEventHandler.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CompleteMotionGestureInputEventHandler, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::CompleteMotionGestureInputEventHandler.staticGet_SINGLETON();
    }
    

    function jinit_CompleteMotionGestureInputEventHandler_0() {
        if (::CompleteMotionGestureInputEventHandler.jclinitstate[0] != 3) ::jclinit(::CompleteMotionGestureInputEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_CompleteMotionGestureInputEventHandler();
        return this;
    }
    

    function addListener_1(completeMotionGestureInputEventListener) {
        if (!::jcall(this.list, "contains_1", completeMotionGestureInputEventListener)) {
            this.list.add_1(completeMotionGestureInputEventListener);
        }
    }
    

    function removeAllListeners_0() {
        this.list.clear_0();
        ::BasicEventHandler.removeAllListeners_0.call(this);
    }
    

    function removeListener_1(eventListenerInterface) {
        this.list.remove_1(eventListenerInterface);
        ::BasicEventHandler.removeListener_1.call(this, eventListenerInterface);
    }
    

    function fireEvent_1(eventObject) {
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local completeMotionGestureInputEventListener = this.list.objectArray[index];
                completeMotionGestureInputEventListener.onCompleteMotionGestureInputEvent_1(eventObject);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught0;
                }
            }
        }
        ::BasicEventHandler.fireEvent_1.call(this, eventObject);
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local completeMotionGestureInputEventListenerInterface = eventListenerInterface;
        completeMotionGestureInputEventListenerInterface.onCompleteMotionGestureInputEvent_1(eventObject);
    }
}


