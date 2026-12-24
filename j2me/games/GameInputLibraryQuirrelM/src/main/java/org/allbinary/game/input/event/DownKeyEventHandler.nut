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

::DownKeyEventHandler <- class(::DownKeyEventHandlerBase) {
    static jclassname = "DownKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "DownKeyEventHandler"];
    playerInputIdFactory = null;

    function initFields_DownKeyEventHandler() {
        this.playerInputIdFactory = ::LocalPlayerInputIdFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::DownKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::DownKeyEventHandler);
            if (!("DownKeyEventHandler.instance" in ::jstatic)) {
                ::jstatic["DownKeyEventHandler.instance"] <- null;
                ::jstatic["DownKeyEventHandler.instance"] <- ::DownKeyEventHandler().jinit_DownKeyEventHandler_0();
            }
        }
        return ::jstatic["DownKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::DownKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::DownKeyEventHandler);
        ::jstatic["DownKeyEventHandler.instance"] <- value;
        return value;
    };
    function staticGet_instanceArray() {
        if (::DownKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::DownKeyEventHandler);
            if (!("DownKeyEventHandler.instanceArray" in ::jstatic)) {
                ::jstatic["DownKeyEventHandler.instanceArray"] <- null;
                ::jstatic["DownKeyEventHandler.instanceArray"] <- [::DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), ::DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), ::DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), ::DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), ::DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0(), ::DownKeyEventHandlerBase().jinit_DownKeyEventHandlerBase_0()];
            }
        }
        return ::jstatic["DownKeyEventHandler.instanceArray"];
    }
    function staticSet_instanceArray(value) {
        if (::DownKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::DownKeyEventHandler);
        ::jstatic["DownKeyEventHandler.instanceArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DownKeyEventHandler, ["instance", "instanceArray"]);
    }
    

    function getInstance_0() {
        return ::DownKeyEventHandler.staticGet_instance();
    }
    

    function getInstanceForDevice_1(deviceId) {
        local playerInputId = this.playerInputIdFactory.getPlayerForDevice_1(deviceId);
        return ::DownKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function getInstanceForPlayer_1(playerInputId) {
        return ::DownKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function jinit_DownKeyEventHandler_0() {
        if (::DownKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::DownKeyEventHandler);
        ::DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase_0.call(this);
        this.initFields_DownKeyEventHandler();
        return this;
    }
    

    function removeAllListeners_0() {
        ::DownKeyEventHandlerBase.removeAllListeners_0.call(this);
        for (local index = ::jint(::DownKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::DownKeyEventHandler.staticGet_instanceArray()[index].removeAllListeners_0();
        }
    }
    

    function removeListenerSingleThreaded_1(eventListenerInterface) {
        ::DownKeyEventHandlerBase.removeListenerSingleThreaded_1.call(this, eventListenerInterface);
        for (local index = ::jint(::DownKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::DownKeyEventHandler.staticGet_instanceArray()[index].removeListenerSingleThreaded_1(eventListenerInterface);
        }
    }
    

    function removeListener_1(eventListenerInterface) {
        ::DownKeyEventHandlerBase.removeListener_1.call(this, eventListenerInterface);
        for (local index = ::jint(::DownKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::DownKeyEventHandler.staticGet_instanceArray()[index].removeListener_1(eventListenerInterface);
        }
    }
}


