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

::DownGameKeyEventHandler <- class(::DownGameKeyEventHandlerBase) {
    static jclassname = "DownGameKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "DownGameKeyEventHandler"];
    playerInputIdFactory = null;

    function initFields_DownGameKeyEventHandler() {
        this.playerInputIdFactory = ::LocalPlayerInputIdFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::DownGameKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::DownGameKeyEventHandler);
            if (!("DownGameKeyEventHandler.instance" in ::jstatic)) {
                ::jstatic["DownGameKeyEventHandler.instance"] <- null;
                ::jstatic["DownGameKeyEventHandler.instance"] <- ::DownGameKeyEventHandler().jinit_DownGameKeyEventHandler_0();
            }
        }
        return ::jstatic["DownGameKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::DownGameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::DownGameKeyEventHandler);
        ::jstatic["DownGameKeyEventHandler.instance"] <- value;
        return value;
    };
    function staticGet_instanceArray() {
        if (::DownGameKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::DownGameKeyEventHandler);
            if (!("DownGameKeyEventHandler.instanceArray" in ::jstatic)) {
                ::jstatic["DownGameKeyEventHandler.instanceArray"] <- null;
                ::jstatic["DownGameKeyEventHandler.instanceArray"] <- [::DownGameKeyEventHandlerBase().jinit_DownGameKeyEventHandlerBase_0(), ::DownGameKeyEventHandlerBase().jinit_DownGameKeyEventHandlerBase_0(), ::DownGameKeyEventHandlerBase().jinit_DownGameKeyEventHandlerBase_0(), ::DownGameKeyEventHandlerBase().jinit_DownGameKeyEventHandlerBase_0(), ::DownGameKeyEventHandlerBase().jinit_DownGameKeyEventHandlerBase_0(), ::DownGameKeyEventHandlerBase().jinit_DownGameKeyEventHandlerBase_0()];
            }
        }
        return ::jstatic["DownGameKeyEventHandler.instanceArray"];
    }
    function staticSet_instanceArray(value) {
        if (::DownGameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::DownGameKeyEventHandler);
        ::jstatic["DownGameKeyEventHandler.instanceArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DownGameKeyEventHandler, ["instance", "instanceArray"]);
    }
    

    function getInstance_0() {
        return ::DownGameKeyEventHandler.staticGet_instance();
    }
    

    function getInstanceForDevice_1(deviceId) {
        local playerInputId = this.playerInputIdFactory.getPlayerForDevice_1(deviceId);
        return ::DownGameKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function getInstanceForPlayer_1(playerInputId) {
        return ::DownGameKeyEventHandler.staticGet_instanceArray()[playerInputId];
    }
    

    function jinit_DownGameKeyEventHandler_0() {
        if (::DownGameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::DownGameKeyEventHandler);
        ::DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase_0.call(this);
        this.initFields_DownGameKeyEventHandler();
        return this;
    }
    

    function removeAllListeners_0() {
        ::DownGameKeyEventHandlerBase.removeAllListeners_0.call(this);
        for (local index = ::jint(::DownGameKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::DownGameKeyEventHandler.staticGet_instanceArray()[index].removeAllListeners_0();
        }
    }
    

    function removeListenerSingleThreaded_1(eventListenerInterface) {
        ::DownGameKeyEventHandlerBase.removeListenerSingleThreaded_1.call(this, eventListenerInterface);
        for (local index = ::jint(::DownGameKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::DownGameKeyEventHandler.staticGet_instanceArray()[index].removeListenerSingleThreaded_1(eventListenerInterface);
        }
    }
    

    function removeListener_1(eventListenerInterface) {
        ::DownGameKeyEventHandlerBase.removeListener_1.call(this, eventListenerInterface);
        for (local index = ::jint(::DownGameKeyEventHandler.staticGet_instanceArray().len() - 1); (index >= 0); index--) {
            ::DownGameKeyEventHandler.staticGet_instanceArray()[index].removeListener_1(eventListenerInterface);
        }
    }
}


