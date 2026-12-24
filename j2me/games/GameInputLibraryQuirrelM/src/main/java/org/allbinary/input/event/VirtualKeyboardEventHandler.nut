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
// package org.allbinary.input.event

::VirtualKeyboardEventHandler <- class(::BasicEventHandler) {
    static jclassname = "VirtualKeyboardEventHandler";
    static jpackage = "org.allbinary.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "VirtualKeyboardEventHandler"];
    SHOW_EVENT = null;
    HIDE_EVENT = null;

    function initFields_VirtualKeyboardEventHandler() {
        this.SHOW_EVENT = ::VirtualKeyboardEvent().jinit_VirtualKeyboardEvent_1(::BooleanFactory.getInstance_0().TRUE);
        this.HIDE_EVENT = ::VirtualKeyboardEvent().jinit_VirtualKeyboardEvent_1(::BooleanFactory.getInstance_0().FALSE);
    }
    function staticGet_gameKeyEventHandler() {
        if (::VirtualKeyboardEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::VirtualKeyboardEventHandler);
            if (!("VirtualKeyboardEventHandler.gameKeyEventHandler" in ::jstatic)) {
                ::jstatic["VirtualKeyboardEventHandler.gameKeyEventHandler"] <- null;
                ::jstatic["VirtualKeyboardEventHandler.gameKeyEventHandler"] <- ::VirtualKeyboardEventHandler().jinit_VirtualKeyboardEventHandler_0();
            }
        }
        return ::jstatic["VirtualKeyboardEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        if (::VirtualKeyboardEventHandler.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardEventHandler);
        ::jstatic["VirtualKeyboardEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VirtualKeyboardEventHandler, ["gameKeyEventHandler"]);
    }
    

    function jinit_VirtualKeyboardEventHandler_0() {
        if (::VirtualKeyboardEventHandler.jclinitstate[0] != 3) ::jclinit(::VirtualKeyboardEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_VirtualKeyboardEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::VirtualKeyboardEventHandler.staticGet_gameKeyEventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local virtualKeyboardEventListenerInterface = eventListenerInterface;
        virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent_1(eventObject);
    }
    

    function open_0() {
        try {
            ::Thread.sleep_1(120);
            this.fireEvent_1(this.SHOW_EVENT);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "open", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function close_0() {
        try {
            ::Thread.sleep_1(120);
            this.fireEvent_1(this.HIDE_EVENT);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            } else {
                throw jcaught1;
            }
        }
    }
}


