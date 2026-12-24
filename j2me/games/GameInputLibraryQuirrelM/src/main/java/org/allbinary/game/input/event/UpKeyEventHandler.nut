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

::UpKeyEventHandler <- class(::UpKeyEventHandlerBase) {
    static jclassname = "UpKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "UpKeyEventHandler"];
    playerInputIdFactory = null;

    function initFields_UpKeyEventHandler() {
        this.playerInputIdFactory = ::LocalPlayerInputIdFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::UpKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::UpKeyEventHandler);
            if (!("UpKeyEventHandler.instance" in ::jstatic)) {
                ::jstatic["UpKeyEventHandler.instance"] <- null;
                ::jstatic["UpKeyEventHandler.instance"] <- ::UpKeyEventHandler().jinit_UpKeyEventHandler_0();
            }
        }
        return ::jstatic["UpKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::UpKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::UpKeyEventHandler);
        ::jstatic["UpKeyEventHandler.instance"] <- value;
        return value;
    };
    function staticGet_instanceArray() {
        if (::UpKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::UpKeyEventHandler);
            if (!("UpKeyEventHandler.instanceArray" in ::jstatic)) {
                ::jstatic["UpKeyEventHandler.instanceArray"] <- null;
                ::jstatic["UpKeyEventHandler.instanceArray"] <- [::UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), ::UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), ::UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), ::UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), ::UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0(), ::UpKeyEventHandlerBase().jinit_UpKeyEventHandlerBase_0()];
            }
        }
        return ::jstatic["UpKeyEventHandler.instanceArray"];
    }
    function staticSet_instanceArray(value) {
        if (::UpKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::UpKeyEventHandler);
        ::jstatic["UpKeyEventHandler.instanceArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UpKeyEventHandler, ["instance", "instanceArray"]);
    }
    

    function getInstance_0() {
        return ::UpKeyEventHandler.staticGet_instance();
    }
    

    function getInstanceForDevice_1(deviceId) {
        local playerInputId = this.playerInputIdFactory.getPlayerForDevice_1(deviceId);
        return ::UpKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function getInstanceForPlayer_1(playerInputId) {
        return ::UpKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function jinit_UpKeyEventHandler_0() {
        if (::UpKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::UpKeyEventHandler);
        ::UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase_0.call(this);
        this.initFields_UpKeyEventHandler();
        return this;
    }
    

    function removeAllListeners_0() {
        ::UpKeyEventHandlerBase.removeAllListeners_0.call(this);
        for (local index = ::jint(::UpKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::UpKeyEventHandler.staticGet_instanceArray()[index].removeAllListeners_0();
        }
    }
    

    function removeListenerSingleThreaded_1(eventListenerInterface) {
        ::UpKeyEventHandlerBase.removeListenerSingleThreaded_1.call(this, eventListenerInterface);
        for (local index = ::jint(::UpKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::UpKeyEventHandler.staticGet_instanceArray()[index].removeListenerSingleThreaded_1(eventListenerInterface);
        }
    }
    

    function removeListener_1(eventListenerInterface) {
        ::UpKeyEventHandlerBase.removeListener_1.call(this, eventListenerInterface);
        for (local index = ::jint(::UpKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::UpKeyEventHandler.staticGet_instanceArray()[index].removeListener_1(eventListenerInterface);
        }
    }
}


