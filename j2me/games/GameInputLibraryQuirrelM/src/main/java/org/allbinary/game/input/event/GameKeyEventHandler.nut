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

::GameKeyEventHandler <- class(::JObject) {
    static jclassname = "GameKeyEventHandler";
    static jpackage = "org.allbinary.game.input.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyEventHandler"];
    logUtil = null;
    commonStrings = null;
    pressGameKeyEventHandler = null;
    upGameKeyEventHandler = null;
    downGameKeyEventHandler = null;

    function initFields_GameKeyEventHandler() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.pressGameKeyEventHandler = ::PressGameKeyEventHandler.getInstance_0();
        this.upGameKeyEventHandler = ::UpGameKeyEventHandler.getInstance_0();
        this.downGameKeyEventHandler = ::DownGameKeyEventHandler.getInstance_0();
    }

    function jinit_GameKeyEventHandler_0() {
        if (::GameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::GameKeyEventHandler);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameKeyEventHandler();
        return this;
    }
    function staticGet_instance() {
        if (::GameKeyEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyEventHandler);
            if (!("GameKeyEventHandler.instance" in ::jstatic)) {
                ::jstatic["GameKeyEventHandler.instance"] <- null;
                ::jstatic["GameKeyEventHandler.instance"] <- ::GameKeyEventHandler().jinit_GameKeyEventHandler_0();
            }
        }
        return ::jstatic["GameKeyEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::GameKeyEventHandler.jclinitstate[0] != 3) ::jclinit(::GameKeyEventHandler);
        ::jstatic["GameKeyEventHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyEventHandler, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameKeyEventHandler.staticGet_instance();
    }
    

    function removeAllListeners_0() {
        this.pressGameKeyEventHandler.removeAllListeners_0();
        this.upGameKeyEventHandler.removeAllListeners_0();
        this.downGameKeyEventHandler.removeAllListeners_0();
    }
    

    function addListenerForPlayer_2(eventListenerInterface, playerInputId) {
        this.logUtil.putF_3(::jcall(eventListenerInterface, "toString_0"), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded_1(eventListenerInterface);
        this.upGameKeyEventHandler.getInstanceForPlayer_1(playerInputId).addListenerSingleThreaded_1(eventListenerInterface);
        this.downGameKeyEventHandler.getInstanceForPlayer_1(playerInputId).addListenerSingleThreaded_1(eventListenerInterface);
    }
    

    function addListener_1(eventListenerInterface) {
        this.logUtil.putF_3(::jcall(eventListenerInterface, "toString_0"), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded_1(eventListenerInterface);
        this.upGameKeyEventHandler.addListenerSingleThreaded_1(eventListenerInterface);
        this.downGameKeyEventHandler.addListenerSingleThreaded_1(eventListenerInterface);
    }
    

    function removeListener_1(eventListenerInterface) {
        this.logUtil.putF_3(::jcall(eventListenerInterface, "toString_0"), this, this.commonStrings.REMOVE_LISTENER);
        this.pressGameKeyEventHandler.removeListenerSingleThreaded_1(eventListenerInterface);
        this.upGameKeyEventHandler.removeListenerSingleThreaded_1(eventListenerInterface);
        this.downGameKeyEventHandler.removeListenerSingleThreaded_1(eventListenerInterface);
    }
}


