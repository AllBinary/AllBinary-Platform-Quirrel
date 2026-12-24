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
// package org.allbinary.game.input.event

::RawKeyEventHandler <- class(::JObject) {
    static jclassname = "RawKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "RawKeyEventHandler"];
    logUtil = null;
    eventListenerInterfaceList = null;

    function initFields_RawKeyEventHandler() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_instance() {
        if (::RawKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::RawKeyEventHandler);
            if (!("RawKeyEventHandler.instance" in ::jstatic)) {
                ::jstatic["RawKeyEventHandler.instance"] <- null;
                ::jstatic["RawKeyEventHandler.instance"] <- ::RawKeyEventHandler().jinit_RawKeyEventHandler_0();
            }
        }
        return ::jstatic["RawKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::RawKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::RawKeyEventHandler);
        ::jstatic["RawKeyEventHandler.instance"] <- value;
        return value;
    };
    function staticGet_TOTAL_LISTENERS() {
        if (!("RawKeyEventHandler.TOTAL_LISTENERS" in ::jstatic)) ::jstatic["RawKeyEventHandler.TOTAL_LISTENERS"] <- "Total Listeners: ";
        return ::jstatic["RawKeyEventHandler.TOTAL_LISTENERS"];
    }
    function staticSet_TOTAL_LISTENERS(value) {
        if (::RawKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::RawKeyEventHandler);
        ::jstatic["RawKeyEventHandler.TOTAL_LISTENERS"] <- value;
        return value;
    };
    function staticGet_LISTENER_LABEL() {
        if (!("RawKeyEventHandler.LISTENER_LABEL" in ::jstatic)) ::jstatic["RawKeyEventHandler.LISTENER_LABEL"] <- " Listener: ";
        return ::jstatic["RawKeyEventHandler.LISTENER_LABEL"];
    }
    function staticSet_LISTENER_LABEL(value) {
        if (::RawKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::RawKeyEventHandler);
        ::jstatic["RawKeyEventHandler.LISTENER_LABEL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RawKeyEventHandler, ["instance", "TOTAL_LISTENERS", "LISTENER_LABEL"]);
    }
    

    function getInstance_0() {
        return ::RawKeyEventHandler.staticGet_instance();
    }
    

    function jinit_RawKeyEventHandler_0() {
        if (::RawKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::RawKeyEventHandler);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RawKeyEventHandler();
        this.eventListenerInterfaceList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function removeAllListeners_0() {
        this.eventListenerInterfaceList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function addListeners_1(vector) {
        local eventListenerInterface = null;
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            eventListenerInterface = vector.get_1(index);
            this.addListener_1(eventListenerInterface);
        }
    }
    

    function addListenerSingleThreaded_1(eventListenerInterface) {
        if (!::jcall(this.eventListenerInterfaceList, "contains_1", eventListenerInterface)) {
            this.eventListenerInterfaceList.add_1(eventListenerInterface);
        }
    }
    

    function addListener_1(eventListenerInterface) {
        if (!::jcall(this.eventListenerInterfaceList, "contains_1", eventListenerInterface)) {
            this.eventListenerInterfaceList.add_1(eventListenerInterface);
        }
    }
    

    function removeListenerSingleThreaded_1(eventListenerInterface) {
        this.eventListenerInterfaceList.remove_1(eventListenerInterface);
    }
    

    function removeListener_1(eventListenerInterface) {
        this.eventListenerInterfaceList.remove_1(eventListenerInterface);
    }
    

    function fireEvent_3(keyCode, deviceId, repeated) {
        local eventListenerInterface = null;
        local index = 0;
        while ((index < this.eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = this.eventListenerInterfaceList.get_1(index);
                this.process_4(keyCode, deviceId, repeated, eventListenerInterface);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, ::EventStrings.getInstance_0().FIRE_EVENT, e);
                } else {
                    throw jcaught0;
                }
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function process_4(keyCode, deviceId, repeated, eventListenerInterface) {
        eventListenerInterface.onEventRaw_3(keyCode, deviceId, repeated);
    }
    

    function getEventListenerInterfaceListP_0() {
        return this.eventListenerInterfaceList;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::RawKeyEventHandler.staticGet_TOTAL_LISTENERS());
        stringBuffer.appendint_1(this.eventListenerInterfaceList.size_0());
        local eventListenerInterface = null;
        local index = 0;
        while ((index < this.eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = this.eventListenerInterfaceList.get_1(index);
                stringBuffer.append_1(::RawKeyEventHandler.staticGet_LISTENER_LABEL());
                stringBuffer.append_1(::jcall(eventListenerInterface, "toString_0"));
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
                } else {
                    throw jcaught1;
                }
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


