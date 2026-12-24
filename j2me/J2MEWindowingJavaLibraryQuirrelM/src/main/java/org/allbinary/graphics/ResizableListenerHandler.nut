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

::ResizableListenerHandler <- class(::JObject) {
    static jclassname = "ResizableListenerHandler";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResizableListenerHandler"];

    function initFields_ResizableListenerHandler() {
    }

    function jinit_ResizableListenerHandler_0() {
        if (::ResizableListenerHandler.jclinitstate[0] != 3) ::jclinit(::ResizableListenerHandler);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResizableListenerHandler();
        return this;
    }
    function staticGet_instance() {
        if (::ResizableListenerHandler.jclinitstate[0] != 3) {
            ::jclinit(::ResizableListenerHandler);
            if (!("ResizableListenerHandler.instance" in ::jstatic)) {
                ::jstatic["ResizableListenerHandler.instance"] <- null;
                ::jstatic["ResizableListenerHandler.instance"] <- ::ResizableListenerHandler().jinit_ResizableListenerHandler_0();
            }
        }
        return ::jstatic["ResizableListenerHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::ResizableListenerHandler.jclinitstate[0] != 3) ::jclinit(::ResizableListenerHandler);
        ::jstatic["ResizableListenerHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ResizableListenerHandler, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ResizableListenerHandler.staticGet_instance();
    }
    

    function setListener_1(resizableListenerInterface) {
    }
    

    function fire_1(isFullScreen) {
    }
    

    function fireEvent_1(value) {
    }
}


