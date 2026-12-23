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

::UpGameKeyEventHandlerBase <- class(::BasicEventHandler) {
    static jclassname = "UpGameKeyEventHandlerBase";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    list = null;

    function initFields_UpGameKeyEventHandlerBase() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_TOTAL_LISTENERS() {
        if (!("UpGameKeyEventHandlerBase.TOTAL_LISTENERS" in ::jstatic)) {
            ::jstatic["UpGameKeyEventHandlerBase.TOTAL_LISTENERS"] <- null;
            ::jstatic["UpGameKeyEventHandlerBase.TOTAL_LISTENERS"] <- " Total PlayerGameInput Listeners: ";
        }
        return ::jstatic["UpGameKeyEventHandlerBase.TOTAL_LISTENERS"];
    }
    function staticSet_TOTAL_LISTENERS(value) {
        ::jstatic["UpGameKeyEventHandlerBase.TOTAL_LISTENERS"] <- value;
        return value;
    };
    function staticGet_LISTENER_LABEL() {
        if (!("UpGameKeyEventHandlerBase.LISTENER_LABEL" in ::jstatic)) {
            ::jstatic["UpGameKeyEventHandlerBase.LISTENER_LABEL"] <- null;
            ::jstatic["UpGameKeyEventHandlerBase.LISTENER_LABEL"] <- " PlayerGameInput Listener: ";
        }
        return ::jstatic["UpGameKeyEventHandlerBase.LISTENER_LABEL"];
    }
    function staticSet_LISTENER_LABEL(value) {
        ::jstatic["UpGameKeyEventHandlerBase.LISTENER_LABEL"] <- value;
        return value;
    };
    

    function jinit_UpGameKeyEventHandlerBase_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_UpGameKeyEventHandlerBase();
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
    

    function fireEvent_1(eventObject) {
        for (local index = this.list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            try {
                local playerGameInput = this.list.objectArray[index];
                playerGameInput.onUpGameKeyEvent_1(eventObject);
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
        local upGameKeyEventListenerInterface = eventListenerInterface;
        upGameKeyEventListenerInterface.onUpGameKeyEvent_1(eventObject);
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local size = this.list.size_0();
        stringBuffer.append_1(::BasicEventHandler.toString_0.call(this));
        stringBuffer.append_1(::UpGameKeyEventHandlerBase.staticGet_TOTAL_LISTENERS());
        stringBuffer.appendint_1(size);
        for (local index = 0; (index < size); index++) {
            try {
                local eventListenerInterface = this.list.get_1(index);
                stringBuffer.append_1(::UpGameKeyEventHandlerBase.staticGet_LISTENER_LABEL());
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
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


