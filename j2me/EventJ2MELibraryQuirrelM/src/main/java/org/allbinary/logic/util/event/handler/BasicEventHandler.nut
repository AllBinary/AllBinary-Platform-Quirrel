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
// package org.allbinary.logic.util.event.handler

::BasicEventHandler <- class(::JObject) {
    static jclassname = "BasicEventHandler";
    static jpackage = "org.allbinary.logic.util.event.handler";
    static jinterfaces = " BasicEventHandlerInterface ";
    logUtil = null;
    commonStrings = null;
    eventStrings = null;
    eventListenerInterfaceList = null;

    function initFields_BasicEventHandler() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.eventStrings = ::EventStrings.getInstance_0();
        ;
    }
    

    function jinit_BasicEventHandler_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicEventHandler();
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
            this.addListenerInterface_1(eventListenerInterface);
        }
    }
    

    function removeListeners_1(vector) {
        local eventListenerInterface = null;
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            eventListenerInterface = vector.get_1(index);
            this.removeListener_1(eventListenerInterface);
        }
    }
    

    function addListenerSingleThreaded_1(eventListenerInterface) {
        if (!::jcall(this.eventListenerInterfaceList, "contains_1", eventListenerInterface)) {
            this.eventListenerInterfaceList.add_1(eventListenerInterface);
        }
    }
    

    function addListenerInterface_1(eventListenerInterface) {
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
    

    function fireEvent_1(eventObject) {
        local eventListenerInterface = null;
        local index = 0;
        while ((index < this.eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = this.eventListenerInterfaceList.get_1(index);
                this.process_2(eventObject, eventListenerInterface);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.eventStrings.FIRE_EVENT, e);
                } else {
                    throw jcaught0;
                }
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function process_2(eventObject, eventListenerInterface) {
        eventListenerInterface.onEvent_1(eventObject);
    }
    

    function getEventListenerInterfaceListP_0() {
        return this.eventListenerInterfaceList;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.eventStrings.TOTAL_LISTENERS);
        stringBuffer.appendint_1(this.eventListenerInterfaceList.size_0());
        local eventListenerInterface = null;
        local index = 0;
        while ((index < this.eventListenerInterfaceList.size_0())) {
            try {
                eventListenerInterface = this.eventListenerInterfaceList.get_1(index);
                stringBuffer.append_1(this.eventStrings.LISTENER_LABEL);
                stringBuffer.append_1(::jcall(eventListenerInterface, "toString_0"));
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
                } else {
                    throw jcaught1;
                }
            }
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


