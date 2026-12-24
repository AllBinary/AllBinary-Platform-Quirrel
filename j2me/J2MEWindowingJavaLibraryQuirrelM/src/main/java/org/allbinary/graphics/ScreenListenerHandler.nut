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
// package org.allbinary.graphics

::ScreenListenerHandler <- class(::JObject) {
    static jclassname = "ScreenListenerHandler";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScreenListenerHandler"];
    screenListenerInterface = null;

    function initFields_ScreenListenerHandler() {
        this.screenListenerInterface = ::ScreenEmptyListener().jinit_ScreenEmptyListener_0();
    }

    function jinit_ScreenListenerHandler_0() {
        if (::ScreenListenerHandler.jclinitstate[0] != 3) ::jclinit(::ScreenListenerHandler);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenListenerHandler();
        return this;
    }
    function staticGet_instance() {
        if (::ScreenListenerHandler.jclinitstate[0] != 3) {
            ::jclinit(::ScreenListenerHandler);
            if (!("ScreenListenerHandler.instance" in ::jstatic)) {
                ::jstatic["ScreenListenerHandler.instance"] <- null;
                ::jstatic["ScreenListenerHandler.instance"] <- ::ScreenListenerHandler().jinit_ScreenListenerHandler_0();
            }
        }
        return ::jstatic["ScreenListenerHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::ScreenListenerHandler.jclinitstate[0] != 3) ::jclinit(::ScreenListenerHandler);
        ::jstatic["ScreenListenerHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScreenListenerHandler, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScreenListenerHandler.staticGet_instance();
    }
    

    function setListener_1(screenListenerInterface) {
        this.screenListenerInterface = screenListenerInterface;
    }
    

    function fireWithState_1(isFullScreen) {
        this.screenListenerInterface.onFullScreen_1(isFullScreen);
    }
    

    function fire_0() {
        this.screenListenerInterface.onFullScreenDisplay_0();
    }
}


