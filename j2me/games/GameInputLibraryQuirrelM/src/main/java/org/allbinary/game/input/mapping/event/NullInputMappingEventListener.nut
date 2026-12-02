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

    function initFields_NullInputMappingEventListener() {
    }

    function jinit_NullInputMappingEventListener_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullInputMappingEventListener();
        return this;
    }
    function staticGet_NULL_INPUT_MAPPING_EVENT_LISTENER() {
        if (!("NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER" in ::jstatic)) {
            ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"] <- null;
            ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"] <- ::NullInputMappingEventListener().jinit_NullInputMappingEventListener_0();
        }
        return ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"];
    }
    function staticSet_NULL_INPUT_MAPPING_EVENT_LISTENER(value) {
        ::jstatic["NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER"] <- value;
        return value;
    };
    

    function onInputMappingEvent_1(inputMappingEvent) {
    }
    

    function onEvent_1(eventObject) {
    }
}


