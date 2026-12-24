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
// package org.allbinary.game.input

::GameInputProcessor <- class(::JObject) {
    static jclassname = "GameInputProcessor";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputProcessor"];

    function initFields_GameInputProcessor() {
    }
    function staticGet_instance() {
        if (::GameInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::GameInputProcessor);
            if (!("GameInputProcessor.instance" in ::jstatic)) {
                ::jstatic["GameInputProcessor.instance"] <- null;
                ::jstatic["GameInputProcessor.instance"] <- ::GameInputProcessor().jinit_GameInputProcessor_0();
            }
        }
        return ::jstatic["GameInputProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GameInputProcessor);
        ::jstatic["GameInputProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameInputProcessor.staticGet_instance();
    }
    

    function jinit_GameInputProcessor_0() {
        if (::GameInputProcessor.jclinitstate[0] != 3) ::jclinit(::GameInputProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputProcessor();
        return this;
    }
    

    function processEvent_2(allbinaryLayerManager, gameKeyEvent) {
    }
    

    function processReleasedEvent_2(allbinaryLayerManager, gameKeyEvent) {
    }
    

    function processAnalog_3(allbinaryLayerManager, gameKeyEvent, analogValue) {
    }
    

    function process_2(allbinaryLayerManager, keyAsInteger) {
    }
    

    function processReleased_2(allbinaryLayerManager, keyAsInteger) {
    }
}


