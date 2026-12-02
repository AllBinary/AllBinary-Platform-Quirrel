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

::UpGameKeyEventHandler <- class(::UpGameKeyEventHandlerBase) {
    static jclassname = "UpGameKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    playerInputIdFactory = null;

    function initFields_UpGameKeyEventHandler() {
        this.playerInputIdFactory = ::LocalPlayerInputIdFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (!("UpGameKeyEventHandler.instance" in ::jstatic)) {
            ::jstatic["UpGameKeyEventHandler.instance"] <- null;
            ::jstatic["UpGameKeyEventHandler.instance"] <- ::UpGameKeyEventHandler().jinit_UpGameKeyEventHandler_0();
        }
        return ::jstatic["UpGameKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["UpGameKeyEventHandler.instance"] <- value;
        return value;
    };
    function staticGet_instanceArray() {
        if (!("UpGameKeyEventHandler.instanceArray" in ::jstatic)) {
            ::jstatic["UpGameKeyEventHandler.instanceArray"] <- null;
            ::jstatic["UpGameKeyEventHandler.instanceArray"] <- [::UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), ::UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), ::UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), ::UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), ::UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0(), ::UpGameKeyEventHandlerBase().jinit_UpGameKeyEventHandlerBase_0()];
        }
        return ::jstatic["UpGameKeyEventHandler.instanceArray"];
    }
    function staticSet_instanceArray(value) {
        ::jstatic["UpGameKeyEventHandler.instanceArray"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::UpGameKeyEventHandler.staticGet_instance();
    }
    

    function getInstanceForDevice_1(deviceId) {
        local playerInputId = this.playerInputIdFactory.getPlayerForDevice_1(deviceId);
        return ::UpGameKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function getInstanceForPlayer_1(playerInputId) {
        return ::UpGameKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function jinit_UpGameKeyEventHandler_0() {
        ::UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase_0.call(this);
        this.initFields_UpGameKeyEventHandler();
        return this;
    }
    

    function removeAllListeners_0() {
        ::UpGameKeyEventHandlerBase.removeAllListeners_0.call(this);
        for (local index = ::jint(::UpGameKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::UpGameKeyEventHandler.staticGet_instanceArray()[index].removeAllListeners_0();
        }
    }
    

    function removeListenerSingleThreaded_1(eventListenerInterface) {
        ::UpGameKeyEventHandlerBase.removeListenerSingleThreaded_1.call(this, eventListenerInterface);
        for (local index = ::jint(::UpGameKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::UpGameKeyEventHandler.staticGet_instanceArray()[index].removeListenerSingleThreaded_1(eventListenerInterface);
        }
    }
    

    function removeListener_1(eventListenerInterface) {
        ::UpGameKeyEventHandlerBase.removeListener_1.call(this, eventListenerInterface);
        for (local index = ::jint(::UpGameKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::UpGameKeyEventHandler.staticGet_instanceArray()[index].removeListener_1(eventListenerInterface);
        }
    }
}


