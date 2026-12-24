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
// package org.allbinary.game.input.mapping.event

::InputMappingEventHandler <- class(::BasicEventHandler) {
    static jclassname = "InputMappingEventHandler";
    static jpackage = "org.allbinary.game.input.mapping.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputMappingEventHandler"];

    function initFields_InputMappingEventHandler() {
    }
    function staticGet_gameKeyEventHandler() {
        if (::InputMappingEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::InputMappingEventHandler);
            if (!("InputMappingEventHandler.gameKeyEventHandler" in ::jstatic)) {
                ::jstatic["InputMappingEventHandler.gameKeyEventHandler"] <- null;
                ::jstatic["InputMappingEventHandler.gameKeyEventHandler"] <- ::InputMappingEventHandler().jinit_InputMappingEventHandler_0();
            }
        }
        return ::jstatic["InputMappingEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        if (::InputMappingEventHandler.jclinitstate[0] != 3) ::jclinit(::InputMappingEventHandler);
        ::jstatic["InputMappingEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputMappingEventHandler, ["gameKeyEventHandler"]);
    }
    

    function jinit_InputMappingEventHandler_0() {
        if (::InputMappingEventHandler.jclinitstate[0] != 3) ::jclinit(::InputMappingEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_InputMappingEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::InputMappingEventHandler.staticGet_gameKeyEventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local inputMappingEventListenerInterface = eventListenerInterface;
        inputMappingEventListenerInterface.onInputMappingEvent_1(eventObject);
    }
}


