/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullInputMappingEventListener <- class(::JObject) {
    static jclassname = "NullInputMappingEventListener";
    static jpackage = "org.allbinary.game.input.mapping.event";
    static jinterfaces = " InputMappingEventListenerInterface ";
    static jclinitstate = [0, "NullInputMappingEventListener"];

    function initFields_NullInputMappingEventListener() {
    }

    function jinit_NullInputMappingEventListener_0() {
        if (::NullInputMappingEventListener.jclinitstate[0] != 3) ::jclinit(::NullInputMappingEventListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullInputMappingEventListener();
        return this;
    }
    function staticGet_NULL_INPUT_MAPPING_EVENT_LISTENER() {
        if (::NullInputMappingEventListener.jclinitstate[0] != 3) {
            ::jclinit(::NullInputMappingEventListener);
            if (!("NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER" in ::jstatic)) {
                ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"] <- null;
                ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"] <- ::NullInputMappingEventListener().jinit_NullInputMappingEventListener_0();
            }
        }
        return ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"];
    }
    function staticSet_NULL_INPUT_MAPPING_EVENT_LISTENER(value) {
        if (::NullInputMappingEventListener.jclinitstate[0] != 3) ::jclinit(::NullInputMappingEventListener);
        ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullInputMappingEventListener, ["NULL_INPUT_MAPPING_EVENT_LISTENER"]);
    }
    

    function onInputMappingEvent_1(inputMappingEvent) {
    }
    

    function onEvent_1(eventObject) {
    }
}


