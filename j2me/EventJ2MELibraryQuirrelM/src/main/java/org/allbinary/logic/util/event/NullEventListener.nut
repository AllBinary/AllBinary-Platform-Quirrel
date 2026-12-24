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
// package org.allbinary.logic.util.event

::NullEventListener <- class(::JObject) {
    static jclassname = "NullEventListener";
    static jpackage = "org.allbinary.logic.util.event";
    static jinterfaces = " EventListenerInterface ";
    static jclinitstate = [0, "NullEventListener"];

    function initFields_NullEventListener() {
    }

    function jinit_NullEventListener_0() {
        if (::NullEventListener.jclinitstate[0] != 3) ::jclinit(::NullEventListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullEventListener();
        return this;
    }
    function staticGet_NULL_EVENT_LISTENER() {
        if (::NullEventListener.jclinitstate[0] != 3) {
            ::jclinit(::NullEventListener);
            if (!("NullEventListener.NULL_EVENT_LISTENER" in ::jstatic)) {
                ::jstatic["NullEventListener.NULL_EVENT_LISTENER"] <- null;
                ::jstatic["NullEventListener.NULL_EVENT_LISTENER"] <- ::NullEventListener().jinit_NullEventListener_0();
            }
        }
        return ::jstatic["NullEventListener.NULL_EVENT_LISTENER"];
    }
    function staticSet_NULL_EVENT_LISTENER(value) {
        if (::NullEventListener.jclinitstate[0] != 3) ::jclinit(::NullEventListener);
        ::jstatic["NullEventListener.NULL_EVENT_LISTENER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullEventListener, ["NULL_EVENT_LISTENER"]);
    }
    

    function onEvent_1(eventObject) {
    }
}


