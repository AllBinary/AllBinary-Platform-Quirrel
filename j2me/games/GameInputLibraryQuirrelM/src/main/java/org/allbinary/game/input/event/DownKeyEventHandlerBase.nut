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

::DownKeyEventHandlerBase <- class(::BasicEventHandler) {
    static jclassname = "DownKeyEventHandlerBase";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    list = null;

    function initFields_DownKeyEventHandlerBase() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_TOTAL_LISTENERS() {
        if (!("DownKeyEventHandlerBase.TOTAL_LISTENERS" in ::jstatic)) {
            ::jstatic["DownKeyEventHandlerBase.TOTAL_LISTENERS"] <- null;
            ::jstatic["DownKeyEventHandlerBase.TOTAL_LISTENERS"] <- " Total PlayerGameInput Listeners: ";
        }
        return ::jstatic["DownKeyEventHandlerBase.TOTAL_LISTENERS"];
    }
    function staticSet_TOTAL_LISTENERS(value) {
        ::jstatic["DownKeyEventHandlerBase.TOTAL_LISTENERS"] <- value;
        return value;
    };
    function staticGet_LISTENER_LABEL() {
        if (!("DownKeyEventHandlerBase.LISTENER_LABEL" in ::jstatic)) {
            ::jstatic["DownKeyEventHandlerBase.LISTENER_LABEL"] <- null;
            ::jstatic["DownKeyEventHandlerBase.LISTENER_LABEL"] <- " PlayerGameInput Listener: ";
        }
        return ::jstatic["DownKeyEventHandlerBase.LISTENER_LABEL"];
    }
    function staticSet_LISTENER_LABEL(value) {
        ::jstatic["DownKeyEventHandlerBase.LISTENER_LABEL"] <- value;
        return value;
    };
    

    function jinit_DownKeyEventHandlerBase_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_DownKeyEventHandlerBase();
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
    

    function removeListenerSingleThreaded_1(eventListenerInterface) {
        this.list.remove_1(eventListenerInterface);
        ::BasicEventHandler.removeListenerSingleThreaded_1.call(this, eventListenerInterface);
    }
    

    function removeListener_1(eventListenerInterface) {
        this.list.remove_1(eventListenerInterface);
        ::BasicEventHandler.removeListener_1.call(this, eventListenerInterface);
    }
    

    function fireEventI_1(eventObject) {
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local playerGameInput = this.list.objectArray[index];
                playerGameInput.onDownKey_1(eventObject);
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
        local index = 0;
        local eventListenerInterface = null;
        while ((index < this.eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = this.eventListenerInterfaceList.get_1(index);
                this.processI_2(eventObject, eventListenerInterface);
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught1;
                }
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function fireEventForGameKeyEvent_1(eventObject) {
        local size = this.list.size_0();
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local playerGameInput = this.list.objectArray[index];
                playerGameInput.onDownKeyEvent_1(eventObject);
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught2;
                }
            }
        }
        local index = 0;
        local eventListenerInterface = null;
        while ((index < this.eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = this.eventListenerInterfaceList.get_1(index);
                this.processEvent_2(eventObject, eventListenerInterface);
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught3;
                }
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function processI_2(eventObject, eventListenerInterface) {
        local downKeyEventListenerInterface = eventListenerInterface;
        downKeyEventListenerInterface.onDownKey_1(eventObject);
    }
    

    function processEvent_2(eventObject, eventListenerInterface) {
        local downKeyEventListenerInterface = eventListenerInterface;
        downKeyEventListenerInterface.onDownKeyEvent_1(eventObject);
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::BasicEventHandler.toString_0.call(this));
        stringBuffer.append_1(::DownKeyEventHandlerBase.staticGet_TOTAL_LISTENERS());
        stringBuffer.appendint_1(this.list.size_0());
        local eventListenerInterface = null;
        for (local index = 0; (index < this.list.size_0()); index++) {
            try {
                eventListenerInterface = this.list.get_1(index);
                stringBuffer.append_1(::DownKeyEventHandlerBase.staticGet_LISTENER_LABEL());
                stringBuffer.append_1(::jcall(eventListenerInterface, "toString_0"));
            } catch (jcaught4v) {
                local jcaught4 = ::jcatch(jcaught4v);
                if (::jinstanceof(jcaught4, "Exception")) {
                    local e = jcaught4;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
                } else {
                    throw jcaught4;
                }
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


