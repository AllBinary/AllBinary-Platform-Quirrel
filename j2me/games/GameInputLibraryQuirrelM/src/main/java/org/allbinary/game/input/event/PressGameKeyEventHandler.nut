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
// package org.allbinary.game.input.event

::PressGameKeyEventHandler <- class(::BasicEventHandler) {
    static jclassname = "PressGameKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "PressGameKeyEventHandler"];
    list = null;

    function initFields_PressGameKeyEventHandler() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::PressGameKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::PressGameKeyEventHandler);
            if (!("PressGameKeyEventHandler.instance" in ::jstatic)) {
                ::jstatic["PressGameKeyEventHandler.instance"] <- null;
                ::jstatic["PressGameKeyEventHandler.instance"] <- ::PressGameKeyEventHandler().jinit_PressGameKeyEventHandler_0();
            }
        }
        return ::jstatic["PressGameKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::PressGameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::PressGameKeyEventHandler);
        ::jstatic["PressGameKeyEventHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PressGameKeyEventHandler, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PressGameKeyEventHandler.staticGet_instance();
    }
    

    function jinit_PressGameKeyEventHandler_0() {
        if (::PressGameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::PressGameKeyEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_PressGameKeyEventHandler();
        return this;
    }
    

    function addListener_1(playerGameInput) {
        if (!::jcall(this.list, "contains_1", playerGameInput)) {
            this.list.add_1(playerGameInput);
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
                local playerGameInput = this.list.objectArray[index];
                playerGameInput.onPressGameKeyEvent_1(eventObject);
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
        local pressGameKeyEventListenerInterface = (eventListenerInterface);
        pressGameKeyEventListenerInterface.onPressGameKeyEvent_1(eventObject);
    }
}


